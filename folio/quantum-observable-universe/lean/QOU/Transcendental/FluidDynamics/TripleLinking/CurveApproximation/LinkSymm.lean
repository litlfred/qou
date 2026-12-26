import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEqLink
import QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicCurve

/-!
# Smooth approximation of closed curves in the 3-sphere, and linking numbers: `link_symm`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.CurveApproximation`.

Archimedean step: T2 `link_symm`

-- Ref: [dgkmsv2009] §2; C. F. Gauss, linking integral.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The linking number is symmetric. -/
lemma link_symm (p : S3) (γ η : ℝ → S3) : link p 1 1 γ η = link p 1 1 η γ := by
  rw [link, link, gaussInt, gaussInt, Measure.volume_eq_prod, ← setIntegral_prod_swap]
  exact integral_congr_ae (Eventually.of_forall fun q => gauss_symm _ _ _ _)

end QOU.TripleLinking
