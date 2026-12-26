import MathlibExt.TorusEndomorphism
import Mathlib.MeasureTheory.Measure.Haar.Unique
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic

/-!
# Surjective endomorphisms of the torus preserve the measure

A continuous surjection of compact groups preserves Haar measure.

Step of `QOU.Transcendental.MathlibExt.LatticeGreen`; bean qou-pddf.

Archimedean step: T3 measurePreserving_torusHom
-/

set_option autoImplicit false

namespace LatticeGreen

open MeasureTheory UnitAddTorus Set Filter Topology

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- A linearly independent family gives a measure-preserving map. -/
theorem measurePreserving_torusHom {a : ι → ι → ℤ} (ha : LinearIndependent ℤ a) :
    MeasureTheory.MeasurePreserving (torusHom a) volume volume := by
  haveI : (volume : Measure (UnitAddTorus ι)).IsAddHaarMeasure :=
    inferInstanceAs (Measure.pi fun _ : ι => (volume : Measure UnitAddCircle)).IsAddHaarMeasure
  have hcont : Continuous (torusHom a) :=
    continuous_pi fun _ => continuous_finset_sum _ fun j _ => (continuous_apply j).zsmul _
  exact AddMonoidHom.measurePreserving hcont (surjective_torusHom ha) rfl

end LatticeGreen
