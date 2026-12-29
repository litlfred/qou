/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.FreeModule.Finite.Quotient
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.Localization.Ideal

set_option autoImplicit false

/-!
# The cokernel of a square system over the Laurent polynomials

Let `K` be a field and let `r` be a square system of rows over `K[T;T⁻¹]` with determinant `D ≠ 0`. The quotient of the free module by
the span of the rows has finite dimension over `K`, and this dimension is the span of `D`: the largest exponent less the smallest
(`LaurentCokernel.finrank_quotient`, `LaurentCokernel.le_finrank_quotient`).

The proof takes the Smith normal form, so `K` is a field: over a general commutative ring the quotient need not be free.

No `sorry`, no axiom, no empirical input.
-/

namespace MathlibExt.LaurentCokernel

open Polynomial LaurentPolynomial Module

variable {K : Type*} [Field K]

/-- The Laurent polynomials over a field are a principal ideal domain. -/
instance : IsPrincipalIdealRing K[T;T⁻¹] := by
  refine ⟨fun I => ?_⟩
  obtain ⟨g, hg⟩ := IsPrincipalIdealRing.principal (I.under K[X])
  refine ⟨algebraMap K[X] K[T;T⁻¹] g, ?_⟩
  have h := IsLocalization.map_comap (M := Submonoid.powers (X : K[X])) (S := K[T;T⁻¹]) I
  rw [hg] at h
  rw [← h]
  exact (Ideal.map_span _ _).trans (by rw [Set.image_singleton])

/-- Every nonzero Laurent polynomial is a power of `T` times a polynomial with nonzero constant term. -/
lemma exists_poly {f : K[T;T⁻¹]} (hf : f ≠ 0) : ∃ (n : ℤ) (p : K[X]), p.coeff 0 ≠ 0 ∧ f = T n * toLaurent p := by
  obtain ⟨n, g, hg⟩ := exists_T_pow f
  have hg0 : g ≠ 0 := by
    rintro rfl
    rw [map_zero] at hg
    exact hf ((isUnit_T (R := K) n).mul_left_eq_zero.1 hg.symm)
  obtain ⟨p, hp, hX⟩ := Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd g hg0 0
  rw [C_0, sub_zero] at hp hX
  refine ⟨(g.rootMultiplicity 0 : ℤ) - n, p, fun h => hX (X_dvd_iff.2 h), ?_⟩
  have h2 : f = toLaurent g * T (-n) := by rw [hg, mul_T_assoc, add_neg_cancel, T_zero, mul_one]
  rw [h2]
  conv_lhs => rw [hp]
  rw [map_mul, toLaurent_X_pow, sub_eq_add_neg, T_add, mul_assoc, mul_assoc, ← T_mul]

lemma dvd_of_dvd {p f : K[X]} (hp : p.coeff 0 ≠ 0) (h : toLaurent p ∣ toLaurent f) : p ∣ f := by
  obtain ⟨g, hg⟩ := h
  obtain ⟨n, g', hg'⟩ := exists_T_pow g
  have h1 : f * X ^ n = p * g' := toLaurent_injective (by rw [map_mul, map_mul, toLaurent_X_pow, hg', hg, mul_assoc])
  have hc : IsCoprime p (X ^ n) := by
    refine IsCoprime.pow_right ((Polynomial.irreducible_X.coprime_iff_not_dvd).2 fun h => hp (X_dvd_iff.1 h)).symm
  exact hc.dvd_of_dvd_mul_right ⟨g', h1⟩

/-- The two quotients. -/
noncomputable def quotMap (p : K[X]) : (K[X] ⧸ Ideal.span {p}) →ₐ[K] (K[T;T⁻¹] ⧸ Ideal.span {(toLaurent p : K[T;T⁻¹])}) :=
  Ideal.quotientMapₐ _ toLaurentAlg (Ideal.span_le.2 (Set.singleton_subset_iff.2 (Ideal.subset_span rfl)))

