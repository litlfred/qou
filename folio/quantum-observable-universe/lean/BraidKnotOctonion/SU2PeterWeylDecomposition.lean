import BraidKnotOctonion.UnitQuaternionSU2
import BraidKnotOctonion.SL2JetEveryItem
import Mathlib.LinearAlgebra.DFinsupp
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.LinearAlgebra.Contraction
import Mathlib.LinearAlgebra.Dimension.OrzechProperty

/-!
# The coordinate algebra of `SU(2)` as a two-sided representation

`G` is a group with a homomorphism `q` onto `SU(2)`, with an invariant mean, as in `BraidKnotOctonion/SU2SchurOrthogonality.lean`.

* `fun_items`: the algebra `O ℂ = ℂ[a, b, c, d]/(ad − bc − 1)` maps isomorphically onto the coordinate algebra of functions on `G`.
* `coeff`: the map `⨁ₙ V(n) ⊗ V(n)* → functions`, `v ⊗ λ ↦ (g ↦ λ(g v))`. It is injective, its image is the coordinate algebra
  (`peter_weyl`), it commutes with left and right translation (`coeff_translate`), and different summands are orthogonal (`coeff_orth`).
-/

set_option autoImplicit false

open scoped TensorProduct DirectSum

namespace QOU.BraidKnot.SU2PeterWeyl

open SL2Coordinate

variable {G : Type*} [Group G] (q : G →* SL2 ℂ)

/-- An element of `O ℂ` as a function on `G`. -/
noncomputable def toFun : O ℂ →ₐ[ℂ] (G → ℂ) := Pi.algHom ℂ _ fun g => ev (q g)

theorem toFun_apply (f : O ℂ) (g : G) : toFun q f g = ev (q g) f := rfl

theorem ev_x (u : SL2 ℂ) : ev u (x 0) = u.a ∧ ev u (x 1) = u.b ∧ ev u (x 2) = u.c ∧ ev u (x 3) = u.d := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> exact (lift_x _ _ _).trans (by simp [arr])

/-- The space of the representation `V(n)`. -/
abbrev Vs (n : ℕ) : Type := Fin (n + 1) → ℂ

/-- The matrix coefficients of `V(n)`. -/
noncomputable def coeffN (n : ℕ) : Vs n ⊗[ℂ] Module.Dual ℂ (Vs n) →ₗ[ℂ] (G → ℂ) :=
  LinearMap.pi fun g => contractRight ℂ (Vs n) ∘ₗ (SL2.repV n (q g)).rTensor _

theorem coeffN_tmul (n : ℕ) (v : Vs n) (l : Module.Dual ℂ (Vs n)) (g : G) : coeffN q n (v ⊗ₜ l) g = l (SL2.repV n (q g) v) := by
  rw [coeffN, LinearMap.pi_apply, LinearMap.comp_apply, LinearMap.rTensor_tmul, contractRight_apply]

/-- **The matrix coefficients of all the `V(n)`.** -/
noncomputable def coeff : (⨁ n : ℕ, Vs n ⊗[ℂ] Module.Dual ℂ (Vs n)) →ₗ[ℂ] (G → ℂ) := DirectSum.toModule ℂ ℕ _ (coeffN q)

set_option maxHeartbeats 1000000 in
theorem coeff_lof (n : ℕ) (t : Vs n ⊗[ℂ] Module.Dual ℂ (Vs n)) : coeff q (DirectSum.lof ℂ ℕ _ n t) = coeffN q n t :=
  DirectSum.toModule_lof (R := ℂ) (φ := coeffN q) n t

/-- The action of `(g, h)` on `V(n) ⊗ V(n)*`: `h` on `V(n)` and `g` on the dual. -/
noncomputable def biact (n : ℕ) (g h : SL2 ℂ) : Module.End ℂ (Vs n ⊗[ℂ] Module.Dual ℂ (Vs n)) :=
  TensorProduct.map (SL2.repV n h) (SL2.repV n g⁻¹).dualMap

