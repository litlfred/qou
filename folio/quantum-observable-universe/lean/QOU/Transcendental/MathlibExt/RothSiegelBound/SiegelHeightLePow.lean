import QOU.Transcendental.MathlibExt.RothSiegelBound.SiegelHeightLeBase

/-!
# `RothSiegelBound`: `siegelHeight ≤ 2^{Σ r} · max(1, c(K) · (2B)^{Σ r})`

Split from `QOU.Transcendental.MathlibExt.RothSiegelBound` so that each module carries one
archimedean step (issue #12834, bean `qou-tnz0`).

Archimedean step: T3 siegelHeight_le_pow
-/

open NumberField Finset
open scoped RothSiegelNorm

namespace MvPolynomial

variable {K : Type*} [Field K] [NumberField K] {m : ℕ}

open private c c_nonneg from Mathlib.NumberTheory.NumberField.House in
/-- **The auxiliary polynomial's height, explicitly.**  Combining the exponent bound with the two
size estimates: `siegelHeight ≤ 2^{Σr}·max(1, c(K)·(2B)^{Σr})`. -/
theorem siegelHeight_le_pow [DecidableEq (K →+* ℂ)]
    (r : Fin m → ℕ) (α : Fin m → 𝓞 K) (μ : ℚ) {B : ℝ} (hB1 : 1 ≤ B)
    (hα : ∀ h, house ((algebraMap (𝓞 K) K) (α h)) ≤ B)
    (hE : 2 * Fintype.card ({i // i ∈ (idxBoxF r).filter (fun i => idxWeight r i ≤ μ)}
            × Module.Free.ChooseBasisIndex ℤ (𝓞 K))
          ≤ Fintype.card {n // n ∈ idxBoxF r}) :
    siegelHeight r α μ ≤ (2 : ℝ) ^ (∑ h, r h) * max 1 (c K * (2 * B) ^ (∑ h, r h)) := by
  refine le_trans (siegelHeight_le_base r α μ hE) ?_
  have h1 : (Fintype.card {n // n ∈ idxBoxF r} : ℝ) ≤ (2 : ℝ) ^ (∑ h, r h) := by
    exact_mod_cast card_idxBoxF_le_two_pow r
  have h2 : max 1 ‖auxMatrixInt r α μ‖ ≤ max 1 (c K * (2 * B) ^ (∑ h, r h)) :=
    max_le_max le_rfl (norm_auxMatrixInt_le_house r α μ hB1 hα)
  have h3 : (0 : ℝ) ≤ max 1 ‖auxMatrixInt r α μ‖ := le_trans zero_le_one (le_max_left _ _)
  have h4 : (0 : ℝ) ≤ (2 : ℝ) ^ (∑ h, r h) := by positivity
  exact mul_le_mul h1 h2 h3 h4

end MvPolynomial
