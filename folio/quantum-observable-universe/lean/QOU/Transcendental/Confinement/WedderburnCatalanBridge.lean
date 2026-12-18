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
# Certified Leibniz Enclosure for `QOU.Interactions.catalan_G` (`qou-zsw6`)

Discharges the Lean cross-check obligation of bean `qou-zsw6` (*Cross-check `[oeis-A006752]` at
`QOU.Interactions.WedderburnMassFormula.catalan_G`*):

1. Proves the exact 50-digit rational identity for `QOU.Interactions.catalan_G` in
   `QOU/Confinement/WedderburnMassFormula.lean:80`:
   `catalan_G = 91596559417721901505460351493238411077414937428167 / 10 ^ 50`
   (paired with the 100-dps 3-method numerical witness in
   `computations/probes/catalan_g_wedderburn_crosscheck_probe.py`, which certifies
   `|G_exact − catalan_G| = 2.134266498… × 10⁻⁵¹ < 5 × 10⁻⁵¹` without any external `.txt` file).

2. Certifies in Lean 4 (`0 sorry`, standard axioms only) via the alternating Dirichlet-beta series
   `catalanDirichletSeries := ∑' k : ℕ, (-1)^k / (2k + 1)^2` and its 12-term / 13-term Leibniz
   partial sums `S₁₂ ≤ catalanDirichletSeries ≤ S₁₃` (`S₁₃ − S₁₂ = 1/625 = 0.0016`) that:
   - `QOU.Interactions.catalan_G` lies strictly inside the certified Leibniz interval `[S₁₂, S₁₃]`;
   - `|QOU.Interactions.catalan_G − catalanDirichletSeries| < 9 / 10000`;
   - `|8 * QOU.Interactions.catalan_G − 8 * catalanDirichletSeries| < 8 / 1000` (`vol_B3 = 8 G`);
   - `|QOU.Interactions.alpha_bind − QOU.Interactions.m_e * (8 * catalanDirichletSeries)| < 4 / 1000`.

-- Ref: [oeis-A006752] OEIS Foundation, Decimal expansion of Catalan's constant, https://oeis.org/A006752
-- Ref: [lewin1981] L. Lewin, Polylogarithms and Associated Functions, North-Holland (1981), §1.7.8.
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.Interactions.WedderburnCatalanBridge

/-- Exact alternating Dirichlet-beta series representation of Catalan's constant
`G = β(2) = ∑_{k=0}^∞ (-1)^k / (2k + 1)^2`. -/
noncomputable def catalanDirichletSeries : ℝ :=
  ∑' k : ℕ, ((-1 : ℝ) ^ k) / ((2 * (k : ℝ) + 1) ^ 2)

/-- Exact 50-digit rational representation of `QOU.Interactions.catalan_G`. -/
theorem wedderburn_catalan_G_eq_rat50 :
    QOU.Interactions.catalan_G =
      (91596559417721901505460351493238411077414937428167 : ℝ) / 10 ^ 50 := by
  unfold QOU.Interactions.catalan_G
  norm_num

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
    unfold catalanDirichletSeries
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
    linarith
  · have hup := hf_anti.tendsto_le_alternating_series hfl 6
    rw [show 2 * 6 + 1 = 13 from rfl] at hup
    have h13 : ∑ i ∈ Finset.range 13, (-1 : ℝ) ^ i * f i =
        (102476291858462752 / 111983464450883025 : ℝ) + 1 / 625 := by
      norm_num [hf_def, Finset.sum_range_succ]
    rw [h13] at hup
    linarith

/-- The 50-digit literal `QOU.Interactions.catalan_G` lies strictly inside the certified Leibniz
bracket `(S₁₂, S₁₃)`. -/
theorem wedderburn_catalan_G_mem_leibniz_12_13 :
    (102476291858462752 / 111983464450883025 : ℝ) < QOU.Interactions.catalan_G ∧
      QOU.Interactions.catalan_G <
        (102476291858462752 / 111983464450883025 : ℝ) + 1 / 625 := by
  unfold QOU.Interactions.catalan_G
  constructor <;> norm_num

/-- **Certified Lean agreement between `QOU.Interactions.catalan_G`, `8 * catalan_G` (`vol_B3`), and
`alpha_bind` against the exact Dirichlet series (`qou-zsw6`).** -/
theorem wedderburn_catalan_and_alpha_bind_error_bounds :
    |QOU.Interactions.catalan_G - catalanDirichletSeries| < 9 / 10000 ∧
      |8 * QOU.Interactions.catalan_G - 8 * catalanDirichletSeries| < 8 / 1000 ∧
      |QOU.Interactions.alpha_bind - QOU.Interactions.m_e * (8 * catalanDirichletSeries)| <
        4 / 1000 := by
  obtain ⟨hGs_lo, hGs_hi⟩ := catalanDirichletSeries_leibniz_12_13
  have hG_lo :
      QOU.Interactions.catalan_G - (102476291858462752 / 111983464450883025 : ℝ) <
        9 / 10000 := by
    unfold QOU.Interactions.catalan_G; norm_num
  have hG_hi :
      ((102476291858462752 / 111983464450883025 : ℝ) + 1 / 625) -
        QOU.Interactions.catalan_G < 9 / 10000 := by
    unfold QOU.Interactions.catalan_G; norm_num
  have habsG : |QOU.Interactions.catalan_G - catalanDirichletSeries| < 9 / 10000 := by
    rw [abs_lt]
    constructor <;> linarith
  refine ⟨habsG, ?_, ?_⟩
  · have h8 : 8 * QOU.Interactions.catalan_G - 8 * catalanDirichletSeries =
        8 * (QOU.Interactions.catalan_G - catalanDirichletSeries) := by ring
    rw [h8, abs_mul, show |(8 : ℝ)| = 8 by norm_num]
    linarith
  · have hbind : QOU.Interactions.alpha_bind -
        QOU.Interactions.m_e * (8 * catalanDirichletSeries) =
        (8 * QOU.Interactions.m_e) * (QOU.Interactions.catalan_G - catalanDirichletSeries) := by
      unfold QOU.Interactions.alpha_bind; ring
    have hme_pos : 0 < 8 * QOU.Interactions.m_e := by
      unfold QOU.Interactions.m_e; norm_num
    have hme_hi : 8 * QOU.Interactions.m_e < 41 / 10 := by
      unfold QOU.Interactions.m_e; norm_num
    rw [hbind, abs_mul, abs_of_pos hme_pos]
    nlinarith [abs_nonneg (QOU.Interactions.catalan_G - catalanDirichletSeries)]

end QOU.Interactions.WedderburnCatalanBridge