/-- **The matrix coefficients commute with left and right translation**: `(g, h)` acts on functions by `f ↦ f(g⁻¹ x h)`. -/
theorem coeff_translate (n : ℕ) (g h : G) (t : Vs n ⊗[ℂ] Module.Dual ℂ (Vs n)) (x : G) :
    coeffN q n (biact n (q g) (q h) t) x = coeffN q n t (g⁻¹ * x * h) := by
  induction t with
  | add a b ha hb => rw [map_add, map_add, map_add, Pi.add_apply, Pi.add_apply, ha, hb]
  | tmul v l =>
    rw [biact, TensorProduct.map_tmul, coeffN_tmul, coeffN_tmul, map_mul q, map_mul q, map_inv q, map_mul (SL2.repV n),
        map_mul (SL2.repV n)]
    rfl

variable {q}

section

variable (P : ∀ n : ℕ, (Fin (n + 1) → ℂ) ≃ₗ[ℂ] (Fin (n + 1) → ℂ))

/-- The basis of `V(n)` given by `P`. -/
noncomputable def bP (n : ℕ) : Module.Basis (Fin (n + 1)) ℂ (Vs n) := (Pi.basisFun ℂ _).map (P n).symm

/-- The basis of `V(n) ⊗ V(n)*`. -/
noncomputable def bT (n : ℕ) : Module.Basis (Fin (n + 1) × Fin (n + 1)) ℂ (Vs n ⊗[ℂ] Module.Dual ℂ (Vs n)) :=
    (bP P n).tensorProduct (bP P n).dualBasis

theorem coeffN_bT (n : ℕ) (j i : Fin (n + 1)) : coeffN q n (bT P n (j, i)) = cf q P ⟨n, i, j⟩ := by
  funext g
  have h1 : ∀ v, (bP P n).dualBasis i v = P n v i := fun v => by
    rw [Module.Basis.coe_dualBasis, Module.Basis.coord_apply, bP]
    simp
  rw [bT, Module.Basis.tensorProduct_apply, coeffN_tmul, h1]
  simp [bP, cf, mc]

variable (hq : ∀ g, q g ∈ SL2.unitary ℂ) (hs : ∀ u ∈ SL2.unitary ℂ, ∃ g, q g = u) (hP : ∀ n, IsUnitaryForm q n (P n))
  {H : (G → ℂ) → ℂ} (h : Mean q H)

include P hq in
theorem coeffN_mem (n : ℕ) (t : Vs n ⊗[ℂ] Module.Dual ℂ (Vs n)) : coeffN q n t ∈ coord q := by
  rw [← (bT P n).sum_repr t, map_sum]
  refine sum_mem fun x _ => ?_
  rw [map_smul, coeffN_bT P n x.1 x.2]
  exact Subalgebra.smul_mem _ (mc_mem hq _ _) _

include hq hs hP h

/-- **Different summands are orthogonal.** -/
theorem coeff_orth {m n : ℕ} (hmn : m ≠ n) (s : Vs m ⊗[ℂ] Module.Dual ℂ (Vs m)) (t : Vs n ⊗[ℂ] Module.Dual ℂ (Vs n)) :
    H (star (coeffN q m s) * coeffN q n t) = 0 := by
  have m1 := coeffN_mem P hq m
  have m2 := coeffN_mem P hq n
  have h1 : ∀ x, H (star (coeffN q m (bT P m x)) * coeffN q n t) = 0 := fun x => by
    rw [← (bT P n).sum_repr t, map_sum, Finset.mul_sum, h.sum _ _ fun y _ => mul_mem (star_mem q (m1 _)) (m2 _)]
    refine Finset.sum_eq_zero fun y _ => ?_
    rw [map_smul, mul_smul_comm, h.smul _ _ (mul_mem (star_mem q (m1 _)) (m2 _)), coeffN_bT P m x.1 x.2, coeffN_bT P n y.1 y.2,
      orth P hq hs hP h, if_neg (fun e => hmn (congrArg Sigma.fst e)), mul_zero]
  rw [← (bT P m).sum_repr s, map_sum, star_sum, Finset.sum_mul, h.sum _ _ fun x _ => mul_mem (star_mem q (m1 _)) (m2 _)]
  refine Finset.sum_eq_zero fun x _ => ?_
  rw [map_smul, star_smul, smul_mul_assoc, h.smul _ _ (mul_mem (star_mem q (m1 _)) (m2 _)), h1, mul_zero]

