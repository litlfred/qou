/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A Bose field on the lattice plane has one species, the naive first-order symbol has four

Bean `qou-amvo`. Write `c = cos k` in each plane direction. The lattice Laplacian
`(2 − 2c₁) + (2 − 2c₂)`, which is the symbol of a Bose field, vanishes at one point only. The square of
the naive first-order symbol, `(1 − c₁²) + (1 − c₂²)`, vanishes at four. The one-direction symbols are in
`QOU.Units.NaiveLatticeContinuum`. Over an ordered commutative ring. No measured value.
-/

set_option autoImplicit false

namespace QOU.Core.PlaneSpeciesCount

section Species

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **One species.** The Laplacian symbol of a Bose field on the lattice plane vanishes only at the
origin of momentum space. -/
theorem laplacian_one_zero {c₁ c₂ : R} (h₁ : c₁ ≤ 1) (h₂ : c₂ ≤ 1) :
    (2 - 2 * c₁) + (2 - 2 * c₂) = 0 ↔ c₁ = 1 ∧ c₂ = 1 := by
  constructor
  · intro h; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; ring

/-- **Four species.** The square of the naive first-order symbol vanishes at the four corners. -/
theorem naive_four_zeros {c₁ c₂ : R} (h₁ : c₁ ^ 2 ≤ 1) (h₂ : c₂ ^ 2 ≤ 1) :
    (1 - c₁ ^ 2) + (1 - c₂ ^ 2) = 0 ↔ (c₁ = 1 ∨ c₁ = -1) ∧ (c₂ = 1 ∨ c₂ = -1) := by
  have key : ∀ c : R, c = 1 ∨ c = -1 ↔ c ^ 2 = 1 := fun c => by rw [sq, mul_self_eq_one_iff]
  rw [key, key]
  constructor
  · intro h; constructor <;> linarith
  · rintro ⟨h, h'⟩; linarith

end Species

end QOU.Core.PlaneSpeciesCount
