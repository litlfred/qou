import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Analysis.Fourier.AddCircleMulti

/-!
# A character times an integrable function

Step of `QOU.Transcendental.MathlibExt.LatticeGreen`; bean qou-pddf.

Archimedean step: T3 integrable_mFourier_mul
-/

set_option autoImplicit false

namespace LatticeGreen

open MeasureTheory UnitAddTorus Set Filter Topology

variable {ι : Type*} [Fintype ι]

/-- A character times an integrable function is integrable. -/
theorem integrable_mFourier_mul (v : ι → ℤ) {f : UnitAddTorus ι → ℂ} (hf : Integrable f) :
    MeasureTheory.Integrable fun x => mFourier v x * f x :=
  hf.bdd_mul (mFourier v).continuous.aestronglyMeasurable
    (c := 1) (Filter.Eventually.of_forall fun x => ((mFourier v).norm_coe_le_norm x).trans mFourier_norm.le)

end LatticeGreen