/-- **Peter–Weyl**: `⨁ₙ V(n) ⊗ V(n)*` is the coordinate algebra. -/
theorem peter_weyl : Function.Injective (coeff q) ∧ LinearMap.range (coeff q) = Subalgebra.toSubmodule (coord q) := by
  let B : Module.Basis (Σ n : ℕ, Fin (n + 1) × Fin (n + 1)) ℂ (⨁ n : ℕ, Vs n ⊗[ℂ] Module.Dual ℂ (Vs n)) := DFinsupp.basis (bT P)
  have hB : ∀ n j i, coeff q (B ⟨n, j, i⟩) = cf q P ⟨n, i, j⟩ := fun n j i => by
    rw [← coeffN_bT, ← coeff_lof]
    refine congrArg _ (B.apply_eq_iff.2 ?_)
    change sigmaFinsuppEquivDFinsupp.symm (DFinsupp.mapRange (fun n => (bT P n).repr) (fun n => map_zero _)
        (DFinsupp.single n (bT P n (j, i)))) = _
    rw [Equiv.symm_apply_eq, sigmaFinsuppEquivDFinsupp_single, DFinsupp.mapRange_single, Module.Basis.repr_self]
  let σ : Idx → Idx := fun x => ⟨x.1, x.2.2, x.2.1⟩
  have hσ : Function.Injective σ := fun x y e => by
    have : σ (σ x) = σ (σ y) := congrArg σ e
    exact this
  have hc : (fun x => coeff q (B x)) = cf q P ∘ σ := funext fun x => hB x.1 x.2.1 x.2.2
  have li : LinearIndependent ℂ fun x => coeff q (B x) := by
    rw [hc]; exact (linearIndependent_cf P hq hs hP h).comp σ hσ
  constructor
  · intro y z hy
    rw [← B.linearCombination_repr y, ← B.linearCombination_repr z, Finsupp.apply_linearCombination,
        Finsupp.apply_linearCombination] at hy
    exact B.repr.injective (li hy)
  · obtain ⟨b, hb⟩ := exists_basis P hq hs hP h
    apply le_antisymm
    · rintro _ ⟨y, rfl⟩
      rw [← B.linearCombination_repr y, Finsupp.apply_linearCombination, Finsupp.linearCombination_apply]
      refine Submodule.sum_mem _ fun x _ => Submodule.smul_mem _ _ ?_
      change coeff q (B x) ∈ coord q
      rw [congrFun hc x]; exact mc_mem hq _ _
    · intro f hf
      have h1 : f = Finsupp.linearCombination ℂ (cf q P) (b.repr ⟨f, hf⟩) := by
        have h2 := congrArg (Subalgebra.val (coord q)).toLinearMap (b.linearCombination_repr ⟨f, hf⟩)
        rw [Finsupp.apply_linearCombination] at h2
        rw [show cf q P = (Subalgebra.val (coord q)).toLinearMap ∘ b from funext fun x => (hb x).symm]
        exact h2.symm
      rw [h1, Finsupp.linearCombination_apply]
      refine Submodule.sum_mem _ fun x _ => Submodule.smul_mem _ _ ⟨B (σ x), ?_⟩
      exact congrFun hc (σ x)

theorem linearIndependent_normal (N : ℕ) : LinearIndependent ℂ fun x : upTo N => normal q x := by
  have li : LinearIndependent ℂ fun x : upTo N => cf q P x := (linearIndependent_cf P hq hs hP h).comp _ Subtype.val_injective
  have h1 : (upTo N).card = Module.finrank ℂ (fil q N) := by
    rw [← span_cf P hq hs hP h, finrank_span_eq_card li, Fintype.card_coe]
  rw [linearIndependent_iff_card_le_finrank_span, Fintype.card_coe, h1]
  haveI : FiniteDimensional ℂ (Submodule.span ℂ (Set.range fun x : upTo N => normal q x)) :=
      FiniteDimensional.span_of_finite ℂ (Set.finite_range _)
  refine Submodule.finrank_mono ((fil_le_normal q hq N).trans (le_of_eq ?_))
  rw [Set.image_eq_range]; rfl

