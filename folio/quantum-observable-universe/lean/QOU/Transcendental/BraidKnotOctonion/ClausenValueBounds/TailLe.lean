import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.HasSumTelescope

/-!
# `ClausenValueBounds`, step 5 of 10: `tail_le`

Split from `QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot

open Real

/-- Crude but certified tail bound: the series tail past 24 terms is at most
    `1/24` in absolute value. -/
theorem tail_le : |∑' i : ℕ, cl2Term (i + 24)| ≤ 1 / 24 := by
  have hb : ∀ i : ℕ,
      ‖cl2Term (i + 24)‖ ≤ 1 / ((i : ℝ) + 24) - 1 / ((i : ℝ) + 25) := by
    intro i
    have h1 := norm_cl2Term_le (i + 24)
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
  have hnorm : Summable (fun i : ℕ => ‖cl2Term (i + 24)‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hb
      hasSum_telescope.summable
  calc |∑' i : ℕ, cl2Term (i + 24)|
      = ‖∑' i : ℕ, cl2Term (i + 24)‖ := (Real.norm_eq_abs _).symm
    _ ≤ ∑' i : ℕ, ‖cl2Term (i + 24)‖ := norm_tsum_le_tsum_norm hnorm
    _ ≤ ∑' i : ℕ, (1 / ((i : ℝ) + 24) - 1 / ((i : ℝ) + 25)) :=
        Summable.tsum_le_tsum hb hnorm hasSum_telescope.summable
    _ = 1 / 24 := hasSum_telescope.tsum_eq

end QOU.Knot
