import QOU.Transcendental.MathlibExt.KhesinClosed.Phase.ContinuousOnPhase

/-!
# The circle map of a closed curve in `ℝ³`: `continuousOn_phase_single`

One step towards `phase_const`; see `Phase.lean`.

Archimedean step: T2 continuousOn_phase_single
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- The circle map is continuous off the curve. -/
lemma continuousOn_phase_single {a : ℝ} {η : ℝ → E3} (h : ClosedCurve a η) :
    ContinuousOn (phase a η) {x | ∀ t ∈ Icc 0 a, x ≠ η t} := by
  have h1 := (continuousOn_phase h h).comp (f := fun x : E3 => ((0 : ℝ), x))
    (s := {x | ∀ t ∈ Icc 0 a, x ≠ η t}) (by fun_prop)
    fun x hx => ⟨⟨le_rfl, zero_le_one⟩, by rw [seg_zero]; exact hx⟩
  simpa only [Function.comp_def, seg_zero] using h1

end MathlibExt.KhesinClosed