/-- The monomials of `O ℂ` without the product `x₁ x₂`. -/
noncomputable def nO (x' : Idx) : O ℂ := x 0 ^ (min x'.2.1.val x'.2.2) * x 1 ^ (x'.2.1 - min x'.2.1.val x'.2.2) *
  (-x 2) ^ (x'.2.2 - min x'.2.1.val x'.2.2) * x 3 ^ (x'.1 - max x'.2.1.val x'.2.2)

omit h hs hP in
theorem toFun_x : toFun q (x 0) = al q ∧ toFun q (x 1) = be q ∧ toFun q (-x 2) = star (be q) ∧ toFun q (x 3) = star (al q) := by
  refine ⟨funext fun g => (ev_x (q g)).1, funext fun g => (ev_x (q g)).2.1, funext fun g => ?_, funext fun g => ?_⟩
  · rw [toFun_apply, map_neg, (ev_x (q g)).2.2.1, (hq g).2, neg_neg]; rfl
  · rw [toFun_apply, (ev_x (q g)).2.2.2, (hq g).1]; rfl

omit h hs hP in
theorem toFun_nO (x' : Idx) : toFun q (nO x') = normal q x' := by
  obtain ⟨h0, h1, h2, h3⟩ := toFun_x hq
  rw [nO, map_mul, map_mul, map_mul, map_pow, map_pow, map_pow, map_pow, h0, h1, h2, h3]; rfl

omit h hs hP hq in
theorem reduceO : ∀ (b a c d N : ℕ), a + b + c + d ≤ N →
    (x 0 ^ a * x 1 ^ b * (-x 2) ^ c * x 3 ^ d : O ℂ) ∈ Submodule.span ℂ (nO '' (upTo N : Set Idx)) := by
  intro b
  induction b with
  | zero =>
    intro a c d N h
    refine Submodule.subset_span ⟨⟨a + c + d, ⟨a, by omega⟩, ⟨a + c, by omega⟩⟩, mem_upTo.2 (by simp; omega), ?_⟩
    simp [nO]
  | succ b ih =>
    intro a c d N h
    cases c with
    | zero =>
      refine Submodule.subset_span ⟨⟨a + (b + 1) + d, ⟨a + (b + 1), by omega⟩, ⟨a, by omega⟩⟩, mem_upTo.2 (by simp; omega), ?_⟩
      simp [nO]
    | succ c =>
      have e : (x 0 ^ a * x 1 ^ (b + 1) * (-x 2) ^ (c + 1) * x 3 ^ d : O ℂ) =
          x 0 ^ a * x 1 ^ b * (-x 2) ^ c * x 3 ^ d - x 0 ^ (a + 1) * x 1 ^ b * (-x 2) ^ c * x 3 ^ (d + 1) := by
        simp only [pow_succ]
        linear_combination (x 0 ^ a * x 1 ^ b * (-x 2) ^ c * x 3 ^ d : O ℂ) * det (R := ℂ)
      rw [e]
      exact Submodule.sub_mem _ (ih a c d N (by omega)) (ih (a + 1) c (d + 1) N (by omega))

