import QOU.Transcendental.MathlibExt.KhesinClosed.RandomSegment.MeanInvSq

/-!
# A point and a random segment: `half_le`

One step towards `random_inv`; see `RandomSegment.lean`.

Archimedean step: T3 half_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- Near the start of the segment the distance is at least half of `|E|`. -/
lemma half_le {E w : E3} {r t : ℝ} (ht : 0 < t) (hw : ‖w‖ ≤ r)
    (h : 2 * r * t ≤ ‖E‖) : ‖E‖ / 2 ≤ ‖E - t • w‖ := by
  have h1 := norm_sub_norm_le E (t • w)
  rw [norm_smul, Real.norm_of_nonneg ht.le] at h1
  nlinarith [mul_le_mul_of_nonneg_left hw ht.le]

end MathlibExt.KhesinClosed
