import QOU.Transcendental.HyperbolicVolume.Cocycle.SumVolCochainFace

set_option autoImplicit false

/-!
# The straight volume cocycle: `volC_bdry`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cocycle`.

Archimedean step: T3 `volC_bdry`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal
open QOU.Archimedean.FiveTermProof IdealTetrahedronConcavity BlochWignerLobachevsky
  ClausenFunctionMathlibFiller

namespace QOU.HyperbolicVolume

/-- **`volC` vanishes on boundaries.** -/
theorem volC_bdry (c : Chain 4) : volC (bdry 3 c) = 0 := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add f g hf hg => rw [map_add, map_add, hf, hg, add_zero]
  | single τ r =>
    rw [bdry, Finsupp.linearCombination_single, map_smul, map_sum]
    simp only [map_smul, volC, Finsupp.linearCombination_single, smul_eq_mul, one_mul]
    rw [sum_volCochain_face τ, mul_zero]

end QOU.HyperbolicVolume