lemma quotMap_bijective {p : K[X]} (hp : p.coeff 0 ≠ 0) : Function.Bijective (quotMap p) := by
  constructor
  · refine Ideal.quotientMap_injective' (f := (toLaurentAlg : K[X] →ₐ[K] K[T;T⁻¹]).toRingHom)
      (H := Ideal.span_le.2 (Set.singleton_subset_iff.2 (Ideal.subset_span (Set.mem_singleton (toLaurent p : K[T;T⁻¹]))))) fun f hf => ?_
    exact Ideal.mem_span_singleton.2 (dvd_of_dvd hp (Ideal.mem_span_singleton.1 hf))
  · -- `T⁻¹` is a polynomial modulo `p`
    set I : Ideal K[T;T⁻¹] := Ideal.span {(toLaurent p : K[T;T⁻¹])}
    obtain ⟨u, hu⟩ : ∃ u : K[X], Ideal.Quotient.mk I (T (-1)) = Ideal.Quotient.mk I (toLaurent u) := by
      refine ⟨-(Polynomial.C (p.coeff 0)⁻¹ * p.divX), ?_⟩
      rw [Ideal.Quotient.eq, Ideal.mem_span_singleton]
      refine ⟨T (-1) * LaurentPolynomial.C (p.coeff 0)⁻¹, ?_⟩
      have h3 : (toLaurent p : K[T;T⁻¹]) = toLaurent p.divX * T 1 + LaurentPolynomial.C (p.coeff 0) := by
        conv_lhs => rw [← Polynomial.divX_mul_X_add p]
        rw [map_add, map_mul, toLaurent_X, toLaurent_C]
      rw [h3]
      simp only [map_neg, map_mul, toLaurent_C]
      have h1 : (LaurentPolynomial.C (p.coeff 0) : K[T;T⁻¹]) * LaurentPolynomial.C (p.coeff 0)⁻¹ = 1 := by
        rw [← map_mul, mul_inv_cancel₀ hp, map_one]
      have h2 : (T 1 : K[T;T⁻¹]) * T (-1) = 1 := by rw [← T_add, add_neg_cancel, T_zero]
      linear_combination (-(T (-1) : K[T;T⁻¹])) * h1 - toLaurent p.divX * LaurentPolynomial.C (p.coeff 0)⁻¹ * h2
    intro x
    obtain ⟨f, rfl⟩ := Ideal.Quotient.mk_surjective x
    obtain ⟨n, g, hg⟩ := exists_T_pow f
    refine ⟨Ideal.Quotient.mk _ (g * u ^ n), ?_⟩
    change Ideal.Quotient.mk I (toLaurent (g * u ^ n)) = _
    rw [map_mul, map_pow, map_mul, map_pow, ← hu, hg, ← map_pow, ← map_mul, T_pow, mul_T_assoc]
    rw [show (n : ℤ) + n * -1 = 0 by ring, T_zero, mul_one]

