import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingLinear.ColMapColumns

/-!
# Gauss's linking integral under a linear map: `det_colMap`

One step towards `gaussInt_linear`; see `LinkingLinear.lean`.

Archimedean step: T2 gaussInt_linear linking integral under linear maps
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma det_colMap (c : Fin 3 → E3) :
    LinearMap.det (colMap c) = (Pi.basisFun ℝ (Fin 3)).det c := by
  rw [← det3_columns, ← det3_eq_basis_det]
  simp [colMap_apply]

end MathlibExt.KhesinClosed
