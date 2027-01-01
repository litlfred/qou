import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Cross.ContinuousCross
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.VectorCalculus

/-!
# The cross product of `ℝ³` in coordinates: `continuous_crossC`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Cross`.

Archimedean step: T2 `continuous_crossC`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/

set_option autoImplicit false

open MeasureTheory Real
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

lemma continuous_crossC {X : Type*} [TopologicalSpace X] {f g : X → EuclideanSpace ℝ (Fin 3)} (hf : Continuous f) (hg : Continuous g) :
    Continuous fun z => cross (f z) (g z) := continuous_cross.comp (hf.prodMk hg)

end QOU.FluidDynamics
