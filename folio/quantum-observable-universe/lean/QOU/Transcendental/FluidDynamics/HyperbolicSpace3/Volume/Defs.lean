import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The volume of a ball in hyperbolic 3-space: definitions

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.H3

noncomputable instance : MeasurableSpace H3 := borel H3

instance : BorelSpace H3 := ⟨rfl⟩

/-- Lebesgue measure with the density `1/t³`. -/
noncomputable def coordVol : Measure (ℂ × ℝ) :=
  (volume.prod volume).withDensity fun x => ENNReal.ofReal ((x.2 ^ 3)⁻¹)

/-- **The hyperbolic volume.** -/
noncomputable def vol : Measure H3 := coordVol.comap coords

end QOU.FluidDynamics.H3
