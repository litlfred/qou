import Mathlib.Algebra.Group.Commute.Units
import Mathlib.Algebra.Ring.Commute
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The two Dirac operators and the charge

Exact steps behind the comparison of the categorical Dirac operator `q⁻¹ N + h P`, `h = 1 - q⁻¹`,
with the Dirac clock generator, whose square gives the twist. No measured value appears.

* `massless_twisted`: a state killed by the twisted categorical operator obeys
  `N + (q - 1) (P + V) = 0`. The two weights enter only through `q - 1`.
* `twisted_square`: the square of a shifted operator has a term linear in the charge, which depends
  on the operator itself, and a term quadratic in the charge.
* `line_meeting`: for a line with twist `u ^ (m ^ 2)` the twist of a pair over the two twists is
  `u ^ (2 m n)`.
* `charge_symbol_meeting`: the same exponent from symbols `m G`, `n G` with `G ^ 2 = 1`.
* `strength_from_rate`: if the potential is `f · c · s` with `(q - 1) c = 1`, then `(q - 1) v = f s`.
-/

namespace QOU.Electromagnetism.TwoDiracOperators

/-- **The weights are a speed.** In any ring with `q p = p q = 1`, for operators `N`, `P`, `V` and a
state `x`: the twisted operator `p N + (1 - p) (P + V)` kills `x` exactly when
`N + (q - 1) (P + V)` does. -/
theorem massless_twisted {A : Type*} [Ring A] {q p : A} (h : q * p = 1) (h' : p * q = 1)
    (N P V x : A) :
    (p * N + (1 - p) * (P + V)) * x = 0 ↔ (N + (q - 1) * (P + V)) * x = 0 := by
  have k : q * (p * N + (1 - p) * (P + V)) = N + (q - 1) * (P + V) := by
    rw [mul_add, ← mul_assoc, ← mul_assoc, h, one_mul, mul_sub, mul_one, h]
  have k' : p * (N + (q - 1) * (P + V)) = p * N + (1 - p) * (P + V) := by
    rw [mul_add, ← mul_assoc, mul_sub, mul_one, h']
  constructor
  · intro H; rw [← k, mul_assoc, H, mul_zero]
  · intro H; rw [← k', mul_assoc, H, mul_zero]

/-- The square of an operator shifted by a charge times a potential. -/
theorem twisted_square {A : Type*} [Ring A] (D V : A) (c : ℤ) :
    (D + c • V) ^ 2 = D ^ 2 + c • (D * V + V * D) + (c * c) • V ^ 2 := by
  simp only [pow_two, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_add, mul_smul]
  abel

/-- **The meeting of two lines.** -/
theorem line_meeting {G : Type*} [Group G] (u : G) (m n : ℤ) :
    u ^ ((m + n) ^ 2) * (u ^ (m ^ 2))⁻¹ * (u ^ (n ^ 2))⁻¹ = u ^ (2 * (m * n)) := by
  rw [← zpow_neg, ← zpow_neg, ← zpow_add, ← zpow_add]; congr 1; ring

/-- The exponent of a meeting as the anticommutator of two charge symbols. -/
theorem charge_symbol_meeting {A : Type*} [Ring A] (G : A) (hG : G * G = 1) (m n : ℤ) :
    (m • G) * (n • G) + (n • G) * (m • G) = (2 * (m * n)) • (1 : A) := by
  simp only [smul_mul_assoc, mul_smul_comm, hG, smul_smul, ← add_smul]
  congr 1; ring

/-- **The strength from the rate of meetings.** -/
theorem strength_from_rate {R : Type*} [CommRing R] {q c f s v : R} (hc : (q - 1) * c = 1)
    (hv : v = f * c * s) : (q - 1) * v = f * s := by
  rw [hv]; linear_combination f * s * hc

end QOU.Electromagnetism.TwoDiracOperators
