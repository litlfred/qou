/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.KLR.Spanning
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.TensorProduct.Free
import Mathlib.RingTheory.TensorProduct.MvPolynomial
import Mathlib.SetTheory.Cardinal.Order

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The basis theorem for the Khovanov–Lauda–Rouquier algebras

Let `k` be a commutative ring, `Q` a family of polynomials with `Q i i = 0` and
`Q j i (v, u) = Q i j (u, v)`, and `S` a finite set of words closed under permutation of the
letters. Choose one reduced word `ρ w` for each permutation `w`. Then the products

  `ψ_{ρ w} * y₀ ^ a₀ ⋯ y_{n-1} ^ a_{n-1} * e v`,  `w` a permutation, `a ∈ ℕⁿ`, `v ∈ S`,

are a basis of `R(S)` over `k` (`klrBasis`). No condition is imposed on `k` or on the polynomials
`Q i j` with `i ≠ j`; they may vanish.

Spanning is `filt_le_span`. For independence, the polynomial representation is faithful when the
coefficients of the `Q i j` are independent variables over `ℤ`, because then every `Q i j` with
`i ≠ j` is different from zero in a domain. The general case is a specialisation of that one: the
algebra over `k` maps to the base change of the generic algebra, and carries the proposed basis to
a basis.

-- Ref: [khovanovlauda2009] M. Khovanov, A. D. Lauda, A diagrammatic approach to categorification
--   of quantum groups I, Represent. Theory 13 (2009) 309–347, Theorem 2.5.
-- Ref: [rouquier2008] R. Rouquier, 2-Kac–Moody algebras, arXiv:0812.5023, Theorem 3.7.
-/

namespace MathlibExt.KLR

open Equiv QOU.Hecke.Inversions

variable {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A]
variable {I : Type*} [DecidableEq I] {n : ℕ}
variable {Q : I → I → (ℕ × ℕ →₀ k)} {S : Finset (Fin n → I)}
variable {e : (Fin n → I) → A} {y ψ : ℕ → A}

/-! ## The map from coefficients to the algebra -/

section

variable (h : Relations Q S e y ψ)

/-- `q ↦ ∑ v, q v (y) * e v`. -/
noncomputable def polyMap : (S → MvPolynomial (Fin n) k) →ₗ[k] A :=
  ∑ v : S, (LinearMap.mulRight k (e v.1)) ∘ₗ (poly h).toLinearMap ∘ₗ LinearMap.proj v

theorem polyMap_apply (q : S → MvPolynomial (Fin n) k) :
    polyMap h q = ∑ v : S, poly h (q v) * e v.1 := by
  simp [polyMap]

theorem polyMap_single (v : S) (f : MvPolynomial (Fin n) k) :
    polyMap h (Pi.single v f) = poly h f * e v.1 := by
  rw [polyMap_apply, Finset.sum_eq_single v]
  · rw [Pi.single_eq_same]
  · intro u _ hu; rw [Pi.single_eq_of_ne hu, map_zero, zero_mul]
  · intro hv; exact absurd (Finset.mem_univ _) hv

