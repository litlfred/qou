import QOU.Transcendental.Confinement.WedderburnCatalanBridge
import QOU.Confinement.WedderburnMassFormula
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# `WedderburnCatalanBridge`, step 2 of 4: `catalanDirichletSeries_leibniz_12_13`

Split from `QOU.Transcendental.Confinement.WedderburnCatalanBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 catalanDirichletSeries_leibniz_12_13
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.Interactions.WedderburnCatalanBridge


set_option maxHeartbeats 800000 in
/-- Certified 12-term / 13-term Leibniz alternating-series enclosure for `catalanDirichletSeries`:
`S₁₂ ≤ catalanDirichletSeries ≤ S₁₃`, with `S₁₂ = 102476291858462752 / 111983464450883025` and
`S₁₃ = S₁₂ + 1 / 625`. -/
theorem catalanDirichletSeries_leibniz_12_13 :
    (102476291858462752 / 111983464450883025 : ℝ) ≤ catalanDirichletSeries ∧
      catalanDirichletSeries ≤
        (102476291858462752 / 111983464450883025 : ℝ) + 1 / 625 := by
  set f : ℕ → ℝ := fun k => ((2 * (k : ℝ) + 1) ^ 2)⁻¹ with hf_def
  have hbase : Summable (fun n : ℕ => 1 / ((n + 1 : ℕ) : ℝ) ^ 2) :=
    (summable_nat_add_iff 1).mpr (Real.summable_one_div_nat_pow.mpr one_lt_two)
  have hfs : Summable f := by
    refine Summable.of_nonneg_of_le (fun k => by positivity) (fun k => ?_) hbase
    have hk : (0 : ℝ) ≤ (k : ℝ) := k.cast_nonneg
    simp only [hf_def]
    push_cast
    rw [one_div]
    gcongr
    all_goals first | positivity | nlinarith [hk]
  have hfl := hfs.tendsto_alternating_series_tsum
  have hGeq : (∑' k : ℕ, (-1 : ℝ) ^ k * f k) = catalanDirichletSeries := by
    unfold catalanDirichletSeries QOU.Transcendental.Volumes.catalanConstant
    congr 1
  rw [hGeq] at hfl
  have hf_anti : Antitone f := by
    intro a b hab
    have hab' : (a : ℝ) ≤ (b : ℝ) := Nat.cast_le.mpr hab
    have ha : (0 : ℝ) ≤ (a : ℝ) := a.cast_nonneg
    simp only [hf_def]
    gcongr
  constructor
  · have hlow := hf_anti.alternating_series_le_tendsto hfl 6
    rw [show 2 * 6 = 12 from rfl] at hlow
    have h12 : ∑ i ∈ Finset.range 12, (-1 : ℝ) ^ i * f i =
        (102476291858462752 / 111983464450883025 : ℝ) := by
      norm_num [hf_def, Finset.sum_range_succ]
    rw [h12] at hlow
    exact hlow
  · have hup := hf_anti.tendsto_le_alternating_series hfl 6
    rw [show 2 * 6 + 1 = 13 from rfl] at hup
    have h13 : ∑ i ∈ Finset.range 13, (-1 : ℝ) ^ i * f i =
        (102476291858462752 / 111983464450883025 : ℝ) + 1 / 625 := by
      norm_num [hf_def, Finset.sum_range_succ]
    rw [h13] at hup
    exact hup


end QOU.Interactions.WedderburnCatalanBridge
