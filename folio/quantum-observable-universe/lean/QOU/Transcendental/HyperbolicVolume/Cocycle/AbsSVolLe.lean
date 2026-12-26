import QOU.Transcendental.HyperbolicVolume.Cocycle.VolGeodSimplexLtTop
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The straight volume cocycle: `abs_sVol_le`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cocycle`.

Archimedean step: T3 `abs_sVol_le`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal
open QOU.Archimedean.FiveTermProof IdealTetrahedronConcavity BlochWignerLobachevsky
  ClausenFunctionMathlibFiller

namespace QOU.HyperbolicVolume

theorem abs_sVol_le (v : Fin 4 → H3) : |sVol v| ≤ blochD ωReg := by
  rw [sVol, abs_mul]
  have h1 : |((SignType.sign (det4 (liftH ∘ v)) : SignType) : ℝ)| ≤ 1 := by
    rcases SignType.sign (det4 (liftH ∘ v)) with _ | _ | _ <;> simp
  have h2 : (H3.vol (geodSimplex (Sum.inl ∘ v))).toReal ≤ blochD ωReg :=
    ENNReal.toReal_le_of_le_ofReal blochD_ω_pos.le (vol_geodSimplex_le _)
  rw [abs_of_nonneg ENNReal.toReal_nonneg]
  calc _ ≤ 1 * (H3.vol (geodSimplex (Sum.inl ∘ v))).toReal :=
        mul_le_mul_of_nonneg_right h1 ENNReal.toReal_nonneg
    _ ≤ blochD ωReg := by rw [one_mul]; exact h2

end QOU.HyperbolicVolume
