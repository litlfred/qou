import QOU.Transcendental.MathlibExt.KhesinClosed.Phase.AbsDotLe

/-!
# The circle map of a closed curve in `ℝ³`: `nrm_cross_le`

One step towards `phase_const`; see `Phase.lean`.

Archimedean step: T2 nrm_cross_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

lemma nrm_cross_le (u v : E3) : nrm (u ⨯₃ v) ≤ nrm u * nrm v := by
  refine (pow_le_pow_iff_left₀ (nrm_nonneg _) (mul_nonneg (nrm_nonneg _) (nrm_nonneg _))
    two_ne_zero).1 ?_
  rw [nrm_sq, cross_dot_cross, mul_pow, nrm_sq, nrm_sq, dotProduct_comm v u]
  nlinarith [mul_self_nonneg (u ⬝ᵥ v)]

end MathlibExt.KhesinClosed
