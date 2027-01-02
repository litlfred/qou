import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass

/-!
# Pontryagin's invariant of three-component links: `proj_contDiff`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink`.

Archimedean step: T2 `proj_contDiff`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

namespace Link3
variable (L : Link3)

lemma proj_contDiff (i : Fin 3) {X : ℝ → S3} (hX : Knot X) : ContDiff ℝ 1 fun x : E3 => (X (x i)).v := hX.smooth.comp (by
    first
    | exact (EuclideanSpace.proj (𝕜 := ℝ) i).contDiff
    | simpa using (EuclideanSpace.proj (𝕜 := ℝ) i).contDiff
    | exact (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) i).contDiff)

end Link3

end QOU.TripleLinking
