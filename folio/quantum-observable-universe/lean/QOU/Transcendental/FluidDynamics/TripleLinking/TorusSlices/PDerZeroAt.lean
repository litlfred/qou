import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.ZeroAtEq

/-!
# Degrees of continuous maps of the 3-torus into the 2-sphere on the coordinate tori: `pDer_zeroAt`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices`.

Archimedean step: T2 `pDer_zeroAt`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma pDer_zeroAt {G : E3 → ℍ[ℝ]} (h : ContDiff ℝ 1 G) (i j : Fin 3) (x : E3) :
    pDer (fun x => G (zeroAt i x)) j x = if j = i then 0 else pDer G j (zeroAt i x) := by
  have d : HasFDerivAt (zeroAt i) (ContinuousLinearMap.id ℝ E3 - (ContinuousLinearMap.proj i : E3 →L[ℝ] ℝ).smulRight (Pi.single i (1 : ℝ) : E3)) x := by
    rw [funext (zeroAt_eq i)]
    exact (hasFDerivAt_id x).sub ((ContinuousLinearMap.proj i : E3 →L[ℝ] ℝ).smulRight (Pi.single i (1 : ℝ) : E3)).hasFDerivAt
  have := ((h.differentiable one_ne_zero _).hasFDerivAt.comp x d).fderiv
  rw [pDer, show fderiv ℝ (fun x => G (zeroAt i x)) x = _ from this, ContinuousLinearMap.comp_apply]
  split_ifs with hj
  · subst hj; simp
  · simp [pDer, Ne.symm hj]

end QOU.TripleLinking
