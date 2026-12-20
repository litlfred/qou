import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.FLeHalfVol
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle.NegTwoCl2AtFiveSixths

/-!
# `FigureEightVolumeSqueeze`, step 6 of 7: `tendsto_two_pi_log_kashaev`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_two_pi_log_kashaev
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-- **E5d — the squeeze (sorry-free).** The scaled Kashaev log,
    `(2π/N)·log ⟨4₁⟩_N`, tends to `2·Cl₂(π/3) = Vol(4₁)`. (bean qou-f248) -/
theorem tendsto_two_pi_log_kashaev :
    Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log (kashaev N))
      Filter.atTop (nhds (2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3))) := by
  have hpi := Real.pi_pos
  -- (a) (2π/N)·log N → 0
  have hlogN : Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log N)
      Filter.atTop (nhds 0) := by
    have h1 : Filter.Tendsto (fun x : ℝ => Real.log x / x)
        Filter.atTop (nhds 0) :=
      Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero
    have h2 := Filter.Tendsto.const_mul (2 * π)
      (h1.comp tendsto_natCast_atTop_atTop)
    rw [mul_zero] at h2
    refine h2.congr (fun N => ?_)
    simp only [Function.comp_apply]
    ring
  -- (b) the moving saddle grid point 2·⌊5N/6⌋·(π/N) → 5π/3
  have hsaddlept : Filter.Tendsto
      (fun N : ℕ => 2 * ((↑(5 * N / 6) : ℝ) * (π / N)))
      Filter.atTop (nhds (5 * π / 3)) := by
    have h0 := tendsto_const_div_atTop_nhds_zero_nat (5 * π / 3)
    have hlow := Filter.Tendsto.const_sub (5 * π / 3) h0
    rw [sub_zero] at hlow
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow tendsto_const_nhds
      ?_ ?_
    · -- 5π/3 − (5π/3)/N ≤ 2·k*·(π/N)
      filter_upwards [Filter.eventually_ge_atTop 1] with N hN1
      have hNpos : (0:ℝ) < N := by exact_mod_cast hN1
      have hN0 : (N:ℝ) ≠ 0 := ne_of_gt hNpos
      have hh : (0:ℝ) < π / N := by positivity
      have h6 : 5 * N ≤ 6 * (5 * N / 6) + 5 := by omega
      have h6' : (5:ℝ) * N ≤ 6 * (↑(5 * N / 6) : ℝ) + 5 := by exact_mod_cast h6
      have hmul := mul_le_mul_of_nonneg_right h6' (le_of_lt hh)
      have h5π : (5:ℝ) * ↑N * (π / ↑N) = 5 * π := by field_simp
      rw [h5π] at hmul
      have hdivN : (5:ℝ) * π / 3 / ↑N = 5 / 3 * (π / ↑N) := by ring
      rw [hdivN]
      linarith [hmul]
    · -- 2·k*·(π/N) ≤ 5π/3
      filter_upwards [Filter.eventually_ge_atTop 1] with N hN1
      have hNpos : (0:ℝ) < N := by exact_mod_cast hN1
      have hh : (0:ℝ) < π / N := by positivity
      have h6 : 6 * (5 * N / 6) ≤ 5 * N := by omega
      have h6' : (6:ℝ) * (↑(5 * N / 6) : ℝ) ≤ 5 * N := by exact_mod_cast h6
      have hfield : (N:ℝ) * (π / N) = π := by field_simp
      nlinarith [mul_le_mul_of_nonneg_right h6' (le_of_lt hh), hfield]
  -- (c) clausen at the moving grid point → clausen(5π/3) = −Cl₂(π/3)
  have hclsaddle : Filter.Tendsto
      (fun N : ℕ => clausen (2 * ((↑(5 * N / 6) : ℝ) * (π / N))))
      Filter.atTop (nhds (-ClausenFunctionMathlibFiller.Cl_2 (π / 3))) := by
    have hcomp := (continuous_clausen.tendsto (5 * π / 3)).comp hsaddlept
    have h53 : clausen (5 * π / 3) = -ClausenFunctionMathlibFiller.Cl_2 (π / 3) := by
      have heq : clausen (5 * π / 3) = ClausenFunctionMathlibFiller.Cl_2 (5 * π / 3) :=
        clausen_eq_series ⟨by linarith, by linarith⟩
      have h2 := Cl_2_two_pi_sub (π / 3)
      rw [show 2 * π - π / 3 = 5 * π / 3 by ring] at h2
      rw [heq, h2]
    rw [← h53]
    exact hcomp
  -- (d) the two envelopes and their common limit 2·Cl₂(π/3)
  have hglim : Filter.Tendsto
      (fun N : ℕ => 4 * (-clausen (2 * ((↑(5 * N / 6) : ℝ) * (π / N))) / 2)
        - 4 * masterErr N)
      Filter.atTop (nhds (2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3))) := by
    have h1 := Filter.Tendsto.const_mul (4:ℝ) ((hclsaddle.neg).div_const 2)
    have h2 := Filter.Tendsto.const_mul (4:ℝ) tendsto_masterErr
    have h3 := h1.sub h2
    have hval : (4:ℝ) * (-(-ClausenFunctionMathlibFiller.Cl_2 (π / 3)) / 2) - 4 * 0
        = 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3) := by ring
    rw [hval] at h3
    exact h3
  have hhlim : Filter.Tendsto
      (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log N
        + 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3) + 4 * masterErr N)
      Filter.atTop (nhds (2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3))) := by
    have h : Filter.Tendsto
        (fun N : ℕ => ((2 * π / (N : ℝ)) * Real.log N
          + 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)) + 4 * masterErr N)
        Filter.atTop
        (nhds (((0:ℝ) + 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)) + 4 * 0)) :=
      (hlogN.add tendsto_const_nhds).add
        (Filter.Tendsto.const_mul (4:ℝ) tendsto_masterErr)
    have hval : ((0:ℝ) + 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)) + 4 * 0
        = 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3) := by ring
    rw [hval] at h
    exact h
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hglim hhlim ?_ ?_
  · -- lower envelope: the single saddle grid term
    filter_upwards [Filter.eventually_ge_atTop 6] with N hN6
    set k := 5 * N / 6 with hkdef
    have hk1 : 1 ≤ k := by omega
    have hkN1 : k ≤ N - 1 := by omega
    have hkN : k < N := by omega
    have hN4 : 4 ≤ N := by omega
    have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have h2πN : (0:ℝ) ≤ 2 * π / N := by positivity
    have hdev := abs_deviation_le_masterErr (N := N) (k := k) hN4 hk1 hkN1
    rw [abs_le] at hdev
    have hlogP := log_kashaevProd (N := N) (k := k) hkN
    have hpos := kashaevProd_pos (N := N) (k := k) hkN
    have hle : kashaevProd N k ≤ kashaev N := by
      have hmem : k ∈ Finset.range N := Finset.mem_range.mpr hkN
      rw [kashaev_eq_sum]
      exact Finset.single_le_sum (f := kashaevProd N)
        (fun i _ => kashaevProd_nonneg N i) hmem
    have hloglog : Real.log (kashaevProd N k) ≤ Real.log (kashaev N) :=
      Real.log_le_log hpos hle
    have hmul := mul_le_mul_of_nonneg_left hloglog h2πN
    rw [hlogP] at hmul
    calc 4 * (-clausen (2 * ((k:ℝ) * (π / N))) / 2) - 4 * masterErr N
        ≤ 4 * ((π / N) * (∑ j ∈ Finset.Icc 1 k,
            Real.log (2 * Real.sin ((j : ℝ) * (π / N))))) := by
          linarith [hdev.1]
      _ = (2 * π / N) * (2 * (∑ j ∈ Finset.Icc 1 k,
            Real.log (2 * Real.sin ((j : ℝ) * (π / N))))) := by ring
      _ ≤ (2 * π / N) * Real.log (kashaev N) := hmul
  · -- upper envelope: E1 + the sup term
    filter_upwards [Filter.eventually_ge_atTop 6] with N hN6
    have hN1 : 1 ≤ N := by omega
    have hN4 : 4 ≤ N := by omega
    have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have h2πN : (0:ℝ) ≤ 2 * π / N := by positivity
    have hE1 := log_kashaev_le_log_add N hN1
    obtain ⟨k₀, hk₀mem, hEq⟩ := Finset.exists_mem_eq_sup'
      (Finset.nonempty_range_iff.mpr (show N ≠ 0 by omega)) (kashaevProd N)
    rw [hEq] at hE1
    have hk₀N : k₀ < N := Finset.mem_range.mp hk₀mem
    have hmulE1 := mul_le_mul_of_nonneg_left hE1 h2πN
    have hEnn := masterErr_nonneg N
    have hclpos := QOU.Knot.Cl_2_pi_div_three_pos
    rcases Nat.eq_zero_or_pos k₀ with hk₀0 | hk₀1
    · rw [hk₀0, kashaevProd_zero, Real.log_one] at hmulE1
      calc (2 * π / (N:ℝ)) * Real.log (kashaev N)
          ≤ (2 * π / N) * (Real.log N + 0) := hmulE1
        _ = (2 * π / N) * Real.log N := by ring
        _ ≤ (2 * π / N) * Real.log N + 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)
              + 4 * masterErr N := by linarith
    · have hk₀N1 : k₀ ≤ N - 1 := by omega
      have hdev := abs_deviation_le_masterErr (N := N) (k := k₀) hN4 hk₀1 hk₀N1
      rw [abs_le] at hdev
      have hlogP := log_kashaevProd (N := N) (k := k₀) hk₀N
      rw [hlogP] at hmulE1
      have hF := F_le_half_vol (N := N) (k := k₀) hk₀1 hk₀N1
      calc (2 * π / (N:ℝ)) * Real.log (kashaev N)
          ≤ (2 * π / N) * (Real.log N + 2 * (∑ j ∈ Finset.Icc 1 k₀,
              Real.log (2 * Real.sin ((j : ℝ) * (π / N))))) := hmulE1
        _ = (2 * π / N) * Real.log N + 4 * ((π / N) * (∑ j ∈ Finset.Icc 1 k₀,
              Real.log (2 * Real.sin ((j : ℝ) * (π / N))))) := by ring
        _ ≤ (2 * π / N) * Real.log N + 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)
              + 4 * masterErr N := by linarith [hdev.2, hF]


end QOU.Knot.FigureEightVolume
