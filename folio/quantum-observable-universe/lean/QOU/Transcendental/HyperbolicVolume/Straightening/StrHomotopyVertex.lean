import QOU.Transcendental.HyperbolicVolume.Straightening.StrHomotopyApply

set_option autoImplicit false

/-!
# Straightening of singular simplices: `strHomotopy_vertex`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `strHomotopy_vertex`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

section Homotopy
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The homotopy is constant at the vertices. -/
theorem strHomotopy_vertex (σ : C(Bary ι, H3)) (s : unitInterval) (i : ι) :
    strHomotopy σ (s, vertex i) = σ (vertex i) := by
  rw [strHomotopy_apply, str_vertex, geodPt_self]

end Homotopy
end QOU.HyperbolicVolume
