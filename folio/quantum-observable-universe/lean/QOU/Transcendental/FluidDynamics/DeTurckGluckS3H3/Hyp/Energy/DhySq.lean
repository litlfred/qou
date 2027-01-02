import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.Defs

/-!
# The Biot–Savart field of a field without divergence has finite energy: `dhy_sq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

Archimedean step: T3 `dhy_sq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

/-- `∂ᵥY` has the length `√(|v|² + (∂ᵥc)²)`. -/
lemma dhy_sq (x : H3) (v : T3) : ‖dhy x v‖ ^ 2 = ‖v‖ ^ 2 + (inner ℝ (gch x) v : ℝ) ^ 2 := by
  have h2 := t_mul x
  have h3 := ch_sq x
  rw [← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq, inner3, inner3, inner3]
  simp only [dhy, gch]
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  simp
  grind

end QOU.FluidDynamics.H3
