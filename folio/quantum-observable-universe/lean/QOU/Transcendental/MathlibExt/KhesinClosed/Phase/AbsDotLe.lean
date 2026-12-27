import QOU.Transcendental.MathlibExt.KhesinClosed.Phase.ContinuousOnPhaseSingle

/-!
# The circle map of a closed curve in `ℝ³`: `abs_dot_le`

One step towards `phase_const`; see `Phase.lean`.

Archimedean step: T2 abs_dot_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

lemma abs_dot_le (u v : E3) : |u ⬝ᵥ v| ≤ nrm u * nrm v := by
  have h1 := abs_real_inner_le_norm (WithLp.toLp 2 u) (WithLp.toLp 2 v)
  have h2 : inner ℝ (WithLp.toLp 2 u) (WithLp.toLp 2 v) = u ⬝ᵥ v := by
    simp [PiLp.inner_apply, dotProduct, mul_comm]
  rwa [h2] at h1

end MathlibExt.KhesinClosed
