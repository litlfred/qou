/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightConeIntegral.ContinuousForm

set_option autoImplicit false

/-!
# Integration over a cone in the light cone: `continuous_back`
-/

namespace MathlibExt.LightCone

open MeasureTheory Set

open scoped ENNReal

theorem continuous_back : Continuous back := by
  refine continuous_pi fun i => ?_
  fin_cases i
  · exact continuous_fst
  · exact continuous_fst.comp continuous_snd
  · exact Complex.continuous_re.comp (continuous_snd.comp continuous_snd)
  · exact Complex.continuous_im.comp (continuous_snd.comp continuous_snd)

end MathlibExt.LightCone
