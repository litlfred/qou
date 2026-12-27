import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingLinear.InjectiveOfDet

/-!
# Gauss's linking integral under a linear map: `colMap_apply`

One step towards `gaussInt_linear`; see `LinkingLinear.lean`.

Archimedean step: T2 gaussInt_linear linking integral under linear maps
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- The linear map with the given images of the basis vectors. -/
noncomputable def colMap (c : Fin 3 → E3) : E3 →ₗ[ℝ] E3 := Fintype.linearCombination ℝ c

lemma colMap_apply (c : Fin 3 → E3) (x : E3) :
    colMap c x = x 0 • c 0 + x 1 • c 1 + x 2 • c 2 := by
  simp [colMap, Fintype.linearCombination_apply, Fin.sum_univ_three]

end MathlibExt.KhesinClosed
