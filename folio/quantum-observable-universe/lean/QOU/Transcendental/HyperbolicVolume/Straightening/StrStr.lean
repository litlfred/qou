import QOU.Transcendental.HyperbolicVolume.Straightening.StrEqOfVerts
import QOU.Transcendental.HyperbolicVolume.Straightening.StrApply

set_option autoImplicit false

/-!
# Straightening of singular simplices: `str_str`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `str_str`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Straight
variable {ι : Type*} [Fintype ι]
variable [DecidableEq ι]

/-- `str` is idempotent. -/
theorem str_str (σ : C(Bary ι, H3)) : str (str σ) = str σ := str_eq_of_verts (verts_str σ)

end Straight
end QOU.HyperbolicVolume
