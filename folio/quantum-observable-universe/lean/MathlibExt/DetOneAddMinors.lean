/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.LinearAlgebra.Determinant
import Mathlib.GroupTheory.Perm.Sign

/-!
# `det (1 + f)` is the sum of the principal minors of `f`

For a basis `e` of a free module over a commutative ring, indexed by a finite type `ι`, and an
endomorphism `f`,

`det (1 + f) = ∑_{S ⊆ ι} det (⟪e*ᵢ, f eⱼ⟫)_{i, j ∈ S}` (`det_one_add_eq_sum_minor`),

each principal minor being the determinant of the columns `j ↦ (e.repr (f eⱼ) i)_{i ∈ S}` in
`S → R`. No matrix appears: determinants are those of bases (`Basis.det`).

* `alternatingMap_eq_sum_comp`: Leibniz's expansion of any alternating form,
  `D v = ∑_{r : κ → κ} (∏ⱼ (B.repr vⱼ) (r j)) · D (B ∘ r)`, by multilinearity;
* `det_piecewise_eq_minor`: the determinant of the family equal to `f ∘ e` on `S` and to `e` off
  `S` is the minor on `S`. In Leibniz's expansion an index map that moves a point off `S` has a zero
  coefficient, and one that sends a point of `S` off `S` is not injective; the remaining maps are
  the maps `S → S` extended by the identity, and an injective one is a permutation whose sign is
  that of its restriction (`Equiv.Perm.sign_ofSubtype`);
* `det_one_add_eq_sum_minor`: expand `det (e + f ∘ e)` over the subsets `S` where the `f`-column is
  taken (`MultilinearMap.map_add_univ`).

* `pi_basisFun_det_relabel`: relabelling the index set of a determinant of columns in `κ → R` by
  a bijection does not change it (both sides are alternating in the columns and agree on the
  standard basis).

This is the finite-dimensional form of the Fredholm expansion. Ring arithmetic only.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

open Finset

namespace Module.Basis

variable {R M ι : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]

/-- Leibniz's expansion of an alternating form over all index maps, written without matrices. -/
theorem alternatingMap_eq_sum_comp {κ N : Type*} [Fintype κ] [DecidableEq κ] [AddCommGroup N]
    [Module R N] (B : Basis κ R N) (D : N [⋀^κ]→ₗ[R] R) (v : κ → N) :
    D v = ∑ r : κ → κ, (∏ j, B.repr (v j) (r j)) * D (B ∘ r) := by
  have hv : v = fun j => ∑ k, B.repr (v j) k • B k := funext fun j => (B.sum_repr (v j)).symm
  conv_lhs => rw [hv]
  have := D.toMultilinearMap.map_sum (fun j k => B.repr (v j) k • B k)
  simp only [AlternatingMap.coe_multilinearMap] at this
  rw [this]
  refine Finset.sum_congr rfl fun r _ => ?_
  have h2 := D.toMultilinearMap.map_smul_univ (fun j => B.repr (v j) (r j)) (fun j => B (r j))
  simp only [AlternatingMap.coe_multilinearMap, smul_eq_mul] at h2
  exact h2

