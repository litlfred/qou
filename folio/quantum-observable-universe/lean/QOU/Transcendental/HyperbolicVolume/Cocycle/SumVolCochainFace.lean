import QOU.Transcendental.HyperbolicVolume.Cocycle.VertsFace

set_option autoImplicit false

/-!
# The straight volume cocycle: `sum_volCochain_face`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cocycle`.

Archimedean step: T3 `sum_volCochain_face`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal
open QOU.Archimedean.FiveTermProof IdealTetrahedronConcavity BlochWignerLobachevsky
  ClausenFunctionMathlibFiller

namespace QOU.HyperbolicVolume

theorem sum_volCochain_face (τ : C(Bary (Fin 5), H3)) :
    ∑ j : Fin 5, (-1 : ℝ) ^ (j : ℕ) * volCochain (face j τ) = 0 := by
  simp only [volCochain, verts_face]; exact sum_sVol_faces (verts τ)

end QOU.HyperbolicVolume
