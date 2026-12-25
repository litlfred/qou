import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.TendstoWhiteheadSlack
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.WhiteheadFunctionalQuarter

/-!
# `WhiteheadChainVolume`, step 4 of 6: `whiteheadTerm_ceiling`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 whiteheadTerm_ceiling
-/


namespace QOU.Knot.FigureEightVolume

open Real


set_option maxHeartbeats 1000000 in
/-- **Whitehead brick W5a — the per-term ceiling (sorry-free).**  For every
    `k ≤ M` at `N = 2M+1`, the scaled log-term is at most the continuum
    saddle value plus the vanishing slack and deviation:

        (2π/N)·log S_{M,k} ≤ 4·Cl₂(π/2) + whiteheadSlack N + 10·masterErr N.

    For `1 ≤ k`: the W4b deviation lands on `2Ψ(k) = WF(kπ/N) −
    4·(log-sine half-cell) + clausen(2Mπ/N)`, bounded by the W5a-max plus the
    slack.  For `k = 0`: `log S_{M,0} = s_M` directly, one deviation
    instance plus the endpoint `clausen` value. -/
theorem whiteheadTerm_ceiling {N M k : ℕ} (hNM : N = 2 * M + 1)
    (hM2 : 2 ≤ M) (hk : k ≤ M) :
    (2 * π / N) * Real.log (whiteheadTerm N M k)
      ≤ 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + whiteheadSlack N
        + 10 * masterErr N := by
  have hpi := Real.pi_pos
  have hN4 : 4 ≤ N := by omega
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hN0 : (N:ℝ) ≠ 0 := ne_of_gt hNpos
  have hh : (0:ℝ) < π / N := by positivity
  have hfield : (N:ℝ) * (π / N) = π := by field_simp
  have hNr : (N:ℝ) = 2 * (M:ℝ) + 1 := by exact_mod_cast hNM
  have hhg : π / (2 * (N:ℝ)) = π / N / 2 := by
    rw [div_div, mul_comm]
  have hpos := Cl_2_pi_div_two_pos
  have hme := masterErr_nonneg N
  have hlog2 : (0:ℝ) ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  -- the deterministic mid-angle: 2Mπ/N = π − π/N
  have h2M : 2 * ((M:ℝ) * (π / N)) = π - π / N := by
    have : 2 * (M:ℝ) = (N:ℝ) - 1 := by linarith [hNr]
    calc 2 * ((M:ℝ) * (π / N)) = (2 * (M:ℝ)) * (π / N) := by ring
      _ = ((N:ℝ) - 1) * (π / N) := by rw [this]
      _ = π - π / N := by rw [sub_mul, hfield, one_mul]
  rcases Nat.eq_zero_or_pos k with hk0 | hk1
  · -- k = 0: log S_{M,0} = s_M; one deviation instance + endpoint clausen
    subst hk0
    have hdev := abs_deviation_le_masterErr (N := N) (k := M) hN4
      (by omega) (by omega)
    rw [abs_le] at hdev
    have hlogT := log_whiteheadTerm (N := N) (M := M) (k := 0) (by omega)
    have hS0 : ∑ j ∈ Finset.Icc (1:ℕ) 0,
        Real.log (2 * Real.sin ((j : ℝ) * (π / N))) = 0 := by
      rw [Finset.Icc_eq_empty (by omega : ¬(1:ℕ) ≤ 0)]
      exact Finset.sum_empty
    rw [hS0] at hlogT
    have hlogT' : Real.log (whiteheadTerm N M 0)
        = ∑ j ∈ Finset.Icc 1 M,
            Real.log (2 * Real.sin ((j : ℝ) * (π / N))) := by
      rw [hlogT]
      simp only [Nat.zero_add]
      ring
    have habs := le_abs_self (clausen (π - π / N))
    have hslack : |clausen (π - π / N)| ≤ whiteheadSlack N := by
      unfold whiteheadSlack
      have h1 : (0:ℝ) ≤ π / (2 * N) := by positivity
      nlinarith [abs_nonneg (Real.log (2 * Real.sin (π / (2 * N)))),
        mul_nonneg h1 (add_nonneg (abs_nonneg
          (Real.log (2 * Real.sin (π / (2 * N))))) hlog2)]
    have hkey : (π / N) * Real.log (whiteheadTerm N M 0)
        ≤ -clausen (2 * ((M:ℝ) * (π / N))) / 2 + masterErr N := by
      rw [hlogT']
      linarith [hdev.2]
    have h2key := mul_le_mul_of_nonneg_left hkey (by norm_num : (0:ℝ) ≤ 2)
    calc (2 * π / N) * Real.log (whiteheadTerm N M 0)
        = 2 * ((π / N) * Real.log (whiteheadTerm N M 0)) := by ring
      _ ≤ 2 * (-clausen (2 * ((M:ℝ) * (π / N))) / 2 + masterErr N) := h2key
      _ = -clausen (π - π / N) + 2 * masterErr N := by rw [h2M]; ring
      _ ≤ |clausen (π - π / N)| + 2 * masterErr N := by
          have := neg_abs_le (clausen (π - π / N))
          linarith [this]
      _ ≤ 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + whiteheadSlack N
          + 10 * masterErr N := by linarith [hslack, hpos, hme]
  · -- 1 ≤ k: deviation + functional max + half-grid cell
    have hdev := abs_log_whiteheadTerm_deviation (N := N) (M := M) (k := k)
      hN4 (by omega) hk1 (by omega)
    rw [abs_le] at hdev
    -- the shifted upper angle: 2(k+M)π/N = θ + π − π/N with θ = 2kπ/N
    have hup : 2 * (((k:ℝ) + (M:ℝ)) * (π / N))
        = 2 * ((k:ℝ) * (π / N)) + π - π / N := by
      have h1 : 2 * (((k:ℝ) + (M:ℝ)) * (π / N))
          = 2 * ((k:ℝ) * (π / N)) + 2 * ((M:ℝ) * (π / N)) := by ring
      rw [h1, h2M]
      ring
    -- the functional at the grid point y = kπ/N ∈ [0, π/2]
    have hyle : (k:ℝ) * (π / N) ≤ π / 2 - π / (2 * N) := by
      have hkM' : (k:ℝ) ≤ (M:ℝ) := by exact_mod_cast hk
      have := mul_le_mul_of_nonneg_right hkM' hh.le
      nlinarith [h2M, this]
    have hymem : (k:ℝ) * (π / N) ∈ Set.Icc (0:ℝ) (π / 2) := by
      constructor
      · positivity
      · nlinarith [hyle]
    have hG := whiteheadFunctional_le hymem
    have hGexp : whiteheadFunctional ((k:ℝ) * (π / N))
        = 2 * clausen (2 * ((k:ℝ) * (π / N)))
          - 2 * clausen (2 * ((k:ℝ) * (π / N)) + π) := rfl
    rw [hGexp] at hG
    -- the half-grid cell between the shifted and unshifted upper angles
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
    -- assemble: (2π/N)·log S ≤ 2Ψ + 10E ≤ WF + cell + endpoint + 10E
    have hmain : (2 * π / N) * Real.log (whiteheadTerm N M k)
        ≤ 2 * (2 * ((-clausen (2 * (((k:ℝ) + (M:ℝ)) * (π / N))) / 2)
                - (-clausen (2 * ((k:ℝ) * (π / N))) / 2))
             - (-clausen (2 * ((M:ℝ) * (π / N))) / 2))
          + 10 * masterErr N := by
      have h1 := hdev.2
      have h2 := mul_le_mul_of_nonneg_left h1 (by norm_num : (0:ℝ) ≤ 2)
      calc (2 * π / N) * Real.log (whiteheadTerm N M k)
          = 2 * ((π / N) * Real.log (whiteheadTerm N M k)) := by ring
        _ ≤ 2 * ((2 * ((-clausen (2 * (((k:ℝ) + (M:ℝ)) * (π / N))) / 2)
                - (-clausen (2 * ((k:ℝ) * (π / N))) / 2))
             - (-clausen (2 * ((M:ℝ) * (π / N))) / 2)) + 5 * masterErr N) := by
              linarith [h2]
        _ = 2 * (2 * ((-clausen (2 * (((k:ℝ) + (M:ℝ)) * (π / N))) / 2)
                - (-clausen (2 * ((k:ℝ) * (π / N))) / 2))
             - (-clausen (2 * ((M:ℝ) * (π / N))) / 2))
          + 10 * masterErr N := by ring
    -- expand 2Ψ = 2clausen(θ) − 2clausen(θ+π−π/N) + clausen(π−π/N)
    have hpsi : 2 * (2 * ((-clausen (2 * (((k:ℝ) + (M:ℝ)) * (π / N))) / 2)
            - (-clausen (2 * ((k:ℝ) * (π / N))) / 2))
         - (-clausen (2 * ((M:ℝ) * (π / N))) / 2))
        = 2 * clausen θ - 2 * clausen (θ + π - π / N)
          + clausen (π - π / N) := by
      rw [hup, h2M]
      ring
    -- clausen(θ+π−π/N) = clausen(θ+π) + 2·∫cell  (F-bridge, so the cell
    -- controls the shift)
    have hslack1 : 2 * clausen θ - 2 * clausen (θ + π - π / N)
          + clausen (π - π / N)
        ≤ 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + whiteheadSlack N := by
      unfold whiteheadSlack
      have ha1 := le_abs_self (clausen (π - π / N))
      -- from the cell bound: |clausen(θ+π−π/N) − clausen(θ+π)| ≤ 2·cell
      have hc1 := hcell.1
      have hc2 := hcell.2
      nlinarith [hG, hc1, hc2, ha1]
    linarith [hmain, hpsi ▸ hslack1]


end QOU.Knot.FigureEightVolume
