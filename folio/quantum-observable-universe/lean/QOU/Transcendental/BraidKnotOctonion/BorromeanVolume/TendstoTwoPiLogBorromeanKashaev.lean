import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.PsiLe

/-!
# `BorromeanVolume`, step 17 of 18: `tendsto_two_pi_log_borromeanKashaev`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 tendsto_two_pi_log_borromeanKashaev
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **Borromean brick B5 — the squeeze (sorry-free).** The scaled Borromean
    Kashaev log tends to the Borromean hyperbolic volume:
    `(2π/N)·log ⟨𝓑₃⟩_N → 8·Cl₂(π/2) = 8G = Vol(𝓑₃)`. Upper envelope: the
    sum has at most `N` terms, each at most the B5a ceiling; lower envelope:
    the single grid term at `l* = ⌊3N/4⌋` (the `x = 3/4` saddle), whose B3c
    deviation target converges to the saddle value by continuity of
    `clausen`. (bean qou-jor3) -/
theorem tendsto_two_pi_log_borromeanKashaev :
    Filter.Tendsto
      (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N))
      Filter.atTop (nhds (8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
  have hpi := Real.pi_pos
  -- (2π/N)·log N → 0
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
  -- the moving saddle grid angle 2·⌊3N/4⌋·(π/N) → 3π/2
  have hA : Filter.Tendsto
      (fun N : ℕ => 2 * ((↑(3 * N / 4) : ℝ) * (π / N)))
      Filter.atTop (nhds (3 * π / 2)) := by
    have h0 := tendsto_const_div_atTop_nhds_zero_nat (3 * π / 2)
    have hlow := Filter.Tendsto.const_sub (3 * π / 2) h0
    rw [sub_zero] at hlow
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow tendsto_const_nhds
      ?_ ?_
    · filter_upwards [Filter.eventually_ge_atTop 1] with N hN1
      have hNpos : (0:ℝ) < N := by exact_mod_cast hN1
      have hh : (0:ℝ) < π / N := by positivity
      have h6 : 3 * N ≤ 4 * (3 * N / 4) + 3 := by omega
      have h6' : (3:ℝ) * N ≤ 4 * (↑(3 * N / 4) : ℝ) + 3 := by exact_mod_cast h6
      have hmul := mul_le_mul_of_nonneg_right h6' (le_of_lt hh)
      have hN0 : (N:ℝ) ≠ 0 := ne_of_gt hNpos
      have h3π : (3:ℝ) * ↑N * (π / ↑N) = 3 * π := by field_simp
      rw [h3π] at hmul
      have hdivN : (3:ℝ) * π / 2 / ↑N = 3 / 2 * (π / ↑N) := by ring
      rw [hdivN]
      linarith [hmul]
    · filter_upwards [Filter.eventually_ge_atTop 1] with N hN1
      have hNpos : (0:ℝ) < N := by exact_mod_cast hN1
      have hh : (0:ℝ) < π / N := by positivity
      have h6 : 4 * (3 * N / 4) ≤ 3 * N := by omega
      have h6' : (4:ℝ) * (↑(3 * N / 4) : ℝ) ≤ 3 * N := by exact_mod_cast h6
      have hN0 : (N:ℝ) ≠ 0 := ne_of_gt hNpos
      have h3π : (3:ℝ) * ↑N * (π / ↑N) = 3 * π := by field_simp
      nlinarith [mul_le_mul_of_nonneg_right h6' (le_of_lt hh), h3π]
  -- the endpoint grid angle 2·(N−1)·(π/N) → 2π
  have hB : Filter.Tendsto
      (fun N : ℕ => 2 * ((↑(N - 1) : ℝ) * (π / N)))
      Filter.atTop (nhds (2 * π)) := by
    have h0 := tendsto_const_div_atTop_nhds_zero_nat (2 * π)
    have h1 := Filter.Tendsto.const_sub (2 * π) h0
    rw [sub_zero] at h1
    refine h1.congr' ?_
    filter_upwards [Filter.eventually_ge_atTop 1] with N hN1
    have hNpos : (0:ℝ) < N := by exact_mod_cast hN1
    have hN0 : (N:ℝ) ≠ 0 := ne_of_gt hNpos
    rw [Nat.cast_sub (by omega), Nat.cast_one]
    field_simp
  -- the mirrored grid angle 2·(2⌊3N/4⌋+1−N)·(π/N) → π
  have hC : Filter.Tendsto
      (fun N : ℕ => 2 * ((↑(2 * (3 * N / 4) + 1 - N) : ℝ) * (π / N)))
      Filter.atTop (nhds π) := by
    have h0 := tendsto_const_div_atTop_nhds_zero_nat π
    have hlow := Filter.Tendsto.const_sub π h0
    rw [sub_zero] at hlow
    have h0' := tendsto_const_div_atTop_nhds_zero_nat (4 * π)
    have hupp : Filter.Tendsto (fun N : ℕ => π + 4 * π / N)
        Filter.atTop (nhds π) := by
      have := Filter.Tendsto.const_add π h0'
      simpa using this
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow hupp ?_ ?_
    · filter_upwards [Filter.eventually_ge_atTop 4] with N hN4
      have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
      have hh : (0:ℝ) < π / N := by positivity
      have hN0 : (N:ℝ) ≠ 0 := ne_of_gt hNpos
      have hm : N ≤ 2 * (2 * (3 * N / 4) + 1 - N) + 1 := by omega
      have hm' : (N:ℝ) ≤ 2 * (↑(2 * (3 * N / 4) + 1 - N) : ℝ) + 1 := by
        exact_mod_cast hm
      have hfield : (N:ℝ) * (π / N) = π := by field_simp
      have hdivN : π / ↑N = 1 * (π / ↑N) := by ring
      nlinarith [mul_le_mul_of_nonneg_right hm' (le_of_lt hh), hfield, hh]
    · filter_upwards [Filter.eventually_ge_atTop 4] with N hN4
      have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
      have hh : (0:ℝ) < π / N := by positivity
      have hN0 : (N:ℝ) ≠ 0 := ne_of_gt hNpos
      have hm : 2 * (2 * (3 * N / 4) + 1 - N) ≤ N + 2 := by omega
      have hm' : (2:ℝ) * (↑(2 * (3 * N / 4) + 1 - N) : ℝ) ≤ (N:ℝ) + 2 := by
        exact_mod_cast hm
      have hexp : ((N:ℝ) + 2) * (π / ↑N) = π + 2 * (π / ↑N) := by
        field_simp
      have hprod := mul_le_mul_of_nonneg_right hm' (le_of_lt hh)
      rw [hexp] at hprod
      have h4 : 4 * π / (↑N:ℝ) = 4 * (π / ↑N) := by ring
      rw [h4]
      linarith [hprod, hh]
  -- clausen along the three moving angles
  have hv32 : clausen (3 * π / 2) = -ClausenFunctionMathlibFiller.Cl_2 (π / 2) := by
    have heq : clausen (3 * π / 2) = ClausenFunctionMathlibFiller.Cl_2 (3 * π / 2) :=
      clausen_eq_series ⟨by linarith, by linarith⟩
    have hanti := Cl_2_two_pi_sub (π / 2)
    rw [show 2 * π - π / 2 = 3 * π / 2 by ring] at hanti
    rw [heq, hanti]
  have hcA : Filter.Tendsto
      (fun N : ℕ => clausen (2 * ((↑(3 * N / 4) : ℝ) * (π / N))))
      Filter.atTop (nhds (-ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
    have h := (continuous_clausen.tendsto (3 * π / 2)).comp hA
    rw [hv32] at h
    exact h
  have hcB : Filter.Tendsto
      (fun N : ℕ => clausen (2 * ((↑(N - 1) : ℝ) * (π / N))))
      Filter.atTop (nhds 0) := by
    have h := (continuous_clausen.tendsto (2 * π)).comp hB
    rw [clausen_two_pi] at h
    exact h
  have hcC : Filter.Tendsto
      (fun N : ℕ => clausen (2 * ((↑(2 * (3 * N / 4) + 1 - N) : ℝ) * (π / N))))
      Filter.atTop (nhds 0) := by
    have h := (continuous_clausen.tendsto π).comp hC
    rw [clausen_pi] at h
    exact h
  -- lower envelope limit
  have hglim : Filter.Tendsto
      (fun N : ℕ => 2 * (8 * (-clausen (2 * ((↑(3 * N / 4) : ℝ) * (π / N))) / 2)
          - 2 * (-clausen (2 * ((↑(N - 1) : ℝ) * (π / N))) / 2)
          - 2 * (-clausen (2 * ((↑(2 * (3 * N / 4) + 1 - N) : ℝ) * (π / N))) / 2))
        - 24 * masterErr N)
      Filter.atTop (nhds (8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
    have h1 := Filter.Tendsto.const_mul (8:ℝ) ((hcA.neg).div_const 2)
    have h2 := Filter.Tendsto.const_mul (2:ℝ) ((hcB.neg).div_const 2)
    have h3 := Filter.Tendsto.const_mul (2:ℝ) ((hcC.neg).div_const 2)
    have h4 := Filter.Tendsto.const_mul (2:ℝ) ((h1.sub h2).sub h3)
    have h5 := Filter.Tendsto.const_mul (24:ℝ) tendsto_masterErr
    have h6 := h4.sub h5
    have hval : (2:ℝ) * (8 * (-(-ClausenFunctionMathlibFiller.Cl_2 (π / 2)) / 2)
        - 2 * (-(0:ℝ) / 2) - 2 * (-(0:ℝ) / 2)) - 24 * 0
        = 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) := by ring
    rw [hval] at h6
    exact h6
  -- upper envelope limit
  have hhlim : Filter.Tendsto
      (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log N
        + 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)
        + 2 * borromeanSlack N + 24 * masterErr N)
      Filter.atTop (nhds (8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
    have h1 : Filter.Tendsto
        (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log N
          + 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))
        Filter.atTop (nhds ((0:ℝ) + 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))) :=
      hlogN.add tendsto_const_nhds
    have h2 := Filter.Tendsto.const_mul (2:ℝ) tendsto_borromeanSlack
    have h3 := Filter.Tendsto.const_mul (24:ℝ) tendsto_masterErr
    have h4 := (h1.add h2).add h3
    have hval : ((0:ℝ) + 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)) + 2 * 0 + 24 * 0
        = 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) := by ring
    rw [hval] at h4
    exact h4
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hglim hhlim ?_ ?_
  · -- lower envelope: the single saddle grid term at l* = ⌊3N/4⌋
    filter_upwards [Filter.eventually_ge_atTop 6] with N hN6
    set l := 3 * N / 4 with hldef
    have hmem : l ∈ Finset.Icc (N / 2) (N - 1) :=
      Finset.mem_Icc.mpr ⟨by omega, by omega⟩
    have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have h2πN : (0:ℝ) ≤ 2 * π / N := by positivity
    have hT := borromeanTerm_le_borromeanKashaev (by omega) hmem
    have hTpos : 0 < borromeanTerm N l :=
      borromeanTerm_pos (by omega) (by omega) (by omega)
    have hlog := Real.log_le_log hTpos hT
    have hmul := mul_le_mul_of_nonneg_left hlog h2πN
    have hdev := abs_log_borromeanTerm_deviation (N := N) (l := l)
      (by omega) (by omega) (by omega)
    rw [abs_le] at hdev
    calc 2 * (8 * (-clausen (2 * ((l : ℝ) * (π / N))) / 2)
          - 2 * (-clausen (2 * (((N - 1 : ℕ) : ℝ) * (π / N))) / 2)
          - 2 * (-clausen (2 * (((2 * l + 1 - N : ℕ) : ℝ) * (π / N))) / 2))
        - 24 * masterErr N
        ≤ 2 * ((π / N) * Real.log (borromeanTerm N l)) := by
          linarith [hdev.1]
      _ = (2 * π / N) * Real.log (borromeanTerm N l) := by ring
      _ ≤ (2 * π / N) * Real.log (borromeanKashaev N) := hmul
  · -- upper envelope: N · max term, each term below the B5a ceiling
    filter_upwards [Filter.eventually_ge_atTop 6] with N hN6
    have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have h2πN : (0:ℝ) ≤ 2 * π / N := by positivity
    have hne : (Finset.Icc (N / 2) (N - 1)).Nonempty :=
      ⟨N / 2, Finset.mem_Icc.mpr ⟨le_refl _, by omega⟩⟩
    obtain ⟨l₀, hl₀, hEq⟩ := Finset.exists_mem_eq_sup' hne (borromeanTerm N)
    obtain ⟨hl₀1, hl₀2⟩ := Finset.mem_Icc.mp hl₀
    have hT0 : 0 < borromeanTerm N l₀ :=
      borromeanTerm_pos (by omega) (by omega) hl₀2
    have hsum : borromeanKashaev N ≤ (N:ℝ) * borromeanTerm N l₀ := by
      unfold borromeanKashaev
      calc ∑ i ∈ Finset.Icc (N / 2) (N - 1), borromeanTerm N i
          ≤ ∑ _i ∈ Finset.Icc (N / 2) (N - 1), borromeanTerm N l₀ := by
            refine Finset.sum_le_sum fun i hi => ?_
            rw [← hEq]
            exact Finset.le_sup' (borromeanTerm N) hi
        _ = ((Finset.Icc (N / 2) (N - 1)).card : ℝ) * borromeanTerm N l₀ := by
            rw [Finset.sum_const, nsmul_eq_mul]
        _ ≤ (N:ℝ) * borromeanTerm N l₀ := by
            have hcard : (Finset.Icc (N / 2) (N - 1)).card ≤ N := by
              rw [Nat.card_Icc]
              omega
            have hcard' : ((Finset.Icc (N / 2) (N - 1)).card : ℝ) ≤ (N:ℝ) := by
              exact_mod_cast hcard
            nlinarith [hT0]
    have hlogle : Real.log (borromeanKashaev N)
        ≤ Real.log N + Real.log (borromeanTerm N l₀) := by
      calc Real.log (borromeanKashaev N)
          ≤ Real.log ((N:ℝ) * borromeanTerm N l₀) :=
            Real.log_le_log (borromeanKashaev_pos N (by omega)) hsum
        _ = Real.log N + Real.log (borromeanTerm N l₀) :=
            Real.log_mul (ne_of_gt hNpos) hT0.ne'
    have hdev := abs_log_borromeanTerm_deviation (N := N) (l := l₀)
      (by omega) (by omega) hl₀2
    rw [abs_le] at hdev
    have hpsi := psi_le (N := N) (l := l₀) hN6 hl₀1 hl₀2
    have hmul := mul_le_mul_of_nonneg_left hlogle h2πN
    calc (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N)
        ≤ (2 * π / N) * (Real.log N + Real.log (borromeanTerm N l₀)) := hmul
      _ = (2 * π / N) * Real.log N
          + 2 * ((π / N) * Real.log (borromeanTerm N l₀)) := by ring
      _ ≤ (2 * π / N) * Real.log N
          + 2 * ((8 * (-clausen (2 * ((l₀ : ℝ) * (π / N))) / 2)
              - 2 * (-clausen (2 * (((N - 1 : ℕ) : ℝ) * (π / N))) / 2)
              - 2 * (-clausen (2 * (((2 * l₀ + 1 - N : ℕ) : ℝ) * (π / N))) / 2))
            + 12 * masterErr N) := by
          linarith [hdev.2]
      _ ≤ (2 * π / N) * Real.log N
          + 2 * ((4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + borromeanSlack N)
            + 12 * masterErr N) := by
          linarith [hpsi]
      _ = (2 * π / N) * Real.log N + 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)
          + 2 * borromeanSlack N + 24 * masterErr N := by ring
end QOU.Knot.FigureEightVolume
