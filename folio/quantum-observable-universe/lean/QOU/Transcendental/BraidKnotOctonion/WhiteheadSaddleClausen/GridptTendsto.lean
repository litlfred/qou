import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.GridPrimTendsto

/-!
# `WhiteheadSaddleClausen`, step 15 of 28: `gridpt_tendsto`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T2 gridpt_tendsto
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-- Grid-point limit helper: integer bounds `a·N − c ≤ b·Kseq ≤ a·N` (b>0) give
    `2·Kseq·(π/N) → 2(a/b)π`.  (The figure-eight (b) squeeze, parameterized.) -/
theorem gridpt_tendsto {a b c : ℕ} (hb : 0 < b) (Kseq : ℕ → ℕ)
    (hlo : ∀ N, a * N ≤ b * Kseq N + c) (hhi : ∀ N, b * Kseq N ≤ a * N) :
    Filter.Tendsto (fun N : ℕ => 2 * ((Kseq N : ℝ) * (π / N)))
      Filter.atTop (nhds (2 * ((a : ℝ) / (b : ℝ)) * π)) := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  -- prove the b-scaled version → 2aπ (no /b), then divide
  have hscaled : Filter.Tendsto (fun N : ℕ => (b : ℝ) * (2 * ((Kseq N : ℝ) * (π / N))))
      Filter.atTop (nhds (2 * (a : ℝ) * π)) := by
    have hlow : Filter.Tendsto (fun N : ℕ => 2 * (a : ℝ) * π - 2 * (c : ℝ) * (π / N))
        Filter.atTop (nhds (2 * (a : ℝ) * π)) := by
      have h0 : Filter.Tendsto (fun N : ℕ => 2 * (c : ℝ) * (π / N)) Filter.atTop (nhds 0) := by
        have h : Filter.Tendsto (fun N : ℕ => 2 * (c : ℝ) * π / N) Filter.atTop (nhds 0) :=
          tendsto_const_div_atTop_nhds_zero_nat _
        simpa [mul_div_assoc] using h
      have h1 := (tendsto_const_nhds (x := 2 * (a : ℝ) * π)).sub h0
      simpa using h1
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow tendsto_const_nhds ?_ ?_
    · filter_upwards [Filter.eventually_gt_atTop 0] with N hN0
      have hNpos : (0 : ℝ) < N := by exact_mod_cast hN0
      have hh : (0 : ℝ) < π / N := by positivity
      have hfield : (N : ℝ) * (π / N) = π := by field_simp
      have e : (a : ℝ) * N * (π / N) = a * π := by rw [mul_assoc, hfield]
      have hlo' : (a : ℝ) * N ≤ (b : ℝ) * Kseq N + c := by exact_mod_cast hlo N
      nlinarith [mul_le_mul_of_nonneg_right hlo' (le_of_lt hh), e]
    · filter_upwards [Filter.eventually_gt_atTop 0] with N hN0
      have hNpos : (0 : ℝ) < N := by exact_mod_cast hN0
      have hh : (0 : ℝ) < π / N := by positivity
      have hfield : (N : ℝ) * (π / N) = π := by field_simp
      have e : (a : ℝ) * N * (π / N) = a * π := by rw [mul_assoc, hfield]
      have hhi' : (b : ℝ) * Kseq N ≤ (a : ℝ) * N := by exact_mod_cast hhi N
      nlinarith [mul_le_mul_of_nonneg_right hhi' (le_of_lt hh), e]
  have hfin := hscaled.div_const (b : ℝ)
  have htgt : 2 * (a : ℝ) * π / (b : ℝ) = 2 * ((a : ℝ) / (b : ℝ)) * π := by ring
  rw [htgt] at hfin
  exact Filter.Tendsto.congr (fun N => by field_simp) hfin

end QOU.Knot.WhiteheadSaddle
