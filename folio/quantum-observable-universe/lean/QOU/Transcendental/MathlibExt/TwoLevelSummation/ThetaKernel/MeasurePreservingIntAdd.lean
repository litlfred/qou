import QOU.Transcendental.MathlibExt.TwoLevelSummation.ThetaKernel.SummableThetaBound

/-!
# The theta kernel on a spiral: `measurePreserving_int_add`

A step of `ThetaKernel`.

Archimedean step: T2 measurePreserving_int_add
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology MathlibExt.QBorel
open MathlibExt.QEulerSeries (pochInf_ne_zero)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiThetaTerm_summable
    norm_jacobiThetaTerm)
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri tri_sub_one)

theorem measurePreserving_int_add (c : ℤ) : MeasurePreserving (MeasurableEquiv.addRight c)
    Measure.count Measure.count := by
  refine ⟨MeasurableEquiv.measurable _, ?_⟩
  ext s hs
  rw [Measure.map_apply (MeasurableEquiv.measurable _) hs, Measure.count_apply hs,
    Measure.count_apply (hs.preimage (MeasurableEquiv.measurable _))]
  congr 1
  exact Set.encard_preimage_of_bijective (MeasurableEquiv.bijective _) s

end MathlibExt.TwoLevel
