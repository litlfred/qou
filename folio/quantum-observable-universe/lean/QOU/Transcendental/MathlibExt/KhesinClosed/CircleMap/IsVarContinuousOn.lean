import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMap.IsVarTurn

/-!
# The circle map of a small loop in a space with a chart onto `ℝ³`: `IsVar.continuousOn`

One step towards `windingNo_const`; see `CircleMap.lean`.

Archimedean step: T2 IsVar.continuousOn
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma IsVar.continuousOn {f : ℝ → Circle} {s t w : ℝ} (h : IsVar f s t w) :
    ContinuousOn f (Icc s t) := by
  obtain ⟨θ, h1, h2, -⟩ := h
  exact (Circle.exp.continuous.comp_continuousOn h1).congr h2

end MathlibExt.KhesinClosed
