import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.Defs

/-!
# Fields of finite energy without divergence and curl on `H³` are zero: `vol_isOpenPos`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique`.

Archimedean step: T3 `vol_isOpenPos`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {W : H3 → T3}

lemma vol_isOpenPos : vol.IsOpenPosMeasure := isOpenPosMeasure_of_mulLeftInvariant_of_compact _ (isCompact_ch_le (cosh 1)) (by
  have h1 : Metric.ball (1 : H3) 1 ⊆ {x | ch x ≤ cosh 1} := fun x hx => ((mem_ball_iff_ch one_pos).1 hx).le
  refine fun h => ?_
  have h2 := measure_mono_null h1 h
  rw [vol_ball 1 one_pos, ENNReal.ofReal_eq_zero] at h2
  have h3 : (1 : ℝ) < sinh 1 := self_lt_sinh_iff.2 one_pos
  have h4 := one_le_cosh 1
  have h5 : 0 < sinh 1 * cosh 1 - 1 := by nlinarith
  exact absurd h2 (not_le.2 (by positivity)))

end QOU.FluidDynamics.H3
