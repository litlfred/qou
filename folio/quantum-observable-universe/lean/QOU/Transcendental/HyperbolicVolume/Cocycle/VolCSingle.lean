import QOU.Transcendental.HyperbolicVolume.Cocycle.VolCBdry

set_option autoImplicit false

/-!
# The straight volume cocycle: `volC_single`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cocycle`.

Archimedean step: T3 `volC_single`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal
open QOU.Archimedean.FiveTermProof IdealTetrahedronConcavity BlochWignerLobachevsky
  ClausenFunctionMathlibFiller

namespace QOU.HyperbolicVolume

/-- `volC` on a single simplex. -/
theorem volC_single (σ : C(Bary (Fin 4), H3)) (r : ℝ) :
    volC (Finsupp.single σ r) = r * volCochain σ := by
  simp [volC, Finsupp.linearCombination_single]

end QOU.HyperbolicVolume
