import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# The Jones variance is positive for `δ ≥ 2`, over an ordered commutative ring

For the Temperley–Lieb generator sum at the Jones parameter, the variance per generator is
`v = δ·ε − ε²` with `ε = δ⁻¹`, that is `1 − δ⁻²`. `jones_variance_pos` says it is positive as
soon as `δ ≥ 2`. Nothing about the reals is used: over any ordered commutative ring, if `δ`
has an inverse `ε` (`δ·ε = 1`) and `2 ≤ δ`, then `0 < ε ≤ 1/2` (written `2ε ≤ 1`), so
`δε − ε² = 1 − ε² > 0`. Over `ℝ` take `ε = δ⁻¹`.

Moved out of `QOU/Transcendental/Observations/QCltMarkovJonesPositivity.lean` (strangler
ratchet `transcendental-per-theorem`), where it was stated over `ℝ` with `δ⁻¹`; the name and
namespace are unchanged.
-/

namespace QOU.Observations.QCltMarkovJonesPositivity

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The Jones variance is positive.** If `2 ≤ δ` and `δ·ε = 1`, then `0 < δ·ε − ε²`. -/
theorem jones_variance_pos {δ ε : R} (hδ : 2 ≤ δ) (hε : δ * ε = 1) : 0 < δ * ε - ε ^ 2 := by
  have hδ0 : 0 < δ := by linarith
  have hε0 : 0 < ε := pos_of_mul_pos_right (by rw [hε]; exact one_pos) hδ0.le
  have h2 : 2 * ε ≤ 1 := by
    have := mul_le_mul_of_nonneg_right hδ hε0.le
    linarith
  nlinarith

end QOU.Observations.QCltMarkovJonesPositivity
