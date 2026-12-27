/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Confinement.WedderburnMassFormula
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Leibniz enclosures for `QOU.Interactions.catalan_G` (`qou-zsw6`)

`QOU.Interactions.catalan_G` (`QOU/Confinement/WedderburnMassFormula.lean`) was a 50-digit decimal
carrier; it is now a definitional alias of the one series definition
`QOU.Transcendental.Volumes.catalanConstant = ∑' k, (-1)^k / (2k + 1)^2`, and so is
`catalanDirichletSeries` below. The 50-digit rational
`r₅₀ = 91596559417721901505460351493238411077414937428167 / 10 ^ 50` is kept only as a rational
approximation, and the theorems of this chain are proved from the series:

1. `wedderburn_catalan_G_near_rat50` — `|catalan_G − r₅₀| < 1 / 625`, from the Leibniz bracket
   `S₁₄ ≤ G ≤ S₁₅` (the name is kept from the decimal era, when `catalan_G = r₅₀` held by
   definition; the equality is no longer claimed: `r₅₀` is a truncation of `G`, not `G`). The 100-dps cross-check of `r₅₀` against `G`
   (`computations/probes/catalan_g_wedderburn_crosscheck_probe.py`, `|G − r₅₀| ≈ 2.13 × 10⁻⁵¹`)
   is numerical evidence only and does not enter the Lean.
2. `catalanDirichletSeries_leibniz_12_13` — `S₁₂ ≤ catalanDirichletSeries ≤ S₁₃`
   (`S₁₃ − S₁₂ = 1/625`).
3. `wedderburn_catalan_G_mem_leibniz_12_13` — `S₁₂ < catalan_G < S₁₃` (strict, via `S₁₄`, `S₁₅`).
4. `wedderburn_catalan_and_alpha_bind_error_bounds` — the three error bounds against the series,
   which now hold with difference `0`, because both sides are the same definition.

-- Ref: [oeis-A006752] OEIS Foundation, Decimal expansion of Catalan's constant, https://oeis.org/A006752
-- Ref: [lewin1981] L. Lewin, Polylogarithms and Associated Functions, North-Holland (1981), §1.7.8.

Archimedean step: T3 `wedderburn_catalan_G_near_rat50`. The remaining 3 statement(s) of this file are one per module in the `WedderburnCatalanBridge/` chain; import `QOU.Transcendental.Confinement.WedderburnCatalanBridge.WedderburnCatalanAndAlphaBindErrorBounds` for all of them.

-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.Interactions.WedderburnCatalanBridge

/-- Catalan's constant as the alternating Dirichlet-beta series
`G = β(2) = ∑_{k=0}^∞ (-1)^k / (2k + 1)^2`: a definitional alias of
`QOU.Transcendental.Volumes.catalanConstant`. -/
noncomputable def catalanDirichletSeries : ℝ :=
  QOU.Transcendental.Volumes.catalanConstant

set_option maxHeartbeats 800000 in
/-- The 50-digit rational `r₅₀` approximates `QOU.Interactions.catalan_G` (the series) to within
`1/625`: `G` lies in the Leibniz bracket `[S₁₄, S₁₅]` and so does `r₅₀`, whose distance to either
end is below `1/625`. -/
theorem wedderburn_catalan_G_near_rat50 :
    |QOU.Interactions.catalan_G -
      (91596559417721901505460351493238411077414937428167 : ℝ) / 10 ^ 50| < 1 / 625 := by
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
  have h14 : (91596559417721901505460351493238411077414937428167 : ℝ) / 10 ^ 50 - 1 / 625 <
      ∑ i ∈ Finset.range (2 * 7), (-1 : ℝ) ^ i * f i := by
    norm_num [hf_def, Finset.sum_range_succ]
  have h15 : ∑ i ∈ Finset.range (2 * 7 + 1), (-1 : ℝ) ^ i * f i <
      (91596559417721901505460351493238411077414937428167 : ℝ) / 10 ^ 50 + 1 / 625 := by
    norm_num [hf_def, Finset.sum_range_succ]
  -- `linarith` treats the two partial sums as opaque atoms that it does not unify, so chain
  -- them by transitivity first.
  have hlo := lt_of_lt_of_le h14 hlow
  have hhi := lt_of_le_of_lt hup h15
  rw [abs_lt]
  constructor
  · linarith
  · linarith

end QOU.Interactions.WedderburnCatalanBridge
