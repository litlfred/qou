import QOU.Transcendental.QCalculus.HadamardMinimumModulus.GrowthDNonneg

/-!
# `HadamardMinimumModulus`, step 11 of 15: `exponent_le_growthD`

Split from `QOU.Transcendental.QCalculus.HadamardMinimumModulus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exponent_le_growthD
-/

namespace QOU.Mathlib.HadamardMinimumModulus

open HadamardFactorization
open QOU.Mathlib.CanonicalProductGrowth
open WeierstrassFactorEstimate (expSum)

theorem exponent_le_growthD (p : ℕ) {ρ σ τ C S v : ℝ} (hv : 1 ≤ v) (hσ : 0 ≤ σ)
    (hστ : σ < τ) (hρτ : ρ ≤ τ) (hC : 0 ≤ C) (hS : 0 ≤ S) :
    C * v ^ ρ + minModConst p σ v * S * v ^ σ ≤ growthD p σ τ C S * v ^ τ := by
  have hv0 : 0 < v := by linarith
  set ε := τ - σ with hε
  have hεpos : 0 < ε := by linarith
  have h1 : v ^ ρ ≤ v ^ τ := Real.rpow_le_rpow_of_exponent_le hv hρτ
  have h2 : v ^ σ ≤ v ^ τ := Real.rpow_le_rpow_of_exponent_le hv hστ.le
  have h3 : Real.log (2 * v) * v ^ σ ≤ 2 ^ ε / ε * v ^ τ := by
    have hl := Real.log_le_rpow_div (by linarith : (0 : ℝ) ≤ 2 * v) hεpos
    rw [Real.mul_rpow (by norm_num) hv0.le] at hl
    have hvσ : 0 ≤ v ^ σ := Real.rpow_nonneg hv0.le σ
    have hτ : v ^ ε * v ^ σ = v ^ τ := by
      rw [← Real.rpow_add hv0]; congr 1; rw [hε]; ring
    calc Real.log (2 * v) * v ^ σ ≤ 2 ^ ε * v ^ ε / ε * v ^ σ :=
          mul_le_mul_of_nonneg_right hl hvσ
      _ = 2 ^ ε / ε * (v ^ ε * v ^ σ) := by ring
      _ = 2 ^ ε / ε * v ^ τ := by rw [hτ]
  have hsplit : minModConst p σ v * S * v ^ σ
      = (2 + p * 2 ^ (p + 1)) * S * v ^ σ
        + (σ + 1) * 2 ^ σ * S * (Real.log (2 * v) * v ^ σ) := by
    unfold minModConst; ring
  have hD : growthD p σ τ C S * v ^ τ
      = C * v ^ τ + (2 + p * 2 ^ (p + 1)) * S * v ^ τ
        + (σ + 1) * 2 ^ σ * S * (2 ^ ε / ε * v ^ τ) := by
    unfold growthD; rw [← hε]; ring
  rw [hsplit, hD]
  have hc1 : 0 ≤ (2 + p * 2 ^ (p + 1)) * S := by positivity
  have hc2 : 0 ≤ (σ + 1) * 2 ^ σ * S := by
    have : 0 ≤ σ + 1 := by linarith
    positivity
  have e1 := mul_le_mul_of_nonneg_left h1 hC
  have e2 := mul_le_mul_of_nonneg_left h2 hc1
  have e3 := mul_le_mul_of_nonneg_left h3 hc2
  nlinarith

end QOU.Mathlib.HadamardMinimumModulus
