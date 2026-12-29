import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds.CatalanEqTsum
import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds.SummableCatTerm
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.AbsVOL41SubDecimalLt

/-!
# `CatalanValueBounds`, step 4 of 10: `cat_tail_le`

Split from `QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 cat_tail_le
-/

namespace QOU.Knot
open Real

/-- Crude certified tail bound past 24 terms, via the `ClausenValueBounds`
    telescoping series. -/
theorem cat_tail_le : |∑' i : ℕ, catTerm (i + 24)| ≤ 1 / 24 := by
  have hb : ∀ i : ℕ,
      ‖catTerm (i + 24)‖ ≤ 1 / ((i : ℝ) + 24) - 1 / ((i : ℝ) + 25) := by
    intro i
    have h1 := norm_catTerm_le (i + 24)
    have hcast : ((i + 24 : ℕ) : ℝ) + 1 = (i : ℝ) + 25 := by push_cast; ring
    rw [hcast] at h1
    have h24 : (0 : ℝ) < (i : ℝ) + 24 := by positivity
    have h25 : (0 : ℝ) < (i : ℝ) + 25 := by positivity
    have key : 1 / ((i : ℝ) + 24) - 1 / ((i : ℝ) + 25)
        = 1 / (((i : ℝ) + 24) * ((i : ℝ) + 25)) := by
      field_simp
      ring
    refine le_trans h1 ?_
    rw [key]
    gcongr
    nlinarith
  have hnorm : Summable (fun i : ℕ => ‖catTerm (i + 24)‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hb
      hasSum_telescope.summable
  calc |∑' i : ℕ, catTerm (i + 24)|
      = ‖∑' i : ℕ, catTerm (i + 24)‖ := (Real.norm_eq_abs _).symm
    _ ≤ ∑' i : ℕ, ‖catTerm (i + 24)‖ := norm_tsum_le_tsum_norm hnorm
    _ ≤ ∑' i : ℕ, (1 / ((i : ℝ) + 24) - 1 / ((i : ℝ) + 25)) :=
        Summable.tsum_le_tsum hb hnorm hasSum_telescope.summable
    _ = 1 / 24 := hasSum_telescope.tsum_eq
end QOU.Knot
