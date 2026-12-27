/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Field.IsField
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.GroupTheory.Perm.Finite
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.Finsupp.LSum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The equation `h(y) - t h(φ y) = f(y)`

For a self-map `φ` of a set and a scalar `t` that is not a root of unity, the equation has a
solution `h` for every `f`. On finitely supported functions `1 - t φ_*` is injective, because an
eigenvector would be supported on finitely many periodic points; over a field an injective linear
map has a left inverse. The second theorem needs the scalars to be a field, because `1 - t ^ N` must
be invertible: over `ℤ`, with one point and `t = 3`, it says that `-2` divides every integer.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finsupp

/-- A self-map of a set acts on finitely supported functions without eigenvectors for a scalar that
is not a root of unity: such a vector would be supported on finitely many periodic points. -/
theorem eq_zero_of_eq_smul_mapDomain {F : Type*} [CommRing F] [IsDomain F] {Y : Type*} (φ : Y → Y)
    (t : F) (ht : ∀ N : ℕ, 1 ≤ N → t ^ N ≠ 1) (v : Y →₀ F) (hv : v = t • v.mapDomain φ) :
    v = 0 := by
  have hdec : ∀ a b : Y, ∃ _ : Decidable (a = b), True := fun a b => by
    by_cases h : a = b
    · exact ⟨isTrue h, trivial⟩
    · exact ⟨isFalse h, trivial⟩
  choose d _ using hdec
  letI : DecidableEq Y := d
  have hsub : v.support ⊆ v.support.image φ := by
    intro y hy
    rw [hv] at hy
    exact mapDomain_support (support_smul hy)
  have hcard : (v.support.image φ).card = v.support.card :=
    le_antisymm Finset.card_image_le (Finset.card_le_card hsub)
  have him : v.support.image φ = v.support :=
    (Finset.eq_of_subset_of_card_le hsub hcard.le).symm
  have hmaps (y : v.support) : φ y ∈ v.support :=
    him.le (Finset.mem_image_of_mem φ y.2)
  have hinj : Set.InjOn φ v.support := Finset.card_image_iff.1 hcard
  let σ : v.support → v.support := fun y => ⟨φ y, hmaps y⟩
  have hσ : Function.Injective σ := fun a b hab =>
    Subtype.ext (hinj a.2 b.2 (congrArg Subtype.val hab))
  let τ : Equiv.Perm v.support := Equiv.ofBijective σ (Finite.injective_iff_bijective.1 hσ)
  have hiter (N : ℕ) (y : v.support) : ((τ ^ N) y : Y) = φ^[N] y := by
    induction N with
    | zero => rfl
    | succ N ih =>
      rw [pow_succ', Equiv.Perm.mul_apply, Function.iterate_succ_apply', ← ih]; rfl
  have hN : 1 ≤ orderOf τ := orderOf_pos τ
  have hpow (N : ℕ) : v = t ^ N • v.mapDomain (φ^[N]) := by
    induction N with
    | zero =>
      rw [pow_zero, one_smul]
      exact (mapDomain_id (v := v)).symm
    | succ N ih =>
      conv_lhs => rw [hv, ih]
      rw [mapDomain_smul, ← mapDomain_comp, smul_smul, ← pow_succ', ← Function.iterate_succ']
  have h1 : v.mapDomain (φ^[orderOf τ]) = v := by
    conv_rhs => rw [← mapDomain_id (v := v)]
    refine mapDomain_congr fun y hy => ?_
    rw [← hiter _ ⟨y, hy⟩, pow_orderOf_eq_one]; rfl
  have h2 := hpow (orderOf τ)
  rw [h1] at h2
  ext y
  have h3 : v y = t ^ orderOf τ * v y := by
    conv_lhs => rw [h2]
    rfl
  have h4 : (1 - t ^ orderOf τ) * v y = 0 := by linear_combination h3
  exact (mul_eq_zero.1 h4).resolve_left (sub_ne_zero.2 (ht _ hN).symm)

/-- Over a field, the equation `h(y) - t h(φ y) = f(y)` has a solution `h` for every right-hand
side when `t` is not a root of unity. -/
theorem exists_sub_smul_comp_eq {F : Type*} [CommRing F] [IsDomain F] (hF : IsField F)
    {Y V : Type*} [AddCommGroup V] [Module F V]
    (φ : Y → Y) (t : F) (ht : ∀ N : ℕ, 1 ≤ N → t ^ N ≠ 1) (f : Y → V) :
    ∃ h : Y → V, ∀ y, h y - t • h (φ y) = f y := by
  letI := hF.toField
  let T : (Y →₀ F) →ₗ[F] (Y →₀ F) := LinearMap.id - t • lmapDomain F F φ
  have hT : LinearMap.ker T = ⊥ := by
    refine LinearMap.ker_eq_bot'.2 fun v hv => eq_zero_of_eq_smul_mapDomain φ t ht v ?_
    exact sub_eq_zero.1 hv
  obtain ⟨S, hS⟩ := T.exists_leftInverse_of_injective hT
  let H : (Y →₀ F) →ₗ[F] V := (linearCombination F f).comp S
  refine ⟨fun y => H (single y 1), fun y => ?_⟩
  have h1 : T (single y 1) = single y 1 - t • single (φ y) 1 := by
    simp [T, lmapDomain_apply, mapDomain_single]
  have h2 : S (T (single y 1)) = single y 1 := LinearMap.congr_fun hS _
  have h3 : H (T (single y 1)) = f y := by
    change linearCombination F f (S (T (single y 1))) = f y
    rw [h2, linearCombination_single, one_smul]
  rw [h1, map_sub, map_smul] at h3
  exact h3

end MathlibExt.PadicPolylog
