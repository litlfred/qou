import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.Defs

/-!
# The Biot–Savart field of a field without divergence has finite energy: `dch_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

Archimedean step: T3 `dch_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

/-- Its derivative. -/
lemma dch_mul (y x : H3) (v : T3) :
    inner ℝ (gch (y * x)) v = ch y⁻¹ * inner ℝ (gch x) v - inner ℝ (hy y⁻¹) (dhy x v) := by
  have h1 := y.pos.ne'
  have h2 := x.pos.ne'
  rw [inner3, inner3, inner3]
  simp [ch_eq, hy, gch, dhy, mul_z, mul_t, inv_z, inv_t]
  field_simp
  ring

end QOU.FluidDynamics.H3
