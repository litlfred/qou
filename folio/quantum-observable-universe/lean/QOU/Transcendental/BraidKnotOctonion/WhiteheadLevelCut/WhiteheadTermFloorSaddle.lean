import QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut.WhiteheadFunctionalGeNearSaddle
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.TendstoLogWhiteheadKashaevVol

/-!
# `WhiteheadLevelCut`, step 3 of 5: `whiteheadTerm_floor_saddle`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLevelCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `WhiteheadLevelCut.lean`, which holds step 1.

Archimedean step: T2 whiteheadTerm_floor_saddle
-/

namespace QOU.Knot.FigureEightVolume
open Real

set_option maxHeartbeats 1000000 in
/-- **Whitehead per-term floor at the saddle.**  At `k* = ⌊N/4⌋`, `N = 2M + 1`,
    `M ≥ 4`:  `(2π/N)·log S_{M,k*} ≥ 4G − W(N) − 10·E(N) − (3π/N)·log 2`. -/
theorem whiteheadTerm_floor_saddle {M : ℕ} (hM4 : 4 ≤ M) :
    4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) - whiteheadSlack (2 * M + 1)
        - 10 * masterErr (2 * M + 1) - 3 * π / ((2 * M + 1 : ℕ) : ℝ) * Real.log 2
      ≤ (2 * π / ((2 * M + 1 : ℕ) : ℝ))
          * Real.log (whiteheadTerm (2 * M + 1) M ((2 * M + 1) / 4)) := by
  set N := 2 * M + 1 with hNdef
  set k := N / 4 with hkdef
  have hpi := Real.pi_pos
  have hk1 : 1 ≤ k := by omega
  have hk : k ≤ M := by omega
  have hN4 : 4 ≤ N := by omega
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hN0 : (N:ℝ) ≠ 0 := ne_of_gt hNpos
  have hh : (0:ℝ) < π / N := by positivity
  have hfield : (N:ℝ) * (π / N) = π := by field_simp
  have hNr : (N:ℝ) = 2 * (M:ℝ) + 1 := by exact_mod_cast hNdef
  have hlog2 : (0:ℝ) ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have h2M : 2 * ((M:ℝ) * (π / N)) = π - π / N := by
    have : 2 * (M:ℝ) = (N:ℝ) - 1 := by linarith [hNr]
    calc 2 * ((M:ℝ) * (π / N)) = (2 * (M:ℝ)) * (π / N) := by ring
      _ = ((N:ℝ) - 1) * (π / N) := by rw [this]
      _ = π - π / N := by rw [sub_mul, hfield, one_mul]
  have hdev := abs_log_whiteheadTerm_deviation (N := N) (M := M) (k := k)
    hN4 (by omega) hk1 (by omega)
  rw [abs_le] at hdev
  -- the grid point y = kπ/N sits in [π/4 − 3π/(4N), π/4] ⊂ [π/6, π/4]
  have hy_hi : (k:ℝ) * (π / N) ≤ π / 4 := by
    have h6 : 4 * k ≤ N := by omega
    have h6' : (4:ℝ) * (k:ℝ) ≤ (N:ℝ) := by exact_mod_cast h6
    nlinarith [mul_le_mul_of_nonneg_right h6' hh.le, hfield]
  have hy_lo : π / 4 - 3 * π / (4 * N) ≤ (k:ℝ) * (π / N) := by
    have h6 : N ≤ 4 * k + 3 := by omega
    have h6' : (N:ℝ) ≤ 4 * (k:ℝ) + 3 := by exact_mod_cast h6
    have hmul := mul_le_mul_of_nonneg_right h6' hh.le
    rw [hfield] at hmul
    have hdiv : 3 * π / (4 * (N:ℝ)) = 3 / 4 * (π / N) := by field_simp
    rw [hdiv]
    nlinarith [hmul]
  have hN9 : (9:ℝ) ≤ N := by exact_mod_cast (by omega : 9 ≤ N)
  have hstep : 3 * π / (4 * N) ≤ π / 12 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    nlinarith
  have hG := whiteheadFunctional_ge_near_saddle (y := (k:ℝ) * (π / N))
    (by linarith) hy_hi
  have hoff : 4 * Real.log 2 * (π / 4 - (k:ℝ) * (π / N))
      ≤ 3 * π / N * Real.log 2 := by
    have h1 : π / 4 - (k:ℝ) * (π / N) ≤ 3 * π / (4 * N) := by linarith
    have h2 : 4 * Real.log 2 * (3 * π / (4 * N)) = 3 * π / N * Real.log 2 := by
      field_simp <;> ring
    nlinarith [mul_le_mul_of_nonneg_left h1 (by positivity : (0:ℝ) ≤ 4 * Real.log 2)]
  have hGexp : whiteheadFunctional ((k:ℝ) * (π / N))
      = 2 * clausen (2 * ((k:ℝ) * (π / N)))
        - 2 * clausen (2 * ((k:ℝ) * (π / N)) + π) := rfl
  rw [hGexp] at hG
  -- the shifted upper angle: 2(k+M)π/N = θ + π − π/N with θ = 2kπ/N
  have hup : 2 * (((k:ℝ) + (M:ℝ)) * (π / N))
      = 2 * ((k:ℝ) * (π / N)) + π - π / N := by
    have h1 : 2 * (((k:ℝ) + (M:ℝ)) * (π / N))
        = 2 * ((k:ℝ) * (π / N)) + 2 * ((M:ℝ) * (π / N)) := by ring
    rw [h1, h2M]
    ring
  have hhg : π / (2 * (N:ℝ)) = π / N / 2 := by
    rw [div_div, mul_comm]
  have hyle : (k:ℝ) * (π / N) ≤ π / 2 - π / (2 * N) := by
    have hkM' : (k:ℝ) ≤ (M:ℝ) := by exact_mod_cast hk
    have := mul_le_mul_of_nonneg_right hkM' hh.le
    nlinarith [h2M, this]
  set θ := 2 * ((k:ℝ) * (π / N)) with hθdef
  have hθ1 : 2 * (π / N) ≤ θ := by
    have hk' : (1:ℝ) ≤ (k:ℝ) := by exact_mod_cast hk1
    have := mul_le_mul_of_nonneg_right hk' hh.le
    nlinarith [this]
  have hθ2 : θ ≤ π - π / N := by
    nlinarith [hyle]
  have hcell := abs_integral_log_sin_cell_le
    (h := π / (2 * N)) (a := (θ + π) / 2 - π / (2 * N)) (b := (θ + π) / 2)
    (by positivity) (by nlinarith)
    (by nlinarith) (by nlinarith) (by nlinarith)
  rw [integral_log_sin_window] at hcell
  have hwin1 : 2 * ((θ + π) / 2) = θ + π := by ring
  have hwin2 : 2 * ((θ + π) / 2 - π / (2 * N)) = θ + π - π / N := by
    field_simp
  rw [hwin1, hwin2] at hcell
  have hcellw : (θ + π) / 2 - ((θ + π) / 2 - π / (2 * N)) = π / (2 * N) := by
    ring
  rw [hcellw, abs_le] at hcell
  have hpsi : 2 * (2 * ((-clausen (2 * (((k:ℝ) + (M:ℝ)) * (π / N))) / 2)
          - (-clausen (2 * ((k:ℝ) * (π / N))) / 2))
       - (-clausen (2 * ((M:ℝ) * (π / N))) / 2))
      = 2 * clausen θ - 2 * clausen (θ + π - π / N)
        + clausen (π - π / N) := by
    rw [hup, h2M]
    ring
  have hfloor : 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) - whiteheadSlack N
        - 3 * π / N * Real.log 2
      ≤ 2 * clausen θ - 2 * clausen (θ + π - π / N) + clausen (π - π / N) := by
    unfold whiteheadSlack
    have ha1 := neg_abs_le (clausen (π - π / N))
    have hc1 := hcell.1
    have hc2 := hcell.2
    have hcell0 : (0:ℝ) ≤ (π / (2 * N)) *
        (|Real.log (2 * Real.sin (π / (2 * N)))| + Real.log 2) := by
      have : (0:ℝ) ≤ π / (2 * N) := by positivity
      exact mul_nonneg this (add_nonneg (abs_nonneg _) hlog2)
    nlinarith [hG, hc1, hc2, ha1, hoff]
  have hmain : 2 * (2 * ((-clausen (2 * (((k:ℝ) + (M:ℝ)) * (π / N))) / 2)
              - (-clausen (2 * ((k:ℝ) * (π / N))) / 2))
           - (-clausen (2 * ((M:ℝ) * (π / N))) / 2))
        - 10 * masterErr N
      ≤ (2 * π / N) * Real.log (whiteheadTerm N M k) := by
    have h1 := hdev.1
    have h2 := mul_le_mul_of_nonneg_left h1 (by norm_num : (0:ℝ) ≤ 2)
    have h3 : (2 * π / N) * Real.log (whiteheadTerm N M k)
        = 2 * ((π / N) * Real.log (whiteheadTerm N M k)) := by ring
    rw [h3]
    linarith [h2]
  rw [hpsi] at hmain
  linarith [hmain, hfloor]

end QOU.Knot.FigureEightVolume
