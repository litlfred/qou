import QOU.Transcendental.MathlibExt.RothSiegelBound.SiegelHeightLePow

/-!
# `RothSiegelBound`: `⌈siegelHeight⌉ ≤ C₀ · W^{Σ r}`

Split from `QOU.Transcendental.MathlibExt.RothSiegelBound` so that each module carries one
archimedean step (issue #12834, bean `qou-tnz0`).

Archimedean step: T3 ceil_siegelHeight_le
-/

open NumberField Finset
open scoped RothSiegelNorm

namespace MvPolynomial

variable {K : Type*} [Field K] [NumberField K] {m : ℕ}

open private c from Mathlib.NumberTheory.NumberField.House in
/-- **The auxiliary polynomial's height, as an integer power.**  `⌈siegelHeight⌉ ≤ C₀·W^{Σr}` for
any integers `C₀ ≥ max(1, c K)` and `W ≥ max(1, 4B)`. -/
theorem ceil_siegelHeight_le [DecidableEq (K →+* ℂ)]
    (r : Fin m → ℕ) (α : Fin m → 𝓞 K) (μ : ℚ) {B : ℝ} (hB1 : 1 ≤ B)
    (hα : ∀ h, house ((algebraMap (𝓞 K) K) (α h)) ≤ B)
    (hE : 2 * Fintype.card ({i // i ∈ (idxBoxF r).filter (fun i => idxWeight r i ≤ μ)}
            × Module.Free.ChooseBasisIndex ℤ (𝓞 K))
          ≤ Fintype.card {n // n ∈ idxBoxF r})
    {C₀ W : ℤ} (hC₀1 : 1 ≤ C₀) (hC₀ : c K ≤ (C₀ : ℝ)) (hW : 4 * B ≤ (W : ℝ)) :
    (⌈siegelHeight r α μ⌉ : ℤ) ≤ C₀ * W ^ (∑ h, r h) := by
  have hB0 : (1 : ℝ) ≤ 2 * B := by linarith
  have hC₀R : (1 : ℝ) ≤ (C₀ : ℝ) := by exact_mod_cast hC₀1
  have hmax : max 1 (c K * (2 * B) ^ (∑ h, r h)) ≤ (C₀ : ℝ) * (2 * B) ^ (∑ h, r h) := by
    refine max_le ?_ (mul_le_mul_of_nonneg_right hC₀ (by positivity))
    have h2 : (1 : ℝ) ≤ (2 * B) ^ (∑ h, r h) := one_le_pow₀ hB0
    nlinarith
  have h2 : (2 : ℝ) ^ (∑ h, r h) * max 1 (c K * (2 * B) ^ (∑ h, r h))
      ≤ (2 : ℝ) ^ (∑ h, r h) * ((C₀ : ℝ) * (2 * B) ^ (∑ h, r h)) :=
    mul_le_mul_of_nonneg_left hmax (by positivity)
  have hpow : ((2 : ℝ) ^ (∑ h, r h)) * ((2 : ℝ) ^ (∑ h, r h)) = (4 : ℝ) ^ (∑ h, r h) := by
    rw [← mul_pow]
    norm_num
  have h3 : (2 : ℝ) ^ (∑ h, r h) * ((C₀ : ℝ) * (2 * B) ^ (∑ h, r h))
      = (C₀ : ℝ) * (4 * B) ^ (∑ h, r h) := by
    rw [mul_pow, mul_pow, ← hpow]
    ring
  have h4 : (C₀ : ℝ) * (4 * B) ^ (∑ h, r h) ≤ (C₀ : ℝ) * (W : ℝ) ^ (∑ h, r h) :=
    mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by linarith) hW _) (by linarith)
  have h1 := siegelHeight_le_pow r α μ hB1 hα hE
  refine Int.ceil_le.mpr ?_
  push_cast
  linarith

end MvPolynomial
