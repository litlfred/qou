import Mathlib.Tactic

/-!
# Φ share equation: the real-field core

Moved out of `QOU.Transcendental.MassTheory.PhiVanishingCyclePeriod` by the per-theorem
strangler (name and namespace unchanged): the equivalence `2/(gP) = t/(PR) ↔ g = 2R/t`, a
field identity over `ℝ` as a carrier.
-/

namespace QOU.Archimedean
namespace PhiVanishingCyclePeriod

/-- Algebraic core: for a nonzero period `P`, `2/(g P) = t/(P R)` iff `g = 2R/t`. -/
theorem share_iff_count (P g t R : ℝ) (hP : P ≠ 0) (hg : g ≠ 0) (ht : t ≠ 0) (hR : R ≠ 0) :
    2 * (1 / (P * g)) = t / (P * R) ↔ g = 2 * (R / t) := by
  rw [mul_one_div, div_eq_div_iff (mul_ne_zero hP hg) (mul_ne_zero hP hR), mul_div_assoc',
    eq_div_iff ht]
  constructor
  · intro h
    exact mul_left_cancel₀ hP (by linear_combination -h)
  · intro h
    linear_combination -P * h

end PhiVanishingCyclePeriod
end QOU.Archimedean
