import QOU.Transcendental.MathlibExt.KhesinClosed.LineAngle

/-!
# A curve and a random segment: `measurable_det3`

One step towards `random_rung`; see `RandomRung.lean`.

Archimedean step: T3 measurable_det3
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

noncomputable section

/-- The bound for Gauss's density of a point at `E` with velocity `v` and a segment in the
direction `w`, at the time `t`. -/
def rungU (E v w : E3) (t : ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal (|det3 (E - t • w) v w| / ‖E - t • w‖ ^ 3) +
    ENNReal.ofReal ‖v‖ * ENNReal.ofReal ‖E - t • w‖⁻¹

/-- How fast the point turns around the start of the segment. -/
def turnJ (E v : E3) : ℝ≥0∞ :=
  ENNReal.ofReal (‖E ⨯₃ v‖ / ‖E‖ ^ 2) + ENNReal.ofReal ‖v‖ * ENNReal.ofReal (√‖E‖)⁻¹

lemma measurable_det3 {Z : Type*} [MeasurableSpace Z] {a b c : Z → E3} (ha : Measurable a)
    (hb : Measurable b) (hc : Measurable c) : Measurable fun z => det3 (a z) (b z) (c z) := by
  have h : ∀ {a : Z → E3}, Measurable a → ∀ i, Measurable fun z => a z i := fun h i =>
    (measurable_pi_apply i).comp h
  simp only [det3_expand]
  exact (((h ha 0).mul (((h hb 1).mul (h hc 2)).sub ((h hb 2).mul (h hc 1)))).add
    ((h ha 1).mul (((h hb 2).mul (h hc 0)).sub ((h hb 0).mul (h hc 2))))).add
      ((h ha 2).mul (((h hb 0).mul (h hc 1)).sub ((h hb 1).mul (h hc 0))))

end

end MathlibExt.KhesinClosed
