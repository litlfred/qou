import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Lines through the regular angle triple, over an ordered ring

Three dihedral angles `a₁, a₂, a₃` of an ideal tetrahedron sum to a half turn `π`.
Here `π` is an arbitrary element of a strictly ordered commutative ring `R`, as in
`QOU.Core.FiveTwoAngleStructure`; the real numbers are one instance.

The regular triple is `(t, t, t)` with `3 t = π`. Moving from it towards a triple
`(a₁, a₂, a₃)` along the direction `(a₁ - t, a₂ - t, a₃ - t)` gives the line
`s ↦ (t + s (a₁ - t), t + s (a₂ - t), t + s (a₃ - t))`. This file records the
order-and-ring facts about that line:

* the direction is tangent to the angle-sum plane (`dir_sum`);
* `s = 0`, the regular triple itself, keeps every angle positive (`zero_mem`);
* `s = 3` keeps every angle positive exactly when each `aᵢ` exceeds `2t/3`, that is
  `2π/9`; we state it without division as `2 t < 3 aᵢ` (`three_mem`), and the
  angles there are `3 aᵢ - 2 t` (`three_eval`).

The volume along the line (a sum of Lobachevsky values) is analytic and stays in
`QOU/Transcendental`; only the polytope side lives here.
-/

namespace QOU.Core.AngleLine

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The parameters `s` keeping all three angles `α + s u, β + s v, γ + s w`
positive. -/
def lineDomainR (α β γ u v w : R) : Set R :=
  {s | 0 < α + s * u ∧ 0 < β + s * v ∧ 0 < γ + s * w}

/-- The direction from the regular triple to an angle triple is tangent to the
angle-sum plane. -/
theorem dir_sum {π t a₁ a₂ a₃ : R} (ht : 3 * t = π) (h : a₁ + a₂ + a₃ = π) :
    (a₁ - t) + (a₂ - t) + (a₃ - t) = 0 := by
  linear_combination h - ht

/-- The regular triple (`s = 0`) keeps every angle positive. -/
theorem zero_mem {t u v w : R} (ht : 0 < t) : (0 : R) ∈ lineDomainR t t t u v w := by
  refine ⟨?_, ?_, ?_⟩ <;> simpa only [zero_mul, add_zero] using ht

/-- At `s = 3` the angles are `3 aᵢ - 2 t`. -/
theorem three_eval (t a : R) : t + 3 * (a - t) = 3 * a - 2 * t := by ring

/-- `s = 3` keeps every angle positive when each `aᵢ` exceeds `2t/3`. -/
theorem three_mem {t a₁ a₂ a₃ : R} (h₁ : 2 * t < 3 * a₁) (h₂ : 2 * t < 3 * a₂)
    (h₃ : 2 * t < 3 * a₃) :
    (3 : R) ∈ lineDomainR t t t (a₁ - t) (a₂ - t) (a₃ - t) := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [three_eval] <;> linarith

end QOU.Core.AngleLine
