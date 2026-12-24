import QOU.Transcendental.HyperbolicVolume.Cocycle.SVolSmulH

set_option autoImplicit false

/-!
# The straight volume cocycle: `volCochain_smulH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cocycle`.

Archimedean step: T3 `volCochain_smulH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal
open QOU.Archimedean.FiveTermProof IdealTetrahedronConcavity BlochWignerLobachevsky
  ClausenFunctionMathlibFiller

namespace QOU.HyperbolicVolume

/-- **Invariance under the isometries `SL₂(ℂ)`.** -/
theorem volCochain_smulH (g : SL2) (σ : C(Bary (Fin 4), H3)) :
    volCochain ((⟨smulH g, continuous_smulH g⟩ : C(H3, H3)).comp σ) = volCochain σ :=
  sVol_smulH g (verts σ)

end QOU.HyperbolicVolume