omit h hs hP hq in
theorem exists_nO (f : O ℂ) : ∃ N, f ∈ Submodule.span ℂ (nO '' (upTo N : Set Idx)) := by
  have hm : ∀ {M N : ℕ}, M ≤ N → Submodule.span ℂ (nO '' (upTo M : Set Idx)) ≤ Submodule.span ℂ (nO '' (upTo N : Set Idx)) :=
    fun h => Submodule.span_mono (Set.image_mono fun y hy => mem_upTo.2 ((mem_upTo.1 hy).trans h))
  obtain ⟨p, rfl⟩ := Ideal.Quotient.mk_surjective f
  induction p using MvPolynomial.induction_on' with
  | monomial s c =>
    refine ⟨s 0 + s 1 + s 2 + s 3, ?_⟩
    have e : Ideal.Quotient.mk (Ideal.span {rel ℂ}) (MvPolynomial.monomial s c) =
        ((-1) ^ s 2 * c) • (x 0 ^ s 0 * x 1 ^ s 1 * (-x 2) ^ s 2 * x 3 ^ s 3 : O ℂ) := by
      have e1 : MvPolynomial.monomial s c = c • (MvPolynomial.X 0 ^ s 0 * MvPolynomial.X 1 ^ s 1 * MvPolynomial.X 2 ^ s 2 *
          MvPolynomial.X 3 ^ s 3 : MvPolynomial (Fin 4) ℂ) := by
        rw [MvPolynomial.monomial_eq, MvPolynomial.smul_eq_C_mul, Finsupp.prod_fintype _ _ (fun i => pow_zero _), Fin.prod_univ_four]
      rw [e1, ← Ideal.Quotient.mkₐ_eq_mk ℂ, map_smul, map_mul, map_mul, map_mul, map_pow, map_pow, map_pow, map_pow]
      change c • (x 0 ^ s 0 * x 1 ^ s 1 * x 2 ^ s 2 * x 3 ^ s 3 : O ℂ) = _
      rw [neg_pow (x 2 : O ℂ), mul_comm _ c, mul_smul]
      congr 1
      have h1 : ((-1 : ℂ) ^ s 2) • (1 : O ℂ) = (-1) ^ s 2 := by
        rw [← Algebra.algebraMap_eq_smul_one, map_pow, map_neg, map_one]
      have h2 : ((-1 : O ℂ) ^ s 2) * (-1) ^ s 2 = 1 := by rw [← mul_pow]; ring
      rw [← one_mul (x 0 ^ s 0 * x 1 ^ s 1 * ((-1) ^ s 2 * x 2 ^ s 2) * x 3 ^ s 3), ← smul_mul_assoc, h1]
      linear_combination -(x 0 ^ s 0 * x 1 ^ s 1 * x 2 ^ s 2 * x 3 ^ s 3 : O ℂ) * h2
    rw [e]
    exact Submodule.smul_mem _ _ (reduceO _ _ _ _ _ le_rfl)
  | add p r hp hr =>
    obtain ⟨M, hM⟩ := hp
    obtain ⟨N, hN⟩ := hr
    exact ⟨M + N, by rw [map_add]; exact Submodule.add_mem _ (hm (by omega) hM) (hm (by omega) hN)⟩

/-- **`O ℂ` is the coordinate algebra**: an element is determined by its function on `G`, and the functions are those of `coord q`. -/
theorem fun_items : Function.Injective (toFun q) ∧ (toFun q).range = coord q := by
  constructor
  · rw [injective_iff_map_eq_zero]
    intro f hf
    obtain ⟨N, hN⟩ := exists_nO f
    rw [Set.image_eq_range] at hN
    obtain ⟨c, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℂ).1 hN
    have h1 : ∑ i : upTo N, c i • normal q i = 0 := by
      rw [← hf, map_sum]
      exact Finset.sum_congr rfl fun i _ => by rw [map_smul]; exact congrArg _ (toFun_nO hq _).symm
    have h2 := Fintype.linearIndependent_iff.1 (linearIndependent_normal P hq hs hP h N) c h1
    exact Finset.sum_eq_zero fun i _ => by rw [h2, zero_smul]
  · obtain ⟨h0, h1, h2, h3⟩ := toFun_x hq
    apply le_antisymm
    · rintro _ ⟨f, rfl⟩
      obtain ⟨N, hN⟩ := exists_nO f
      have : Submodule.span ℂ (nO '' (upTo N : Set Idx)) ≤ (Subalgebra.toSubmodule (coord q)).comap (toFun q).toLinearMap := by
        refine Submodule.span_le.2 ?_
        rintro _ ⟨y, -, rfl⟩
        change toFun q (nO y) ∈ coord q
        rw [toFun_nO hq]; exact mono_mem q _ _ _ _
      exact this hN
    · refine Algebra.adjoin_le ?_
      rintro _ (rfl | rfl | rfl | rfl)
      exacts [⟨_, h0⟩, ⟨_, h1⟩, ⟨_, h3⟩, ⟨_, h2⟩]

end

end QOU.BraidKnot.SU2PeterWeyl
