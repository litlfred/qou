import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.IsPerPDer

/-!
# The degree of maps of the 3-torus into the 3-sphere: `contDiff_pDer`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree`.

Archimedean step: T2 `contDiff_pDer`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma contDiff_pDer {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {f : E3 → F} (hf : ContDiff ℝ 2 f) (i : Fin 3) :
    ContDiff ℝ 1 (pDer f i) := (hf.fderiv_right (m := 1) (by norm_num)).clm_apply contDiff_const

end QOU.TripleLinking
