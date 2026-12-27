import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMap.ExistsTurn

/-!
# The circle map of a small loop in a space with a chart onto `ℝ³`: `isVar_turn`

One step towards `windingNo_const`; see `CircleMap.lean`.

Archimedean step: T2 isVar_turn
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- The variation of the angle along `f` from `s` to `t`. -/
noncomputable def turn (f : ℝ → Circle) (s t : ℝ) : ℝ := (exists_turn f s t).choose

lemma isVar_turn {f : ℝ → Circle} {s t : ℝ} (hst : s ≤ t) (hf : ContinuousOn f (Icc s t)) :
    IsVar f s t (turn f s t) := (exists_turn f s t).choose_spec hst hf

end MathlibExt.KhesinClosed
