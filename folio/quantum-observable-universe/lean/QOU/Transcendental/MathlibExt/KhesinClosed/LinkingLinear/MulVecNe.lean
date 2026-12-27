import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingLinear.ClosedCurveMulVec

/-!
# Gauss's linking integral under a linear map: `mulVec_ne`

One step towards `Gauss's`; see `LinkingLinear.lean`.

Archimedean step: T2 mulVec_ne
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real Matrix
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma mulVec_ne {A : Matrix (Fin 3) (Fin 3) ℝ} (hA : A.det ≠ 0) {x y : E3} (h : x ≠ y) :
    A *ᵥ x ≠ A *ᵥ y := fun e =>
  h (Matrix.mulVec_injective_of_isUnit ((Matrix.isUnit_iff_isUnit_det A).2 hA.isUnit) e)

end MathlibExt.KhesinClosed