/-- The determinant, in `e`, of the family that agrees with `f ∘ e` on `S` and with `e` off `S`,
is the principal minor of `f` on `S`. -/
theorem det_piecewise_eq_minor (e : Basis ι R M) (f : M →ₗ[R] M) (S : Finset ι) :
    e.det (S.piecewise (fun j => f (e j)) e) =
      (Pi.basisFun R S).det (fun j : S => fun i : S => e.repr (f (e j)) i) := by
  set w := S.piecewise (fun j => f (e j)) e
  set c : S → S → R := fun j i => e.repr (f (e j)) i
  rw [alternatingMap_eq_sum_comp e e.det w,
    alternatingMap_eq_sum_comp (Pi.basisFun R S) _ (fun j : S => fun i : S => c j i)]
  simp only [Pi.basisFun_repr]
  -- extend a map `S → S` by the identity off `S`
  let Φ : (S → S) → (ι → ι) := fun r j => if h : j ∈ S then (r ⟨j, h⟩ : ι) else j
  have hΦ : Function.Injective Φ := by
    intro r r' h; funext j; apply Subtype.ext
    have := congrFun h j; simpa [Φ, j.2] using this
  have hzero : ∀ r ∈ (univ : Finset (ι → ι)), r ∉ univ.image Φ →
      (∏ j, e.repr (w j) (r j)) * e.det (e ∘ r) = 0 := by
    intro r _ hr
    by_cases hfix : ∀ j, j ∉ S → r j = j
    · by_cases hin : ∀ j ∈ S, r j ∈ S
      · exfalso; apply hr
        refine mem_image.mpr ⟨fun j => ⟨r j, hin j j.2⟩, mem_univ _, funext fun j => ?_⟩
        by_cases hj : j ∈ S
        · simp [Φ, hj]
        · simp [Φ, hj, hfix j hj]
      · push_neg at hin
        obtain ⟨j, hj, hrj⟩ := hin
        rw [AlternatingMap.map_eq_zero_of_not_injective _ _ ?_, mul_zero]
        intro hinj
        have h1 : r (r j) = r j := hfix _ hrj
        have h2 : r j = j := hinj (show (e ∘ r) (r j) = (e ∘ r) j by simp [h1])
        exact hrj (by rw [h2]; exact hj)
    · push_neg at hfix
      obtain ⟨j, hj, hrj⟩ := hfix
      rw [Finset.prod_eq_zero (mem_univ j), zero_mul]
      simp only [w, Finset.piecewise_eq_of_notMem _ _ _ hj, Basis.repr_self]
      exact Finsupp.single_eq_of_ne hrj
  rw [← Finset.sum_subset (subset_univ (univ.image Φ)) hzero,
    Finset.sum_image fun r _ r' _ h => hΦ h]
  refine Finset.sum_congr rfl fun r _ => ?_
  -- the coefficients
  have hprod : ∏ j, e.repr (w j) (Φ r j) = ∏ j : S, c j (r j) := by
    rw [← Fintype.prod_subtype_mul_prod_subtype (fun j => j ∈ S)]
    have h1 : ∏ j : {x // ¬ x ∈ S}, e.repr (w j) (Φ r j) = 1 := by
      refine Finset.prod_eq_one fun j _ => ?_
      simp [w, Φ, j.2]
    rw [h1, mul_one]
    have hc : ∀ j : {x // x ∈ S}, e.repr (w j) (Φ r j) = c j (r j) := fun j => by
      simp [w, Φ, c]
    simp only [hc]
    congr
    exact Subsingleton.elim _ _
  rw [hprod]
  congr 1
  -- the determinants of the index maps
  by_cases hr : Function.Injective r
  · set σ : Equiv.Perm S := Equiv.ofBijective r (Finite.injective_iff_bijective.mp hr)
    have hσ : Φ r = ⇑(Equiv.Perm.ofSubtype σ) := by
      funext j
      by_cases hj : j ∈ S
      · rw [Equiv.Perm.ofSubtype_apply_of_mem σ hj]; simp [Φ, hj, σ]
      · rw [Equiv.Perm.ofSubtype_apply_of_not_mem σ hj]; simp [Φ, hj]
    have hl : e ∘ Φ r = e ∘ ⇑(Equiv.Perm.ofSubtype σ) := by rw [hσ]
    have hr' : (Pi.basisFun R S) ∘ r = (Pi.basisFun R S) ∘ ⇑σ := rfl
    rw [hl, AlternatingMap.map_perm, hr', AlternatingMap.map_perm, Equiv.Perm.sign_ofSubtype,
      Basis.det_self, Basis.det_self]
    congr
    (try exact Subsingleton.elim _ _)
  · have hl : ¬ Function.Injective (e ∘ Φ r) := by
      intro h; apply hr; intro a b hab
      have hab' : Φ r a = Φ r b := by simp [Φ, a.2, b.2, hab]
      have := h (show (e ∘ Φ r) a = (e ∘ Φ r) b by simp [hab'])
      exact Subtype.ext this
    have hr' : ¬ Function.Injective ((Pi.basisFun R S) ∘ r) := fun h =>
      hr fun a b hab => h (by simp [hab])
    rw [AlternatingMap.map_eq_zero_of_not_injective _ _ hl,
      AlternatingMap.map_eq_zero_of_not_injective _ _ hr']

/-- `det (1 + f)` is the sum of the principal minors of `f` over all subsets of the basis. -/
theorem det_one_add_eq_sum_minor (e : Basis ι R M) (f : M →ₗ[R] M) :
    LinearMap.det (1 + f) =
      ∑ S : Finset ι, (Pi.basisFun R S).det (fun j : S => fun i : S => e.repr (f (e j)) i) := by
  have h1 : LinearMap.det (1 + f) = e.det ((fun j => f (e j)) + e) := by
    have := e.det_comp (1 + f) e
    rw [e.det_self, mul_one] at this
    rw [← this]; congr 1; funext j; simp [add_comm]
  rw [h1]
  have h2 := e.det.toMultilinearMap.map_add_univ (fun j => f (e j)) e
  simp only [AlternatingMap.coe_multilinearMap] at h2
  rw [h2]
  exact Finset.sum_congr rfl fun S _ => det_piecewise_eq_minor e f S

/-- Relabelling the index set of a determinant of columns in `κ → R` does not change it. -/
theorem pi_basisFun_det_relabel {κ κ' : Type*} [Fintype κ] [DecidableEq κ] [Fintype κ']
    [DecidableEq κ'] (σ : κ ≃ κ') (v : κ → κ → R) :
    (Pi.basisFun R κ').det (fun j' i' => v (σ.symm j') (σ.symm i')) =
      (Pi.basisFun R κ).det v := by
  set D : (κ → R) [⋀^κ]→ₗ[R] R :=
    ((Pi.basisFun R κ').det.compLinearMap (LinearMap.funLeft R R σ.symm)).domDomCongr σ.symm
  have hD : ∀ w, D w = (Pi.basisFun R κ').det (fun j' i' => w (σ.symm j') (σ.symm i')) :=
    fun w => rfl
  have h1 := AlternatingMap.eq_smul_basis_det (Pi.basisFun R κ) D
  have h2 : D (Pi.basisFun R κ) = 1 := by
    rw [hD, ← (Pi.basisFun R κ').det_self]
    congr 1
    funext j' i'
    simp only [Pi.basisFun_apply]
    by_cases h : i' = j'
    · subst h; simp
    · rw [Pi.single_eq_of_ne (σ.symm.injective.ne h), Pi.single_eq_of_ne h]
  rw [← hD, h1, h2, one_smul]

end Module.Basis
