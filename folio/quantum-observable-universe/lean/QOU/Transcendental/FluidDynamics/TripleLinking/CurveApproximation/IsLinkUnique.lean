import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEqLink
import QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicCurve

/-!
# Smooth approximation of closed curves in the 3-sphere, and linking numbers: `unique`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.CurveApproximation`.

Archimedean step: T2 `unique`

-- Ref: [dgkmsv2009] §2; C. F. Gauss, linking integral.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma IsLink.unique {γ η : ℝ → S3} (h : S3.ClosedCurve 1 γ) (h' : S3.ClosedCurve 1 η) {n m : ℤ} (hn : IsLink γ η n) (hm : IsLink γ η m) : n = m := by
  obtain ⟨p, h1, h2⟩ := S3.exists_off_curves h h'
  exact_mod_cast (hn p h1 h2).symm.trans (hm p h1 h2)

end QOU.TripleLinking
