import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingLinear.ClosedCurveLinear

/-!
# Gauss's linking integral under a linear map: `injective_of_det`

One step towards `gaussInt_linear`; see `LinkingLinear.lean`.

Archimedean step: T2 gaussInt_linear linking integral under linear maps
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma injective_of_det {f : E3 →ₗ[ℝ] E3} (hf : LinearMap.det f ≠ 0) : Function.Injective f :=
  (LinearEquiv.ofIsUnitDet (f := f) (v := Pi.basisFun ℝ (Fin 3)) (v' := Pi.basisFun ℝ (Fin 3))
    (by rw [LinearMap.det_toMatrix]; exact hf.isUnit)).injective

end MathlibExt.KhesinClosed
