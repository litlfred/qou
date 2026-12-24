import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreen.Symbol
import Mathlib.MeasureTheory.Integral.Pi

/-!
# `integral_torus`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 integral_torus
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
theorem integral_torus (f : C(UnitAddTorus ι, ℂ)) :
    ∫ x : UnitAddTorus ι, f x = ∫ k in cube ι, f fun i => (k i : UnitAddCircle) := by
  have h := measurePreserving_pi (fun _ : ι => volume.restrict (Ioc (-(1 / 2) : ℝ) (-(1 / 2) + 1)))
    (fun _ => (volume : Measure UnitAddCircle)) fun _ => UnitAddCircle.measurePreserving_mk (-(1 / 2))
  rw [← Measure.restrict_pi_pi] at h
  change ∫ x, f x ∂(Measure.pi fun _ => volume) = _
  rw [← h.map_eq, integral_map h.measurable.aemeasurable (map_continuous f).aestronglyMeasurable]
  rfl

end LatticeGreenDecay
