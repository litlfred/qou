/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.GroupTheory.GroupAction.Defs
import Mathlib.Data.Set.Card
import Mathlib.Data.Finsupp.Basic
import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

set_option autoImplicit false

/-!
# Orbits, fixed points and divisors under a bijection

For groups `G ≃ H` and a bijection `A ≃ B` that is compatible with the actions, the orbits and the sets of fixed points correspond.
A bijection of the points keeps the degree of a divisor.
-/

open MulAction

namespace EquivariantBijection

/-- The degree of a divisor does not change under a bijection of the points. -/
theorem degree_congr {A B : Type*} (e : A ≃ B) (D : A →₀ ℤ) : ((Finsupp.domCongr e D).sum fun _ n => n) = D.sum fun _ n => n :=
  (congrArg (fun D' : B →₀ ℤ => D'.sum fun _ n => n) (Finsupp.equivMapDomain_eq_mapDomain e D)).trans
    (Finsupp.sum_mapDomain_index_inj e.injective)

variable {G H A B : Type*} [Group G] [Group H] [MulAction G A] [MulAction H B] (e : A ≃ B) (Ψ : G ≃* H)
  (h : ∀ g a, e (g • a) = Ψ g • e a)
include h

/-- An equivariant bijection maps orbits to orbits. -/
theorem image_orbit (a : A) : e '' orbit G a = orbit H (e a) := by
  ext b
  constructor
  · rintro ⟨_, ⟨g, rfl⟩, rfl⟩
    exact ⟨Ψ g, (h g a).symm⟩
  · rintro ⟨g, rfl⟩
    exact ⟨Ψ.symm g • a, ⟨_, rfl⟩, by rw [h, Ψ.apply_symm_apply]⟩

/-- Corresponding orbits have equally many points. -/
theorem ncard_orbit_congr (a : A) : (orbit G a).ncard = (orbit H (e a)).ncard := by
  rw [← image_orbit e Ψ h, Set.ncard_image_of_injective _ e.injective]

/-- Corresponding elements have equally many fixed points. -/
theorem ncard_fixedBy_congr (g : G) : (fixedBy A g).ncard = (fixedBy B (Ψ g)).ncard := by
  rw [← Set.ncard_image_of_injective _ e.injective]
  congr 1
  ext b
  constructor
  · rintro ⟨a, ha, rfl⟩
    rw [mem_fixedBy] at ha ⊢
    rw [← h, ha]
  · intro hb
    refine ⟨e.symm b, ?_, e.apply_symm_apply b⟩
    rw [mem_fixedBy] at hb ⊢
    exact e.injective (by rw [h, e.apply_symm_apply, hb])

end EquivariantBijection
