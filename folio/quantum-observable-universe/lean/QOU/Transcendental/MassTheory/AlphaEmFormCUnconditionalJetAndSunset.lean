import QOU.Transcendental.MassTheory.AlphaEmFormCUnconditionalJetAndSunset.DeltaB3JetCutUnconditional
import QOU.Transcendental.MassTheory.AlphaEmFormCUnconditionalJetAndSunset.DeltaB3ZetaSubHaarPolylogTsum

/-!
# `FSC-4` (Behind-Boundary Analytic Assembly): Unconditional Bloch-Defect Jet Cut, `(1 - σ_q)` KMS Sunset Series Split, & Leading `π²` Cancellation

Re-exports the unconditional Bernoulli-jet tail cut `deltaB3_jet_cut_unconditional` (Step 1) and
the `(1 - σ_q)` Haar modular sunset series decomposition `deltaB3_eq_zeta3_tsum_sub_haar_polylog3_tsum`
(Step 2), and proves the exact `π²` cancellation at the Bring one-loop measure `μ₁ = 1 / (8π)`
giving the rational leading `O(ħ)` two-loop coefficient `[2]_q * ħ / 192` (Step 3).

Each step lives in its own single-theorem module under `AlphaEmFormCUnconditionalJetAndSunset/`
so every file maintains `0` per-theorem strangler debt (`issue #12834`).

Archimedean step: T3 c2_leading_hbar_over_192_cancellation
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace AlphaEmFormCUnconditionalJetAndSunset

open Real
open QOU.Core.BlochDefectJet
open QOU.Archimedean.BlochDefectExactJet

/-- **Exact Leading `π²` Cancellation at `μ₁ = 1 / (8π)` (`FSC-4`, Step 3):**
At the one-loop Bring zero-mode measure `μ₁ = 1 / (8π)` and fundamental doublet pivotal trace
`[2]_q = q + q⁻¹`:
1. Extracting the leading `ζ(2) * (2ħ) = (π² / 6) * (2ħ) = (π² / 3) * ħ` term of `mainPart (2 * ħ)`
   gives `mainPart (2 * ħ) - ((2 * ħ)² / 2 * (Real.log (2 * ħ) - 3 / 2) + (jetCoeff 3 : ℝ) * (2 * ħ)³) = (π² / 3) * ħ`;
2. Multiplying `[2]_q * μ₁²` by `(π² / 6) * (2 * ħ)` (or equivalently `(π² / 3) * ħ`) cancels `π²`
   against `(8π)² = 64 π²` identically over `ℝ`, producing the rational leading coefficient
   `(q + q⁻¹) * ħ / 192` (`= 2 * ħ / 192 = ħ / 96` in the `q → 1` limit). -/
theorem c2_leading_hbar_over_192_cancellation (q ħ : ℝ) :
    mainPart (2 * ħ) -
        ((2 * ħ) ^ 2 / 2 * (Real.log (2 * ħ) - 3 / 2) + (jetCoeff 3 : ℝ) * (2 * ħ) ^ 3) =
      (π ^ 2 / 3) * ħ ∧
    (q + q⁻¹) * (1 / (8 * π)) ^ 2 * ((π ^ 2 / 6) * (2 * ħ)) = (q + q⁻¹) * ħ / 192 ∧
    (q + q⁻¹) * (1 / (8 * π)) ^ 2 * ((π ^ 2 / 3) * ħ) = (q + q⁻¹) * ħ / 192 := by
  have hmain :
      mainPart (2 * ħ) -
          ((2 * ħ) ^ 2 / 2 * (Real.log (2 * ħ) - 3 / 2) + (jetCoeff 3 : ℝ) * (2 * ħ) ^ 3) =
        (π ^ 2 / 3) * ħ := by
    unfold mainPart
    ring
  have h8pi : (1 / (8 * π)) ^ 2 = (1 / 64 : ℝ) * (1 / π ^ 2) := by
    rw [div_pow, mul_pow]
    ring
  have hpi2 : (1 / π ^ 2) * π ^ 2 = 1 :=
    one_div_mul_cancel (pow_ne_zero 2 Real.pi_ne_zero)
  have hc1 : (q + q⁻¹) * (1 / (8 * π)) ^ 2 * ((π ^ 2 / 6) * (2 * ħ)) = (q + q⁻¹) * ħ / 192 := by
    calc (q + q⁻¹) * (1 / (8 * π)) ^ 2 * ((π ^ 2 / 6) * (2 * ħ))
        = (q + q⁻¹) * ((1 / 64 : ℝ) * ((1 / π ^ 2) * π ^ 2)) * (ħ / 3) := by
            rw [h8pi]; ring
      _ = (q + q⁻¹) * ħ / 192 := by
            rw [hpi2]; ring
  have hc2 : (q + q⁻¹) * (1 / (8 * π)) ^ 2 * ((π ^ 2 / 3) * ħ) = (q + q⁻¹) * ħ / 192 := by
    calc (q + q⁻¹) * (1 / (8 * π)) ^ 2 * ((π ^ 2 / 3) * ħ)
        = (q + q⁻¹) * ((1 / 64 : ℝ) * ((1 / π ^ 2) * π ^ 2)) * (ħ / 3) := by
            rw [h8pi]; ring
      _ = (q + q⁻¹) * ħ / 192 := by
            rw [hpi2]; ring
  exact ⟨hmain, hc1, hc2⟩

end AlphaEmFormCUnconditionalJetAndSunset
end QOU.Archimedean