theorem poly_mem_pol (f : MvPolynomial (Fin n) k) : poly h f ∈ pol k n e y := by
  induction f using MvPolynomial.induction_on with
  | C a => rw [← MvPolynomial.algebraMap_eq, AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ a
  | add f g hf hg => rw [map_add]; exact Subalgebra.add_mem _ hf hg
  | mul_X f r hf => rw [map_mul, poly_X]; exact Subalgebra.mul_mem _ hf (y_mem_pol r.2)

theorem e_poly (f : MvPolynomial (Fin n) k) (w : Fin n → I) :
    e w * poly h f = poly h f * e w := by
  induction f using MvPolynomial.induction_on with
  | C a => rw [← MvPolynomial.algebraMap_eq, AlgHom.commutes, Algebra.commutes]
  | add f g hf hg => rw [map_add, mul_add, add_mul, hf, hg]
  | mul_X f r hf =>
    rw [map_mul, poly_X, ← mul_assoc, hf, mul_assoc, mul_assoc, h.y_e r w r.2]

/-- Every element of `pol` is a sum of polynomials in the dots times idempotents. -/
theorem exists_polyMap {p : A} (hp : p ∈ pol k n e y) : ∃ q, polyMap h q = p := by
  change p ∈ LinearMap.range (polyMap h)
  refine adjoin_le_of_mul_mem (LinearMap.mem_range.2 ⟨fun _ => 1, ?_⟩) ?_ hp
  · rw [polyMap_apply]
    simp only [map_one, one_mul]
    rw [Finset.sum_coe_sort S e, h.sum_e]
  · rintro a (⟨w, rfl⟩ | ⟨r, hr, rfl⟩) _ ⟨q, rfl⟩
    · by_cases hw : w ∈ S
      · refine ⟨Pi.single ⟨w, hw⟩ (q ⟨w, hw⟩), ?_⟩
        rw [polyMap_single, polyMap_apply, Finset.mul_sum, Finset.sum_eq_single ⟨w, hw⟩]
        · rw [← mul_assoc, e_poly, mul_assoc, h.e_mul_self]
        · intro v _ hv
          rw [← mul_assoc, e_poly, mul_assoc, h.e_mul_ne, mul_zero]
          exact fun he => hv (Subtype.ext he.symm)
        · intro hv; exact absurd (Finset.mem_univ _) hv
      · refine ⟨0, ?_⟩
        rw [h.e_eq_zero w hw, zero_mul, map_zero]
    · refine ⟨fun v => MvPolynomial.X ⟨r, hr⟩ * q v, ?_⟩
      rw [polyMap_apply, polyMap_apply, Finset.mul_sum]
      exact Finset.sum_congr rfl fun v _ => by rw [map_mul, poly_X, mul_assoc]

/-- `p ↦ ∑ w v, ψ_{ρ w} * p w v (y) * e v`. -/
noncomputable def coeffMap (ρ : Perm (Fin n) → List ℕ) :
    (Perm (Fin n) → S → MvPolynomial (Fin n) k) →ₗ[k] A :=
  ∑ w, (LinearMap.mulLeft k ((ρ w).map ψ).prod) ∘ₗ polyMap h ∘ₗ LinearMap.proj w

theorem coeffMap_apply (ρ : Perm (Fin n) → List ℕ)
    (p : Perm (Fin n) → S → MvPolynomial (Fin n) k) :
    coeffMap h ρ p = ∑ w, ((ρ w).map ψ).prod * polyMap h (p w) := by
  simp [coeffMap]

theorem coeffMap_single (ρ : Perm (Fin n) → List ℕ) (w : Perm (Fin n)) (v : S)
    (f : MvPolynomial (Fin n) k) :
    coeffMap h ρ (Pi.single w (Pi.single v f)) = ((ρ w).map ψ).prod * (poly h f * e v.1) := by
  rw [coeffMap_apply, Finset.sum_eq_single w]
  · rw [Pi.single_eq_same, polyMap_single]
  · intro u _ hu; rw [Pi.single_eq_of_ne hu, map_zero, mul_zero]
  · intro hv; exact absurd (Finset.mem_univ _) hv

/-- **Spanning**, for any algebra that the elements `e, y, ψ` generate. -/
theorem coeffMap_surjective {ρ : Perm (Fin n) → List ℕ} (hρ : ∀ w, IsRed n (ρ w))
    (hw : ∀ w, wordPerm n (ρ w) = w)
    (hgen : Algebra.adjoin k (Set.range e ∪ {a | ∃ r < n, a = y r} ∪ {a | ∃ r, r + 1 < n ∧ a = ψ r})
      = ⊤) : Function.Surjective (coeffMap h ρ) := by
  rw [← LinearMap.range_eq_top, eq_top_iff]
  have hle : ∀ m, filt k n e y ψ m ≤ LinearMap.range (coeffMap h ρ) := fun m => by
    refine (filt_le_span h hρ hw m).trans (Submodule.span_le.2 ?_)
    rintro _ ⟨w, p, hp, rfl⟩
    obtain ⟨q, rfl⟩ := exists_polyMap h hp
    refine ⟨Pi.single w q, ?_⟩
    rw [coeffMap_apply, Finset.sum_eq_single w]
    · rw [Pi.single_eq_same]
    · intro u _ hu; rw [Pi.single_eq_of_ne hu, map_zero, mul_zero]
    · intro hv; exact absurd (Finset.mem_univ _) hv
  have hmem : ∀ x ∈ LinearMap.range (coeffMap h ρ), ∃ m, x ∈ filt k n e y ψ m := by
    rintro _ ⟨p, rfl⟩
    refine ⟨Finset.univ.sup fun w => (ρ w).length, ?_⟩
    rw [coeffMap_apply]
    refine Submodule.sum_mem _ fun w _ => word_mul_mem_filt (hρ w).1
      (Finset.le_sup (f := fun w => (ρ w).length) (Finset.mem_univ w)) ?_
    rw [polyMap_apply]
    exact Subalgebra.sum_mem _ fun v _ => Subalgebra.mul_mem _ (poly_mem_pol h _) (e_mem_pol _)
  intro x _
  refine adjoin_le_of_mul_mem (k := k)
    (s := Set.range e ∪ {a | ∃ r < n, a = y r} ∪ {a | ∃ r, r + 1 < n ∧ a = ψ r}) ?_ ?_
    (by rw [hgen]; trivial)
  · exact hle 0 (by
      simpa using word_mem_filt (k := k) (n := n) (e := e) (y := y) (ψ := ψ) (L := []) (m := 0)
        (by simp) le_rfl)
  · rintro a (ha | ⟨r, hr, rfl⟩) z hz
    · obtain ⟨m, hm⟩ := hmem z hz
      exact hle m (pol_mul_filt h (Algebra.subset_adjoin ha) hm)
    · obtain ⟨m, hm⟩ := hmem z hz
      exact hle (m + 1) (ψ_mul_filt hr hm)

end

theorem KLRAlgebra.adjoin_eq_top (Q : I → I → (ℕ × ℕ →₀ k)) (S : Finset (Fin n → I)) :
    Algebra.adjoin k (Set.range (KLRAlgebra.e Q S) ∪ {a | ∃ r < n, a = KLRAlgebra.y Q S r} ∪
      {a | ∃ r, r + 1 < n ∧ a = KLRAlgebra.ψ Q S r}) = ⊤ := by
  rw [eq_top_iff]
  intro x _
  obtain ⟨a, rfl⟩ := RingQuot.mkAlgHom_surjective k (Rel Q S) x
  change KLRAlgebra.mk Q S a ∈ _
  induction a using FreeAlgebra.induction with
  | grade0 c => rw [AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ c
  | grade1 g =>
    cases g with
    | e w => exact Algebra.subset_adjoin (Or.inl (Or.inl ⟨w, rfl⟩))
    | y r =>
      by_cases hr : r < n
      · exact Algebra.subset_adjoin (Or.inl (Or.inr ⟨r, hr, rfl⟩))
      · rw [KLRAlgebra.mk_rel (Rel.y_zero r (not_lt.1 hr)), map_zero]
        exact Subalgebra.zero_mem _
    | ψ r =>
      by_cases hr : r + 1 < n
      · exact Algebra.subset_adjoin (Or.inr ⟨r, hr, rfl⟩)
      · rw [KLRAlgebra.mk_rel (Rel.ψ_zero r (not_lt.1 hr)), map_zero]
        exact Subalgebra.zero_mem _
  | mul a b ha hb => rw [map_mul]; exact Subalgebra.mul_mem _ (ha trivial) (hb trivial)
  | add a b ha hb => rw [map_add]; exact Subalgebra.add_mem _ (ha trivial) (hb trivial)

/-! ## Independence over a domain -/

section Faithful

variable {U : Type*} [CommRing U] {K : Type*} [CommRing K] [IsDomain K] [Algebra U K] (V : Vars U n K)
variable (P : I → I → (ℕ × ℕ →₀ U)) {Q : I → I → (ℕ × ℕ →₀ U)}
variable {S : Finset (Fin n → I)} (hS : PermClosed S)

include hS in
/-- If the polynomials `P i j` do not vanish and the variables of `K` are algebraically
independent, the coefficients in the algebra are determined. -/
theorem coeffMap_injective_of_vars (hQ0 : ∀ i, Q i i = 0)
    (hP : ∀ i j, i ≠ j → ∀ u v : K, eval₂ (P i j) u v * eval₂ (P j i) v u = eval₂ (Q i j) u v)
    (hP0 : ∀ i j, i ≠ j → ∀ r, r + 1 < n → eval₂ (P i j) (V.X r) (V.X (r + 1)) ≠ 0)
    {ι : MvPolynomial (Fin n) U →ₐ[U] K} (hι : Function.Injective ι)
    (hιX : ∀ r, ι (MvPolynomial.X r) = V.x r)
    {ρ : Perm (Fin n) → List ℕ} (hρ : ∀ w, IsRed n (ρ w)) (hw : ∀ w, wordPerm n (ρ w) = w) :
    Function.Injective (coeffMap (KLRAlgebra.relations Q S) ρ) := by
  rw [injective_iff_map_eq_zero]
  intro p hp
  have hop := op_relations V P hS hQ0 hP
  have hpoly : ∀ f, KLRAlgebra.lift hop (poly (KLRAlgebra.relations Q S) f) =
      Algebra.lsmul U U (S → K) (ι f) := by
    intro f
    have h1 : (KLRAlgebra.lift hop).comp (poly (KLRAlgebra.relations Q S)) =
        (Algebra.lsmul U U (S → K)).comp ι := by
      refine MvPolynomial.algHom_ext fun r => ?_
      rw [AlgHom.comp_apply, AlgHom.comp_apply, poly_X, KLRAlgebra.lift_y hop r.2, hιX,
        opY_eq_lsmul, V.X_of_lt r.2]
    exact DFunLike.congr_fun h1 f
  have h2 := congrArg (KLRAlgebra.lift hop) hp
  rw [coeffMap_apply, map_sum, map_zero] at h2
  have h3 := coeff_eq_zero V P hS hP0 hρ hw (fun w v => ι (p w v)) (by
    rw [← h2]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [map_mul, polyMap_apply, map_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun v _ => ?_
    rw [map_mul, hpoly, KLRAlgebra.lift_e, map_list_prod, List.map_map]
    congr 2
    exact List.map_congr_left fun r hr => (KLRAlgebra.lift_ψ hop ((hρ w).1 r hr)).symm)
  funext w v
  exact hι ((congrFun (congrFun h3 w) v).trans (map_zero ι).symm)

end Faithful

section Frac

variable (U : Type*) [CommRing U] [IsDomain U] (n : ℕ)

/-- The field of rational functions in `n` variables. -/
abbrev RatFun : Type _ := FractionRing (MvPolynomial (Fin n) U)

/-- The polynomials inside the rational functions. -/
noncomputable def toRatFun : MvPolynomial (Fin n) U →ₐ[U] RatFun U n :=
  IsScalarTower.toAlgHom U (MvPolynomial (Fin n) U) (RatFun U n)

omit [IsDomain U] in
theorem toRatFun_injective : Function.Injective (toRatFun U n) :=
  IsFractionRing.injective (MvPolynomial (Fin n) U) (RatFun U n)

theorem ratFun_hom_ext {f g : RatFun U n →ₐ[U] RatFun U n}
    (h : ∀ r, f (toRatFun U n (MvPolynomial.X r)) = g (toRatFun U n (MvPolynomial.X r))) :
    f = g := by
  have h1 : f.comp (toRatFun U n) = g.comp (toRatFun U n) := MvPolynomial.algHom_ext h
  refine AlgHom.coe_ringHom_injective (IsFractionRing.ringHom_ext (A := MvPolynomial (Fin n) U) ?_)
  exact fun x => DFunLike.congr_fun h1 x

/-- A permutation acts on the rational functions by permuting the variables. -/
noncomputable def ratAct (σ : Perm (Fin n)) : RatFun U n →ₐ[U] RatFun U n :=
  IsFractionRing.liftAlgHom (A := MvPolynomial (Fin n) U)
    (g := (toRatFun U n).comp (MvPolynomial.rename σ))
    ((toRatFun_injective U n).comp (MvPolynomial.rename_injective _ σ.injective))

theorem ratAct_X (σ : Perm (Fin n)) (r : Fin n) :
    ratAct U n σ (toRatFun U n (MvPolynomial.X r)) = toRatFun U n (MvPolynomial.X (σ r)) := by
  have h := IsFractionRing.lift_algebraMap (K := RatFun U n)
    (g := (((toRatFun U n).comp (MvPolynomial.rename σ) :
      MvPolynomial (Fin n) U →ₐ[U] RatFun U n) : MvPolynomial (Fin n) U →+* RatFun U n))
    ((toRatFun_injective U n).comp (MvPolynomial.rename_injective _ σ.injective))
    (MvPolynomial.X r)
  refine h.trans ?_
  simp

/-- The rational functions with the permutations of the variables. -/
noncomputable def ratVars : Vars U n (RatFun U n) where
  act :=
    { toFun := ratAct U n
      map_one' := ratFun_hom_ext U n fun r => by rw [ratAct_X]; rfl
      map_mul' := fun σ τ => ratFun_hom_ext U n fun r => by
        rw [ratAct_X, AlgHom.mul_apply, ratAct_X, ratAct_X]; rfl }
  x r := toRatFun U n (MvPolynomial.X r)
  act_x := ratAct_X U n
  d i j := (toRatFun U n (MvPolynomial.X i) - toRatFun U n (MvPolynomial.X j))⁻¹
  d_mul i j h := inv_mul_cancel₀ (sub_ne_zero.2 fun h1 =>
    h (MvPolynomial.X_injective (toRatFun_injective U n h1)))

end Frac

/-! ## Generic coefficients -/

section Generic

variable (Q : I → I → (ℕ × ℕ →₀ k))

/-- The ring of the coefficients of the generic polynomials. -/
abbrev Coeffs (I : Type*) : Type _ := MvPolynomial (I × I × (ℕ × ℕ)) ℤ

/-- A polynomial with independent coefficients at the monomials of `Q i j` and at `1`. -/
noncomputable def gen (i j : I) : ℕ × ℕ →₀ Coeffs I :=
  ∑ p ∈ insert (0, 0) (Q i j).support, Finsupp.single p (MvPolynomial.X (i, j, p))

omit [DecidableEq I] in
theorem gen_apply (i j : I) (p : ℕ × ℕ) : gen Q i j p =
    if p ∈ insert (0, 0) (Q i j).support then MvPolynomial.X (i, j, p) else 0 := by
  rw [gen, Finsupp.finset_sum_apply]
  simp only [Finsupp.single_apply]
  rw [Finset.sum_ite_eq']

/-- The generic polynomials with `Q i i = 0` and the symmetry of `Q`, for an order `lt` of the
labels. -/
noncomputable def genQ (lt : I → I → Prop) [DecidableRel lt] (i j : I) : ℕ × ℕ →₀ Coeffs I :=
  if lt i j then gen Q i j else if lt j i then flip (gen Q j i) else 0

/-- The factors of the generic polynomials, for an order `lt` of the labels. -/
noncomputable def genP (lt : I → I → Prop) [DecidableRel lt] (i j : I) : ℕ × ℕ →₀ Coeffs I :=
  if lt i j then gen Q i j else Finsupp.single (0, 0) 1

/-- The specialisation of the coefficients. -/
noncomputable def spec : Coeffs I →+* k :=
  MvPolynomial.eval₂Hom (Int.castRingHom k) fun t => Q t.1 t.2.1 t.2.2

theorem flip_apply (f : ℕ × ℕ →₀ k) (p : ℕ × ℕ) : flip f p = f p.swap := by
  have h := Finsupp.mapDomain_apply_of_injective (Prod.swap_injective (α := ℕ) (β := ℕ)) f p.swap
  rwa [Prod.swap_swap] at h

theorem eval₂_one (u v : A) : eval₂ (Finsupp.single (0, 0) (1 : k)) u v = 1 := by
  rw [eval₂, Finsupp.sum_single_index] <;> simp

omit [DecidableEq I] in
theorem spec_gen (i j : I) (p : ℕ × ℕ) : spec Q (gen Q i j p) = Q i j p := by
  rw [gen_apply]
  split_ifs with h
  · simp [spec]
  · rw [map_zero]
    by_contra h1
    exact h (Finset.mem_insert_of_mem (Finsupp.mem_support_iff.2 (Ne.symm h1)))

omit [DecidableEq I] in
theorem spec_genQ (lt : I → I → Prop) [DecidableRel lt] [IsStrictTotalOrder I lt]
    (hQ0 : ∀ i, Q i i = 0) (hQ : ∀ i j, Q j i = flip (Q i j)) (i j : I) :
    (genQ Q lt i j).mapRange (spec Q) (map_zero _) = Q i j := by
  ext p
  rw [Finsupp.mapRange_apply, genQ]
  split_ifs with h1 h2
  · exact spec_gen Q i j p
  · rw [flip_apply, spec_gen, hQ j i, flip_apply]
  · have : i = j := by
      rcases trichotomous_of (lt) i j with h | h | h
      · exact absurd h h1
      · exact h
      · exact absurd h h2
    subst this; rw [hQ0]; simp

omit [DecidableEq I] in
theorem genQ_self (lt : I → I → Prop) [DecidableRel lt] [IsStrictTotalOrder I lt] (i : I) : genQ Q lt i i = 0 := by
  rw [genQ, if_neg (irrefl_of _ i), if_neg (irrefl_of _ i)]

omit [DecidableEq I] in
theorem genP_mul_genP (lt : I → I → Prop) [DecidableRel lt] [IsStrictTotalOrder I lt]
    {K : Type*} [CommRing K] [Algebra (Coeffs I) K] {i j : I} (h : i ≠ j)
    (u v : K) : eval₂ (genP Q lt i j) u v * eval₂ (genP Q lt j i) v u = eval₂ (genQ Q lt i j) u v := by
  rcases trichotomous_of (lt) i j with h1 | h1 | h1
  · have h2 : ¬lt j i := asymm_of _ h1
    rw [genP, genP, genQ, if_pos h1, if_neg h2, if_pos h1, eval₂_one, mul_one]
  · exact absurd h1 h
  · have h2 : ¬lt i j := asymm_of _ h1
    rw [genP, genP, genQ, if_neg h2, if_pos h1, if_neg h2, if_pos h1, eval₂_one, one_mul,
      eval₂_flip]

theorem eval₂_zero_zero (f : ℕ × ℕ →₀ k) : eval₂ f (0 : k) 0 = f (0, 0) := by
  rw [eval₂, Finsupp.sum, Finset.sum_eq_single (0, 0)]
  · simp
  · rintro ⟨a, b⟩ _ h
    rcases Nat.eq_zero_or_pos a with ha | ha
    · have hb : b ≠ 0 := fun hb => h (by rw [ha, hb])
      simp [hb]
    · simp [ha.ne']
  · intro h; rw [Finsupp.notMem_support_iff.1 h, zero_smul]

omit [DecidableEq I] in
theorem genP_ne_zero (lt : I → I → Prop) [DecidableRel lt] (i j : I) (r s : Fin n) :
    eval₂ (genP Q lt i j) (toRatFun (Coeffs I) n (MvPolynomial.X r))
      (toRatFun (Coeffs I) n (MvPolynomial.X s)) ≠ 0 := by
  rw [← map_eval₂, map_ne_zero_iff _ (toRatFun_injective _ _)]
  intro h
  have h1 := congrArg (MvPolynomial.aeval fun _ : Fin n => (0 : Coeffs I)) h
  rw [map_eval₂, MvPolynomial.aeval_X, MvPolynomial.aeval_X, eval₂_zero_zero, map_zero, genP] at h1
  split_ifs at h1
  · rw [gen_apply, if_pos (Finset.mem_insert_self _ _)] at h1
    exact MvPolynomial.X_ne_zero _ h1
  · simp at h1

end Generic

/-! ## Change of the base ring -/

section BaseChange

open TensorProduct

variable {U : Type*} [CommRing U] [Algebra U k] {B : Type*} [Ring B] [Algebra U B] [Algebra k B]
variable [IsScalarTower U k B] {R : Type*} [Ring R] [Algebra U R]

theorem eval₂_mapRange (f : ℕ × ℕ →₀ U) (u v : B) :
    eval₂ (f.mapRange (algebraMap U k) (map_zero _)) u v = eval₂ f u v := by
  rw [eval₂, eval₂, Finsupp.sum_mapRange_index (by simp)]
  exact Finsupp.sum_congr fun p _ => algebraMap_smul k _ _

theorem divDiff_mapRange (f : ℕ × ℕ →₀ U) (u v w : B) :
    divDiff (f.mapRange (algebraMap U k) (map_zero _)) u v w = divDiff f u v w := by
  rw [divDiff, divDiff, Finsupp.sum_mapRange_index (by simp)]
  exact Finsupp.sum_congr fun p _ => algebraMap_smul k _ _

/-- The relations survive a homomorphism to an algebra over another ring. -/
theorem Relations.map {Q' : I → I → (ℕ × ℕ →₀ U)} {S : Finset (Fin n → I)}
    {e : (Fin n → I) → R} {y ψ : ℕ → R} (h : Relations Q' S e y ψ) (φ : R →ₐ[U] B)
    (hQ : ∀ i j, (Q' i j).mapRange (algebraMap U k) (map_zero _) = Q i j) :
    Relations Q S (fun w => φ (e w)) (fun r => φ (y r)) (fun r => φ (ψ r)) where
  e_mul_self w := by rw [← map_mul, h.e_mul_self]
  e_mul_ne v w hvw := by rw [← map_mul, h.e_mul_ne v w hvw, map_zero]
  e_eq_zero w hw := by rw [h.e_eq_zero w hw, map_zero]
  sum_e := by rw [← map_sum, h.sum_e, map_one]
  y_comm r s hr hs := by rw [← map_mul, h.y_comm r s hr hs, map_mul]
  y_e r w hr := by rw [← map_mul, h.y_e r w hr, map_mul]
  ψ_e r hr w := by rw [← map_mul, h.ψ_e r hr w, map_mul]
  ψ_y_far r s hr hs h1 h2 := by rw [← map_mul, h.ψ_y_far r s hr hs h1 h2, map_mul]
  ψ_ψ_far r s h1 hs := by rw [← map_mul, h.ψ_ψ_far r s h1 hs, map_mul]
  ψ_y_succ r hr w := by
    simp only [← map_mul, ← map_sub, h.ψ_y_succ r hr w]; split_ifs <;> simp
  y_succ_ψ r hr w := by
    simp only [← map_mul, ← map_sub, h.y_succ_ψ r hr w]; split_ifs <;> simp
  ψ_sq r hr w := by
    rw [← map_mul, ← map_mul, h.ψ_sq r hr w, map_mul, map_eval₂, ← hQ, eval₂_mapRange]
  ψ_braid r hr w := by
    simp only [← map_mul, ← map_sub, h.ψ_braid r hr w]
    split_ifs
    · rw [map_mul, map_divDiff, ← hQ, divDiff_mapRange]
    · exact map_zero φ

end BaseChange

/-! ## The basis theorem -/

section BasisTheorem

open TensorProduct

/-- The coefficients of the basis elements: a permutation, a word and a monomial. -/
noncomputable def coeffBasis (k : Type*) [CommRing k] (S : Finset (Fin n → I)) :
    Module.Basis (Σ _ : Perm (Fin n), Σ _ : S, Fin n →₀ ℕ) k
      (Perm (Fin n) → S → MvPolynomial (Fin n) k) :=
  Pi.basis fun _ => Pi.basis fun _ => MvPolynomial.basisMonomials (Fin n) k

theorem coeffBasis_apply (i : Σ _ : Perm (Fin n), Σ _ : S, Fin n →₀ ℕ) :
    coeffBasis k S i = Pi.single i.1 (Pi.single i.2.1 (MvPolynomial.monomial i.2.2 1)) := by
  obtain ⟨w, v, a⟩ := i
  rw [coeffBasis, Pi.basis_apply, Pi.basis_apply, MvPolynomial.coe_basisMonomials]

theorem monomial_add_one (R : Type*) [CommRing R] (a b : Fin n →₀ ℕ) :
    MvPolynomial.monomial (a + b) (1 : R) =
      MvPolynomial.monomial a 1 * MvPolynomial.monomial b 1 := by
  rw [MvPolynomial.monomial_mul, one_mul]

variable (hQ0 : ∀ i, Q i i = 0) (hQ : ∀ i j, Q j i = flip (Q i j)) (hS : PermClosed S)
variable {ρ : Perm (Fin n) → List ℕ} (hρ : ∀ w, IsRed n (ρ w)) (hw : ∀ w, wordPerm n (ρ w) = w)

include hS hρ hw in
theorem coeffMap_genQ_injective (lt : I → I → Prop) [DecidableRel lt] [IsStrictTotalOrder I lt] :
    Function.Injective (coeffMap (KLRAlgebra.relations (genQ Q lt) S) ρ) := by
  refine coeffMap_injective_of_vars (ratVars (Coeffs I) n) (genP Q lt) hS (genQ_self Q lt)
    (fun i j hij => genP_mul_genP Q lt hij) ?_ (toRatFun_injective (Coeffs I) n) (fun _ => rfl) hρ hw
  intro i j _ r hr
  rw [Vars.X_of_lt _ hr, Vars.X_of_lt _ (Nat.lt_of_succ_lt hr)]
  exact genP_ne_zero Q lt i j _ _

include hQ0 hQ hS hρ hw in
/-- Independence over any commutative ring, with an order of the labels. -/
theorem coeffMap_injective_of_order (lt : I → I → Prop) [DecidableRel lt]
    [IsStrictTotalOrder I lt] : Function.Injective (coeffMap (KLRAlgebra.relations Q S) ρ) := by
  letI : Algebra (Coeffs I) k := (spec Q).toAlgebra
  let h' := KLRAlgebra.relations (genQ Q lt) S
  let φ : KLRAlgebra (genQ Q lt) S →ₐ[Coeffs I] k ⊗[Coeffs I] KLRAlgebra (genQ Q lt) S :=
    Algebra.TensorProduct.includeRight
  let b' := (coeffBasis (Coeffs I) S).map (LinearEquiv.ofBijective (coeffMap h' ρ)
    ⟨coeffMap_genQ_injective hS hρ hw lt,
      coeffMap_surjective h' hρ hw (KLRAlgebra.adjoin_eq_top _ _)⟩)
  let hB := Relations.map h' φ (Q := Q) (spec_genQ Q lt hQ0 hQ)
  have hpoly : ∀ a : Fin n →₀ ℕ, KLRAlgebra.lift hB
      (poly (KLRAlgebra.relations Q S) (MvPolynomial.monomial a 1)) =
        φ (poly h' (MvPolynomial.monomial a 1)) := by
    intro a
    induction a using Finsupp.induction_linear with
    | zero =>
      rw [← MvPolynomial.C_apply, ← MvPolynomial.C_apply, map_one, map_one, map_one, map_one,
        map_one, map_one]
    | add a b ha hb =>
      rw [monomial_add_one, monomial_add_one, map_mul, map_mul, map_mul, map_mul, ha, hb]
    | single r m =>
      rw [← MvPolynomial.X_pow_eq_monomial, ← MvPolynomial.X_pow_eq_monomial, map_pow, map_pow,
        map_pow, map_pow, poly_X, poly_X, KLRAlgebra.lift_y hB r.2]
  have key : (KLRAlgebra.lift hB).toLinearMap ∘ₗ coeffMap (KLRAlgebra.relations Q S) ρ =
      ((coeffBasis k S).equiv (Algebra.TensorProduct.basis k b') (Equiv.refl _)).toLinearMap := by
    refine (coeffBasis k S).ext fun i => ?_
    rw [LinearEquiv.coe_coe, Module.Basis.equiv_apply, Equiv.refl_apply,
      Algebra.TensorProduct.basis_apply, Module.Basis.map_apply, LinearEquiv.ofBijective_apply,
      coeffBasis_apply, coeffBasis_apply, coeffMap_single, LinearMap.comp_apply, coeffMap_single]
    change KLRAlgebra.lift hB _ = φ _
    rw [map_mul, map_mul, map_mul, map_mul, hpoly, KLRAlgebra.lift_e, map_list_prod, map_list_prod,
      List.map_map, List.map_map]
    congr 2
    exact List.map_congr_left fun r hr => KLRAlgebra.lift_ψ hB ((hρ _).1 r hr)
  refine Function.Injective.of_comp (f := KLRAlgebra.lift hB) ?_
  have h2 := congrArg (fun f : _ →ₗ[k] _ => (f : _ → _)) key
  change (KLRAlgebra.lift hB : _ → _) ∘ _ = _ at h2
  rw [h2]
  exact LinearEquiv.injective _

include hQ0 hQ hS hρ hw in
/-- **Independence** over any commutative ring. -/
theorem coeffMap_injective : Function.Injective (coeffMap (KLRAlgebra.relations Q S) ρ) := by
  obtain ⟨o, -⟩ := exists_wellOrder I
  exact @coeffMap_injective_of_order _ _ _ _ _ _ _ hQ0 hQ hS _ hρ hw o.lt o.toDecidableLT
    (@instIsStrictTotalOrderLt I o)

/-- **The basis theorem** of Khovanov–Lauda and Rouquier: the elements
`ψ_{ρ w} * y ^ a * e v`, with `w` a permutation, `v` a word in `S` and `a ∈ ℕⁿ`, are a basis of
`R(S)`, over any commutative ring. -/
noncomputable def klrBasis :
    Module.Basis (Σ _ : Perm (Fin n), Σ _ : S, Fin n →₀ ℕ) k (KLRAlgebra Q S) :=
  (coeffBasis k S).map (LinearEquiv.ofBijective (coeffMap (KLRAlgebra.relations Q S) ρ)
    ⟨coeffMap_injective hQ0 hQ hS hρ hw,
      coeffMap_surjective _ hρ hw (KLRAlgebra.adjoin_eq_top Q S)⟩)

theorem klrBasis_apply (w : Perm (Fin n)) (v : S) (a : Fin n →₀ ℕ) :
    klrBasis hQ0 hQ hS hρ hw ⟨w, v, a⟩ = ((ρ w).map (KLRAlgebra.ψ Q S)).prod *
      (poly (KLRAlgebra.relations Q S) (MvPolynomial.monomial a 1) * KLRAlgebra.e Q S v.1) := by
  rw [klrBasis, Module.Basis.map_apply, LinearEquiv.ofBijective_apply, coeffBasis_apply,
    coeffMap_single]

/-- Every permutation has a reduced word, so the basis exists. -/
theorem exists_isRed (w : Perm (Fin n)) : ∃ L, IsRed n L ∧ wordPerm n L = w := by
  obtain _ | N := n
  · exact ⟨[], ⟨by simp, by simp⟩, Subsingleton.elim _ _⟩
  · obtain ⟨L, hL, h⟩ :=
      (QOU.Hecke.SymmetricCoxeter.permCoxeterSystem N).exists_isReduced w
    exact ⟨L.map Fin.val, (isRed_map_val L).2 hL, by rw [wordPerm_map_val, h]⟩

end BasisTheorem

end MathlibExt.KLR
