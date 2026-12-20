import QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut.BorromeanSaddleGridMem
import QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.TendstoLogBorromeanKashaevVol

/-!
# `BorromeanLevelCut`, step 4 of 7: `psi_ge_saddle`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanLevelCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BorromeanLevelCut.lean`, which holds step 1.

Archimedean step: T2 psi_ge_saddle
-/

namespace QOU.Knot.FigureEightVolume
open Real

set_option maxHeartbeats 1000000 in
/-- **Borromean per-term floor at the saddle.**  At `l* = ⌊3N/4⌋`, `N ≥ 6`, the
    B3c deviation target is at least the saddle value minus the slack and the
    grid offset:  `Ψ(l*) ≥ 4·Cl₂(π/2) − S(N) − (6π/N)·log 2`. -/
theorem psi_ge_saddle {N : ℕ} (hN : 6 ≤ N) :
    4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) - borromeanSlack N - 6 * π / N * Real.log 2
      ≤ 8 * (-clausen (2 * (((3 * N / 4 : ℕ) : ℝ) * (π / N))) / 2)
        - 2 * (-clausen (2 * (((N - 1 : ℕ) : ℝ) * (π / N))) / 2)
        - 2 * (-clausen (2 * (((2 * (3 * N / 4) + 1 - N : ℕ) : ℝ) * (π / N))) / 2) := by
  set l := 3 * N / 4 with hldef
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hN0 : (N:ℝ) ≠ 0 := ne_of_gt hNpos
  have hh : (0:ℝ) < π / N := by positivity
  have hfield : (N:ℝ) * (π / N) = π := by field_simp
  have hsurv : N ≤ 2 * l + 1 := by omega
  have hcN1 : ((N - 1 : ℕ) : ℝ) = (N:ℝ) - 1 := by
    rw [Nat.cast_sub (by omega), Nat.cast_one]
  have hb : 2 * (((N - 1 : ℕ) : ℝ) * (π / N)) = 2 * π - 2 * (π / N) := by
    rw [hcN1]
    field_simp
  have hlog2 : (0:ℝ) ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have hcell0 : (0:ℝ) ≤ (π / N) * (|Real.log (2 * Real.sin (π / N))|
      + Real.log 2) :=
    mul_nonneg hh.le (add_nonneg (abs_nonneg _) hlog2)
  have hsurv1 : N + 1 ≤ 2 * l := by omega
  have hl2 : l ≤ N - 1 := by omega
  have h2lc : (N:ℝ) + 1 ≤ 2 * (l:ℝ) := by exact_mod_cast hsurv1
  have hlc : (l:ℝ) ≤ (N:ℝ) - 1 := by
    have h : ((l:ℕ):ℝ) ≤ ((N - 1 : ℕ):ℝ) := by exact_mod_cast hl2
    rwa [hcN1] at h
  have hcm : ((2 * l + 1 - N : ℕ) : ℝ) = 2 * (l:ℝ) + 1 - N := by
    rw [Nat.cast_sub hsurv]
    push_cast
    ring
  -- the functional at the grid point, near its saddle
  obtain ⟨hglo, hghi⟩ := borromean_saddle_grid_mem (N := N) (by omega)
  have hN6r : (6:ℝ) ≤ N := by exact_mod_cast hN
  have hstep : 3 * π / (4 * N) ≤ π / 6 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    nlinarith
  have hG := borromeanFunctional_ge_near_saddle (a := (l:ℝ) * (π / N))
    (by linarith) hghi
  have hoff : 8 * Real.log 2 * (3 * π / 4 - (l:ℝ) * (π / N))
      ≤ 6 * π / N * Real.log 2 := by
    have h1 : 3 * π / 4 - (l:ℝ) * (π / N) ≤ 3 * π / (4 * N) := by linarith
    have h2 : 8 * Real.log 2 * (3 * π / (4 * N)) = 6 * π / N * Real.log 2 := by
      field_simp; ring
    nlinarith [mul_le_mul_of_nonneg_left h1 (by positivity : (0:ℝ) ≤ 8 * Real.log 2)]
  have hGexp : borromeanFunctional ((l:ℝ) * (π / N))
      = -4 * clausen (2 * ((l:ℝ) * (π / N)))
        + clausen (4 * ((l:ℝ) * (π / N)) - 2 * π) := rfl
  rw [hGexp] at hG
  -- the cell between the shifted and unshifted mirrored windows
  have h2m : 2 * (((2 * l + 1 - N : ℕ) : ℝ) * (π / N))
      = 2 * ((2 * ((l:ℝ) * (π / N)) - π) + π / N) := by
    rw [hcm]
    field_simp
    ring
  have hy1 : π / N ≤ 2 * ((l:ℝ) * (π / N)) - π := by
    nlinarith [mul_le_mul_of_nonneg_right h2lc hh.le, hfield]
  have hy2 : (2 * ((l:ℝ) * (π / N)) - π) + π / N ≤ π - π / N := by
    nlinarith [mul_le_mul_of_nonneg_right hlc hh.le, hfield]
  have hhπ2 : π / N ≤ π / 2 := by
    have h2N : (2:ℝ) ≤ N := by exact_mod_cast (by omega : 2 ≤ N)
    gcongr
  have hint := abs_integral_log_sin_cell_le hh hhπ2
    (a := 2 * ((l:ℝ) * (π / N)) - π)
    (b := (2 * ((l:ℝ) * (π / N)) - π) + π / N)
    (by linarith [hh]) hy1 hy2
  rw [integral_log_sin_window] at hint
  rw [abs_le] at hint
  rw [hb, h2m]
  unfold borromeanSlack
  have ha1 := neg_abs_le (clausen (2 * π - 2 * (π / N)))
  have h4l : 4 * ((l:ℝ) * (π / N)) - 2 * π
      = 2 * (2 * ((l:ℝ) * (π / N)) - π) := by ring
  rw [h4l] at hG
  have hcellw : (2 * ((l:ℝ) * (π / N)) - π) + π / N - (2 * ((l:ℝ) * (π / N)) - π)
      = π / N := by ring
  rw [hcellw] at hint
  linarith [hG, hint.1, hint.2, ha1, abs_nonneg (clausen (2 * (π / N))),
    abs_nonneg (clausen (π - π / N)), hcell0, hoff]

end QOU.Knot.FigureEightVolume
