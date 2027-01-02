import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.Defs

/-!
# The Biot–Savart field of a field without divergence has finite energy: `cross_split`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

Archimedean step: T3 `cross_split`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

/-- The decomposition of the kernel. -/
lemma cross_split (Y Z O : T3) {c C m : ℝ} (hc : c ≠ 0) :
    cross Y Z = cross (Y - (c / C) • O) (Z - (m / C) • O) + (c ^ 2 / C) • cross O (c⁻¹ • Z - (m / c ^ 2) • Y) := by
  refine PiLp.ext fun i => ?_
  simp only [PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3]
  field_simp
  ring

end QOU.FluidDynamics.H3
