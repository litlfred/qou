import QOU.Transcendental.Confinement.WedderburnCatalanBridge.CatalanDirichletSeriesLeibniz1213
import QOU.Confinement.WedderburnMassFormula
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# `WedderburnCatalanBridge`, step 3 of 4: `wedderburn_catalan_G_mem_leibniz_12_13`

Split from `QOU.Transcendental.Confinement.WedderburnCatalanBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 wedderburn_catalan_G_mem_leibniz_12_13
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.Interactions.WedderburnCatalanBridge


set_option maxHeartbeats 800000 in
/-- `QOU.Interactions.catalan_G` (the series `∑' k, (-1)^k / (2k+1)^2`) lies strictly inside the
Leibniz bracket `(S₁₂, S₁₃)`: it lies in `[S₁₄, S₁₅]`, and `S₁₂ < S₁₄`, `S₁₅ < S₁₃`. -/
theorem wedderburn_catalan_G_mem_leibniz_12_13 :
    (102476291858462752 / 111983464450883025 : ℝ) < QOU.Interactions.catalan_G ∧
      QOU.Interactions.catalan_G <
        (102476291858462752 / 111983464450883025 : ℝ) + 1 / 625 := by
  set f : ℕ → ℝ := fun k => ((2 * (k : ℝ) + 1) ^ 2)⁻¹ with hf_def
  have hfs : Summable f := by
    refine Summable.of_nonneg_of_le (fun k => by positivity) (fun k => ?_)
      QOU.Transcendental.Volumes.summable_inv_succ_sq
    have hk : (0 : ℝ) ≤ (k : ℝ) := k.cast_nonneg
    simp only [hf_def]
    rw [one_div]
    gcongr
    nlinarith
  have hfl := hfs.tendsto_alternating_series_tsum
  have hGeq : (∑' k : ℕ, (-1 : ℝ) ^ k * f k) = QOU.Interactions.catalan_G := by
    unfold QOU.Interactions.catalan_G QOU.Transcendental.Volumes.catalanConstant
    exact tsum_congr (fun k => by simp only [hf_def, div_eq_mul_inv])
  rw [hGeq] at hfl
  have hf_anti : Antitone f := by
    intro a b hab
    have hab' : (a : ℝ) ≤ (b : ℝ) := Nat.cast_le.mpr hab
    simp only [hf_def]
    gcongr
  have hlow := hf_anti.alternating_series_le_tendsto hfl 7
  have hup := hf_anti.tendsto_le_alternating_series hfl 7
  have h14 : (102476291858462752 / 111983464450883025 : ℝ) <
      ∑ i ∈ Finset.range (2 * 7), (-1 : ℝ) ^ i * f i := by
    norm_num [hf_def, Finset.sum_range_succ]
  have h15 : ∑ i ∈ Finset.range (2 * 7 + 1), (-1 : ℝ) ^ i * f i <
      (102476291858462752 / 111983464450883025 : ℝ) + 1 / 625 := by
    norm_num [hf_def, Finset.sum_range_succ]
  exact ⟨lt_of_lt_of_le h14 hlow, lt_of_le_of_lt hup h15⟩


end QOU.Interactions.WedderburnCatalanBridge
