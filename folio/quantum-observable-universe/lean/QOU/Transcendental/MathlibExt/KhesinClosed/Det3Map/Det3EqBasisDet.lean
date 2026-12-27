import QOU.Transcendental.MathlibExt.KhesinClosed.RingCrossing.Det3Expand
import Mathlib.LinearAlgebra.Determinant

/-!
# The triple product and linear maps: `det3_eq_basis_det`

One step towards `det3_columns`; see `Det3Map.lean`.

Archimedean step: T2 det3_eq_basis_det
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- The triple product is the determinant in the standard basis. -/
lemma det3_eq_basis_det (v : Fin 3 → E3) :
    det3 (v 0) (v 1) (v 2) = (Pi.basisFun ℝ (Fin 3)).det v := by
  rw [Pi.basisFun_det_apply]
  refine (triple_product_eq_det _ _ _).trans (congrArg _ ?_)
  funext i; fin_cases i <;> rfl

end MathlibExt.KhesinClosed