/-- **The dimension of a cyclic quotient** is the degree of the generator, if its constant term is not `0`. -/
lemma finrank_cyclic {p : K[X]} (hp : p.coeff 0 ≠ 0) :
    Module.Finite K (K[T;T⁻¹] ⧸ Ideal.span {(toLaurent p : K[T;T⁻¹])}) ∧
      finrank K (K[T;T⁻¹] ⧸ Ideal.span {(toLaurent p : K[T;T⁻¹])}) = p.natDegree := by
  have h0 : p ≠ 0 := fun h => hp (by rw [h, coeff_zero])
  let e := LinearEquiv.ofBijective (quotMap p).toLinearMap (quotMap_bijective hp)
  haveI : Module.Finite K (K[X] ⧸ Ideal.span {p}) := (AdjoinRoot.powerBasis h0).finite
  exact ⟨Module.Finite.equiv e, e.finrank_eq.symm.trans ((AdjoinRoot.powerBasis h0).finrank.trans (AdjoinRoot.powerBasis_dim h0))⟩

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **The dimension of the cokernel** of a square system over the Laurent polynomials with nonzero determinant. -/
theorem finrank_quotient (r : ι → ι → K[T;T⁻¹]) (hD : (Pi.basisFun K[T;T⁻¹] ι).det r ≠ 0) :
    Module.Finite K ((ι → K[T;T⁻¹]) ⧸ Submodule.span K[T;T⁻¹] (Set.range r)) ∧
    ∃ (u : K[T;T⁻¹]ˣ) (p : K[X]), p.coeff 0 ≠ 0 ∧ (Pi.basisFun K[T;T⁻¹] ι).det r = u * toLaurent p ∧
      finrank K ((ι → K[T;T⁻¹]) ⧸ Submodule.span K[T;T⁻¹] (Set.range r)) = p.natDegree := by
  set b₀ := Pi.basisFun K[T;T⁻¹] ι with hb₀
  set N := Submodule.span K[T;T⁻¹] (Set.range r) with hN
  have hli : LinearIndependent K[T;T⁻¹] r := by
    rw [Fintype.linearIndependent_iff]
    intro g hg i
    have h1 : b₀.det (Function.update r i (∑ j, g j • r j)) = g i * b₀.det r := by
      rw [AlternatingMap.map_update_sum]
      rw [Finset.sum_eq_single i]
      · rw [AlternatingMap.map_update_smul, Function.update_eq_self, smul_eq_mul]
      · intro j _ hj
        rw [AlternatingMap.map_update_smul, AlternatingMap.map_update_self _ _ hj.symm, smul_zero]
      · exact fun h => absurd (Finset.mem_univ _) h
    rw [hg, AlternatingMap.map_update_zero] at h1
    exact (mul_eq_zero.1 h1.symm).resolve_right hD
  let bN₀ := Basis.span hli
  have hrk : finrank K[T;T⁻¹] N = finrank K[T;T⁻¹] (ι → K[T;T⁻¹]) := by
    rw [finrank_eq_card_basis bN₀, finrank_eq_card_basis b₀]
  obtain ⟨bM, a, bN, hab⟩ := Submodule.exists_smith_normal_form_of_rank_eq b₀ hrk
  have h1 : b₀.det r = b₀.det bM * ((∏ i, a i) * bN.det bN₀) := by
    have e1 := AlternatingMap.eq_smul_basis_det bM b₀.det
    have e2 := AlternatingMap.eq_smul_basis_det bN (bM.det.compLinearMap N.subtype)
    have e3 : bM.det (fun i => (bN i : ι → K[T;T⁻¹])) = ∏ i, a i := by
      simp only [hab]
      exact (bM.det.toMultilinearMap.map_smul_univ a bM).trans ((congrArg _ bM.det_self).trans (mul_one _))
    have e4 := congrArg (fun f => f bN₀) e2
    have e5 : (fun i => ((bN₀ i : N) : ι → K[T;T⁻¹])) = r := funext fun i => congrArg Subtype.val (Basis.span_apply hli i)
    have e6 : bM.det r = (∏ i, a i) * bN.det bN₀ := by
      rw [← e3]; exact (congrArg bM.det e5).symm.trans e4
    rw [← e6]
    exact congrArg (fun f => f r) e1
  have hu1 : IsUnit (b₀.det bM) := b₀.isUnit_det bM
  have hu2 : IsUnit (bN.det bN₀) := bN.isUnit_det bN₀
  have ha : ∀ i, a i ≠ 0 := fun i h => hD (by
    rw [h1, Finset.prod_eq_zero (Finset.mem_univ i) h, zero_mul, mul_zero])
  choose n p hp hap using fun i => exists_poly (ha i)
  -- the quotient is a product of cyclic quotients
  let q : (ι → K[T;T⁻¹]) →ₗ[K[T;T⁻¹]] (∀ i, K[T;T⁻¹] ⧸ Ideal.span {(toLaurent (p i) : K[T;T⁻¹])}) :=
    LinearMap.pi fun i => (Submodule.mkQ _) ∘ₗ bM.coord i
  have hq : Function.Surjective q := by
    intro y
    choose z hz using fun i => Submodule.mkQ_surjective _ (y i)
    refine ⟨∑ i, z i • bM i, funext fun i => ?_⟩
    change Submodule.mkQ _ (bM.repr (∑ i, z i • bM i) i) = y i
    rw [bM.repr_sum_self, hz]
  have hker : LinearMap.ker q = N := by
    ext v
    rw [LinearMap.mem_ker]
    constructor
    · intro h
      have h2 : ∀ i, ∃ c, bM.repr v i = c * a i := fun i => by
        have h3 : Submodule.mkQ (Ideal.span {(toLaurent (p i) : K[T;T⁻¹])}) (bM.repr v i) = 0 := congrFun h i
        rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero, Ideal.mem_span_singleton] at h3
        obtain ⟨c, hc⟩ := h3
        refine ⟨c * T (-n i), ?_⟩
        have h4 : (T (-n i) : K[T;T⁻¹]) * T (n i) = 1 := by rw [← T_add, neg_add_cancel, T_zero]
        rw [hc, hap i]; linear_combination (-(toLaurent (p i) : K[T;T⁻¹]) * c) * h4
      choose c hc using h2
      rw [← bM.sum_repr v]
      refine Submodule.sum_mem _ fun i _ => ?_
      rw [hc, mul_smul, ← hab]
      exact N.smul_mem _ (bN i).2
    · intro h
      have h2 := congrArg (Submodule.subtype N) (bN.sum_repr ⟨v, h⟩)
      rw [map_sum] at h2
      rw [← show _ = v from h2, map_sum]
      refine Finset.sum_eq_zero fun j _ => ?_
      rw [map_smul, map_smul, Submodule.subtype_apply, hab, map_smul]
      suffices a j • q (bM j) = 0 by rw [this, smul_zero]
      funext i
      change a j • Submodule.mkQ (Ideal.span {(toLaurent (p i) : K[T;T⁻¹])}) (bM.repr (bM j) i) = 0
      rw [bM.repr_self, ← map_smul, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
      by_cases hij : j = i
      · subst hij
        rw [Finsupp.single_eq_same, smul_eq_mul, mul_one, hap j]
        exact Ideal.mul_mem_left _ _ (Ideal.subset_span rfl)
      · rw [Finsupp.single_eq_of_ne (Ne.symm hij), smul_zero]; exact Submodule.zero_mem _
  let e : ((ι → K[T;T⁻¹]) ⧸ N) ≃ₗ[K] (∀ i, K[T;T⁻¹] ⧸ Ideal.span {(toLaurent (p i) : K[T;T⁻¹])}) :=
    ((Submodule.quotEquivOfEq _ _ hker.symm).trans (q.quotKerEquivOfSurjective hq)).restrictScalars K
  haveI := fun i => (finrank_cyclic (hp i)).1
  refine ⟨Module.Finite.equiv e.symm, hu1.unit * hu2.unit * ∏ i, (isUnit_T (R := K) (n i)).unit, ∏ i, p i, ?_, ?_, ?_⟩
  · rw [coeff_zero_prod]; exact Finset.prod_ne_zero_iff.2 fun i _ => hp i
  · rw [h1, map_prod, Units.val_mul, Units.val_mul, Units.coe_prod]
    simp only [IsUnit.unit_spec]
    simp only [hap, Finset.prod_mul_distrib]
    ring
  · rw [e.finrank_eq, finrank_pi_fintype, natDegree_prod _ _ fun i _ h => hp i (by rw [h, coeff_zero])]
    exact Finset.sum_congr rfl fun i _ => (finrank_cyclic (hp i)).2

/-- Two exponents of `u p` differ by at most the degree of `p`, for a unit `u`. -/
lemma sub_le_natDegree {u : K[T;T⁻¹]ˣ} {p : K[X]} (hp : p.coeff 0 ≠ 0) {D : K[T;T⁻¹]} (h : D = u * toLaurent p) {m n : ℤ}
    (hm : D.coeff m ≠ 0) (hn : D.coeff n ≠ 0) : n - m ≤ p.natDegree := by
  have h0 : p ≠ 0 := fun h => hp (by rw [h, coeff_zero])
  have hD : D ≠ 0 := fun h => hm (by rw [h]; rfl)
  obtain ⟨k, p', hp', e⟩ := exists_poly hD
  have hdeg : p'.natDegree ≤ p.natDegree := by
    refine natDegree_le_of_dvd (dvd_of_dvd hp' ?_) h0
    refine ⟨((u⁻¹ : K[T;T⁻¹]ˣ) : K[T;T⁻¹]) * T k, ?_⟩
    have h1 : ((u⁻¹ : K[T;T⁻¹]ˣ) : K[T;T⁻¹]) * u = 1 := u.inv_mul
    have h2 := h.symm.trans e
    linear_combination (-(toLaurent p : K[T;T⁻¹])) * h1 + ((u⁻¹ : K[T;T⁻¹]ˣ) : K[T;T⁻¹]) * h2
  have key : ∀ j : ℤ, D.coeff j ≠ 0 → k ≤ j ∧ j ≤ k + p'.natDegree := by
    intro j hj
    have h1 : j ∈ D.coeff.support := Finsupp.mem_support_iff.2 hj
    have h2 : D = ∑ i ∈ Finset.range (p'.natDegree + 1), LaurentPolynomial.C (p'.coeff i) * T (k + i) := by
      rw [e]
      conv_lhs => rw [p'.as_sum_range_C_mul_X_pow]
      rw [map_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [toLaurent_C_mul_X_pow, T_add]; ring
    rw [h2, AddMonoidAlgebra.coeff_sum] at h1
    obtain ⟨i, hi, h3⟩ := Finset.mem_biUnion.1 (Finsupp.support_finset_sum h1)
    have h4 := Finset.mem_singleton.1 (support_C_mul_T _ _ h3)
    have := Finset.mem_range.1 hi
    omega
  have h1 := key m hm
  have h2 := key n hn
  omega

/-- **The span of the determinant** is at most the dimension of the cokernel. -/
theorem le_finrank_quotient (r : ι → ι → K[T;T⁻¹]) {m n : ℤ} (hm : ((Pi.basisFun K[T;T⁻¹] ι).det r).coeff m ≠ 0)
    (hn : ((Pi.basisFun K[T;T⁻¹] ι).det r).coeff n ≠ 0) :
    n - m ≤ finrank K ((ι → K[T;T⁻¹]) ⧸ Submodule.span K[T;T⁻¹] (Set.range r)) := by
  obtain ⟨-, u, p, hp, e, h⟩ := finrank_quotient r fun h => hm (by rw [h]; rfl)
  rw [h]
  exact sub_le_natDegree hp e hm hn

end MathlibExt.LaurentCokernel
