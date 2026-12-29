import QOU.Transcendental.MathlibExt.KhesinClosed.LinkSymmetry
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# A bound for the winding number: `continuous_flatDens`

One step towards `windingNo_bound`; see `WindingBound.lean`.

Archimedean step: T2 continuous_flatDens
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

/-- The density of `flat`. It vanishes where the cosine is not negative, and it is of class `C¹`. -/
noncomputable def flatDens (u : ℝ) : ℝ := 4 * max 0 (-Real.cos u) ^ 2

lemma continuous_flatDens : Continuous flatDens := by unfold flatDens; fun_prop

end MathlibExt.KhesinClosed
