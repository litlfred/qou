import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingLinear.ColMapApply

/-!
# Gauss's linking integral under a linear map: `colMap_columns`

One step towards `gaussInt_linear`; see `LinkingLinear.lean`.

Archimedean step: T2 gaussInt_linear linking integral under linear maps
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma colMap_columns (f : E3 →ₗ[ℝ] E3) : colMap (fun i => f (Pi.single i 1)) = f := by
  refine LinearMap.ext fun x => ?_
  rw [colMap_apply, ← map_smul, ← map_smul, ← map_smul, ← map_add, ← map_add]
  congr 1
  funext i; fin_cases i <;> simp

end MathlibExt.KhesinClosed
