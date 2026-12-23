import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs

/-!
# `LiWangRegulatorPeriods`, step 8 of 51: `steinbergSection_ne_zero`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 steinbergSection_ne_zero
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open QOU.MathlibExt

/-- The section has no zeros. -/
theorem steinbergSection_ne_zero {z b : ℂ} (hz : z ≠ 0) : steinbergSection z b ≠ 0 := by
  unfold steinbergSection; split_ifs
  · exact mul_ne_zero (exp_ne_zero _) (zpow_ne_zero _ hz)
  · exact exp_ne_zero _

end QOU.MassTheory.LiWangRegulatorPeriods
