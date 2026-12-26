/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightConeIntegral.ContinuousBack

set_option autoImplicit false

/-!
# Integration over a cone in the light cone: `measurable_ray`
-/

namespace MathlibExt.LightCone

open MeasureTheory Set

open scoped ENNReal

theorem measurable_ray : Measurable halfRay := by
  refine measurable_pi_lambda _ fun i => ?_
  fin_cases i
  · exact measurable_const
  · exact (measurable_fst.norm.pow_const 2).add (measurable_snd.pow_const 2)
  · exact Complex.measurable_re.comp measurable_fst
  · exact Complex.measurable_im.comp measurable_fst

end MathlibExt.LightCone
