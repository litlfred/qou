import QOU.Transcendental.HyperbolicVolume.Straightening.StrVertex

set_option autoImplicit false

/-!
# Straightening of singular simplices: `verts_str`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `verts_str`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Straight
variable {ι : Type*} [Fintype ι]
variable [DecidableEq ι]

theorem verts_str (σ : C(Bary ι, H3)) : verts (str σ) = verts σ :=
  funext (str_vertex σ)

end Straight
end QOU.HyperbolicVolume
