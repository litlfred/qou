import QOU.Transcendental.HyperbolicVolume.Cocycle.AbsSVolLe

set_option autoImplicit false

/-!
# The straight volume cocycle: `abs_volCochain_le`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cocycle`.

Archimedean step: T3 `abs_volCochain_le`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal
open QOU.Archimedean.FiveTermProof IdealTetrahedronConcavity BlochWignerLobachevsky
  ClausenFunctionMathlibFiller

namespace QOU.HyperbolicVolume

/-- **`|volCochain σ| ≤ Cl₂(π/3)`.** -/
theorem abs_volCochain_le (σ : C(Bary (Fin 4), H3)) :
    |volCochain σ| ≤ ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := by
  rw [← blochD_ω_eq_Cl_2]; exact abs_sVol_le _

end QOU.HyperbolicVolume
