import QOU.Transcendental.MathlibExt.KhesinClosed.Phase.ContinuousWithinAtCpotSeg

/-!
# The circle map of a closed curve in `ℝ³`: `continuousOn_phase`

One step towards `phase_const`; see `Phase.lean`.

Archimedean step: T2 continuousOn_phase
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

section

variable {a : ℝ} {η η' : ℝ → E3} (h : ClosedCurve a η) (h' : ClosedCurve a η')
include h h'

/-- **The circle map is continuous off the curve, also along a straight deformation.** -/
theorem continuousOn_phase : ContinuousOn (fun q : ℝ × E3 => phase a (seg η η' q.1) q.2)
    {q | q.1 ∈ Icc (0 : ℝ) 1 ∧ ∀ t ∈ Icc 0 a, q.2 ≠ seg η η' q.1 t} := by
  intro q hq
  obtain ⟨N, hN, hV⟩ := (h.seg_closed h' hq.1).exists_dir' hq.2
  obtain ⟨h1, h2⟩ := continuousWithinAt_cpot_seg h h' hq.1 hV
  have hsub : {q : ℝ × E3 | q.1 ∈ Icc (0 : ℝ) 1 ∧ ∀ t ∈ Icc 0 a, q.2 ≠ seg η η' q.1 t} ⊆
      Icc 0 1 ×ˢ univ := fun q hq => ⟨hq.1, mem_univ _⟩
  have h3 : ContinuousWithinAt
      (fun q : ℝ × E3 => Circle.exp (cpot N a (seg η η' q.1) q.2 / 2)) _ q :=
    Circle.exp.continuous.continuousAt.comp_continuousWithinAt ((h2.mono hsub).div_const 2)
  refine h3.congr_of_eventuallyEq ?_ (phase_eq (h.seg_closed h' hq.1) hN hV)
  filter_upwards [h1.filter_mono (nhdsWithin_mono _ hsub), self_mem_nhdsWithin] with r hr hr'
  exact phase_eq (h.seg_closed h' hr'.1) hN hr

end

end MathlibExt.KhesinClosed
