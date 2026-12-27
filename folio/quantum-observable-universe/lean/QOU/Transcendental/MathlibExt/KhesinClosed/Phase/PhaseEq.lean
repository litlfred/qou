import QOU.Transcendental.MathlibExt.KhesinClosed.Phase.ExistsPhase

/-!
# The circle map of a closed curve in `ℝ³`: `phase_eq`

One step towards `phase_const`; see `Phase.lean`.

Archimedean step: T2 phase_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- The circle map of a closed curve. -/
noncomputable def phase (a : ℝ) (η : ℝ → E3) (x : E3) : Circle := (exists_phase a η x).choose

lemma phase_eq {a : ℝ} {η : ℝ → E3} (h : ClosedCurve a η) {N x : E3} (hN : N ⬝ᵥ N = 1)
    (hV : x ∈ V N a η) : phase a η x = Circle.exp (cpot N a η x / 2) :=
  (exists_phase a η x).choose_spec h N hN hV

end MathlibExt.KhesinClosed
