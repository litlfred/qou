import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.WhiteheadTermCeiling
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.WhiteheadFunctionalQuarter

/-!
# `WhiteheadChainVolume`, step 5 of 6: `tendsto_two_pi_log_whiteheadKashaev`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_two_pi_log_whiteheadKashaev
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-! ## Brick W5b — the squeeze -/

set_option maxHeartbeats 1000000 in
/-- **Whitehead brick W5b — the squeeze (sorry-free).**  Along the odd
    root-of-unity orders `N = 2M+1`, the scaled log of the Whitehead-chain
    positive sum tends to the octahedron volume:
    `(2π/N)·log P_M → 4·Cl₂(π/2) = 4G`.  Upper envelope: at most `M+1 ≤ N`
    terms, each below the W5a ceiling; lower envelope: the single grid term
    at `k* = ⌊N/4⌋` (the `y = π/4` saddle), whose W4b deviation target
    converges to the saddle value by continuity of `clausen`. -/
theorem tendsto_two_pi_log_whiteheadKashaev :
    Filter.Tendsto
      (fun M : ℕ => (2 * π / ((2 * M + 1 : ℕ) : ℝ))
        * Real.log (whiteheadKashaev (2 * M + 1) M))
      Filter.atTop (nhds (4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
  have hpi := Real.pi_pos
  have h2M1 : Filter.Tendsto (fun M : ℕ => 2 * M + 1)
      Filter.atTop Filter.atTop :=
    Filter.tendsto_atTop_mono (fun M => by simp only [id_eq]; omega)
      Filter.tendsto_id
  have hcastN : Filter.Tendsto (fun M : ℕ => ((2 * M + 1 : ℕ) : ℝ))
      Filter.atTop Filter.atTop :=
    tendsto_natCast_atTop_atTop.comp h2M1
  -- vanishing correction sequences along N = 2M+1
  have hmeM : Filter.Tendsto (fun M : ℕ => masterErr (2 * M + 1))
      Filter.atTop (nhds 0) := tendsto_masterErr.comp h2M1
  have hslM : Filter.Tendsto (fun M : ℕ => whiteheadSlack (2 * M + 1))
      Filter.atTop (nhds 0) := tendsto_whiteheadSlack.comp h2M1
  have hlogN : Filter.Tendsto
      (fun M : ℕ => (2 * π / ((2 * M + 1 : ℕ) : ℝ))
        * Real.log ((2 * M + 1 : ℕ) : ℝ))
      Filter.atTop (nhds 0) := by
    have h1 : Filter.Tendsto (fun x : ℝ => Real.log x / x)
        Filter.atTop (nhds 0) :=
      Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero
    have h2 := Filter.Tendsto.const_mul (2 * π) (h1.comp hcastN)
    rw [mul_zero] at h2
    refine h2.congr (fun M => ?_)
    simp only [Function.comp_apply]
    ring
  -- the moving saddle grid angle 2·⌊N/4⌋·(π/N) → π/2  (N = 2M+1)
  have hθA : Filter.Tendsto
      (fun M : ℕ => 2 * ((↑((2 * M + 1) / 4) : ℝ)
        * (π / ((2 * M + 1 : ℕ) : ℝ))))
      Filter.atTop (nhds (π / 2)) := by
    have h0 := (tendsto_const_div_atTop_nhds_zero_nat (3 * π / 2)).comp h2M1
    have hlow := Filter.Tendsto.const_sub (π / 2) h0
    rw [sub_zero] at hlow
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow tendsto_const_nhds
      ?_ ?_
    · filter_upwards [Filter.eventually_ge_atTop 1] with M hM1
      set N := 2 * M + 1 with hNdef
      have hNpos : (0:ℝ) < ((N:ℕ):ℝ) := by exact_mod_cast (by omega : 0 < N)
      have hh : (0:ℝ) < π / ((N:ℕ):ℝ) := by positivity
      have hN0 : (((N:ℕ)):ℝ) ≠ 0 := ne_of_gt hNpos
      have h6 : N ≤ 4 * (N / 4) + 3 := by omega
      have h6' : (((N:ℕ)):ℝ) ≤ 4 * ((↑(N / 4) : ℝ)) + 3 := by exact_mod_cast h6
      have hmul := mul_le_mul_of_nonneg_right h6' (le_of_lt hh)
      have hNπ : (((N:ℕ)):ℝ) * (π / ((N:ℕ):ℝ)) = π := by field_simp
      rw [hNπ] at hmul
      simp only [Function.comp_apply]
      have hdivN : (3:ℝ) * π / 2 / ((N:ℕ):ℝ) = 3 / 2 * (π / ((N:ℕ):ℝ)) := by
        ring
      rw [hdivN]
      linarith [hmul]
    · filter_upwards [Filter.eventually_ge_atTop 1] with M hM1
      set N := 2 * M + 1 with hNdef
      have hNpos : (0:ℝ) < ((N:ℕ):ℝ) := by exact_mod_cast (by omega : 0 < N)
      have hh : (0:ℝ) < π / ((N:ℕ):ℝ) := by positivity
      have hN0 : (((N:ℕ)):ℝ) ≠ 0 := ne_of_gt hNpos
      have h6 : 4 * (N / 4) ≤ N := by omega
      have h6' : (4:ℝ) * ((↑(N / 4) : ℝ)) ≤ (((N:ℕ)):ℝ) := by exact_mod_cast h6
      have hNπ : (((N:ℕ)):ℝ) * (π / ((N:ℕ):ℝ)) = π := by field_simp
      nlinarith [mul_le_mul_of_nonneg_right h6' (le_of_lt hh), hNπ]
  -- the deterministic mid angle 2·M·(π/N) → π  (equals π − π/N pointwise)
  have hθC : Filter.Tendsto
      (fun M : ℕ => 2 * (((M:ℕ) : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))))
      Filter.atTop (nhds π) := by
    have h0 := (tendsto_const_div_atTop_nhds_zero_nat π).comp h2M1
    have h1 := Filter.Tendsto.const_sub π h0
    rw [sub_zero] at h1
    refine h1.congr (fun M => ?_)
    simp only [Function.comp_apply]
    have hN0 : (((2 * M + 1 : ℕ)):ℝ) ≠ 0 := by
      have : (0:ℝ) < ((2 * M + 1 : ℕ) : ℝ) := by
        exact_mod_cast (by omega : 0 < 2 * M + 1)
      exact ne_of_gt this
    have hcast : ((2 * M + 1 : ℕ) : ℝ) = 2 * (M:ℝ) + 1 := by push_cast; ring
    rw [hcast] at hN0 ⊢
    field_simp
    ring
  -- the shifted saddle angle 2·(⌊N/4⌋+M)·(π/N) → 3π/2
  have hθB : Filter.Tendsto
      (fun M : ℕ => 2 * (((↑((2 * M + 1) / 4) : ℝ) + ((M:ℕ) : ℝ))
        * (π / ((2 * M + 1 : ℕ) : ℝ))))
      Filter.atTop (nhds (3 * π / 2)) := by
    have hsum := hθA.add hθC
    have hval : π / 2 + π = 3 * π / 2 := by ring
    rw [hval] at hsum
    refine hsum.congr (fun M => ?_)
    ring
  -- clausen along the three moving angles
  have hv12 : clausen (π / 2) = ClausenFunctionMathlibFiller.Cl_2 (π / 2) :=
    clausen_eq_series ⟨by linarith, by linarith⟩
  have hv32 : clausen (3 * π / 2) = -ClausenFunctionMathlibFiller.Cl_2 (π / 2) := by
    have heq : clausen (3 * π / 2) = ClausenFunctionMathlibFiller.Cl_2 (3 * π / 2) :=
      clausen_eq_series ⟨by linarith, by linarith⟩
    have hanti := Cl_2_two_pi_sub (π / 2)
    rw [show 2 * π - π / 2 = 3 * π / 2 by ring] at hanti
    rw [heq, hanti]
  have hcA : Filter.Tendsto
      (fun M : ℕ => clausen (2 * ((↑((2 * M + 1) / 4) : ℝ)
        * (π / ((2 * M + 1 : ℕ) : ℝ)))))
      Filter.atTop (nhds (ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
    have h := (continuous_clausen.tendsto (π / 2)).comp hθA
    rw [hv12] at h
    exact h
  have hcB : Filter.Tendsto
      (fun M : ℕ => clausen (2 * (((↑((2 * M + 1) / 4) : ℝ) + ((M:ℕ) : ℝ))
        * (π / ((2 * M + 1 : ℕ) : ℝ)))))
      Filter.atTop (nhds (-ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
    have h := (continuous_clausen.tendsto (3 * π / 2)).comp hθB
    rw [hv32] at h
    exact h
  have hcC : Filter.Tendsto
      (fun M : ℕ => clausen (2 * (((M:ℕ) : ℝ)
        * (π / ((2 * M + 1 : ℕ) : ℝ)))))
      Filter.atTop (nhds 0) := by
    have h := (continuous_clausen.tendsto π).comp hθC
    rw [clausen_pi] at h
    exact h
  -- lower envelope limit: 2Ψ(k*) − 10E → 4·Cl₂(π/2)
  have hglim : Filter.Tendsto
      (fun M : ℕ => 2 * (2 * ((-clausen (2 * (((↑((2 * M + 1) / 4) : ℝ)
              + ((M:ℕ) : ℝ)) * (π / ((2 * M + 1 : ℕ) : ℝ)))) / 2)
            - (-clausen (2 * ((↑((2 * M + 1) / 4) : ℝ)
              * (π / ((2 * M + 1 : ℕ) : ℝ)))) / 2))
          - (-clausen (2 * (((M:ℕ) : ℝ)
              * (π / ((2 * M + 1 : ℕ) : ℝ)))) / 2))
        - 10 * masterErr (2 * M + 1))
      Filter.atTop (nhds (4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
    have h1 := (hcB.neg).div_const 2
    have h2 := (hcA.neg).div_const 2
    have h3 := (hcC.neg).div_const 2
    have h4 := Filter.Tendsto.const_mul (2:ℝ)
      ((Filter.Tendsto.const_mul (2:ℝ) (h1.sub h2)).sub h3)
    have h5 := Filter.Tendsto.const_mul (10:ℝ) hmeM
    have h6 := h4.sub h5
    have hval : (2:ℝ) * (2 * (-(-ClausenFunctionMathlibFiller.Cl_2 (π / 2)) / 2
        - -ClausenFunctionMathlibFiller.Cl_2 (π / 2) / 2) - -(0:ℝ) / 2) - 10 * 0
        = 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) := by ring
    rw [hval] at h6
    exact h6
  -- upper envelope limit
  have hhlim : Filter.Tendsto
      (fun M : ℕ => (2 * π / ((2 * M + 1 : ℕ) : ℝ))
          * Real.log ((2 * M + 1 : ℕ) : ℝ)
        + (4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + whiteheadSlack (2 * M + 1)
          + 10 * masterErr (2 * M + 1)))
      Filter.atTop (nhds (4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
    have hconst : Filter.Tendsto
        (fun _ : ℕ => 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)) Filter.atTop
        (nhds (4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := tendsto_const_nhds
    have h1 := hconst.add hslM
    have h2 := h1.add (Filter.Tendsto.const_mul (10:ℝ) hmeM)
    have h3 := hlogN.add h2
    have hval : (0:ℝ) + (4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + 0 + 10 * 0)
        = 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) := by ring
    rw [hval] at h3
    exact h3
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hglim hhlim ?_ ?_
  · -- lower envelope: the single saddle grid term at k* = ⌊N/4⌋
    filter_upwards [Filter.eventually_ge_atTop 2] with M hM2
    set N := 2 * M + 1 with hNdef
    set k := N / 4 with hkdef
    have hNpos : (0:ℝ) < ((N:ℕ):ℝ) := by exact_mod_cast (by omega : 0 < N)
    have h2πN : (0:ℝ) ≤ 2 * π / ((N:ℕ):ℝ) := by positivity
    have hkM : k ≤ M := by omega
    have hT := whiteheadTerm_le_whiteheadKashaev (N := N) (M := M) (k := k)
      (by omega) (Finset.mem_range.mpr (by omega))
    have hTpos : 0 < whiteheadTerm N M k := whiteheadTerm_pos (by omega)
    have hlog := Real.log_le_log hTpos hT
    have hmul := mul_le_mul_of_nonneg_left hlog h2πN
    have hdev := abs_log_whiteheadTerm_deviation (N := N) (M := M) (k := k)
      (by omega) (by omega) (by omega) (by omega)
    rw [abs_le] at hdev
    calc 2 * (2 * ((-clausen (2 * (((↑k : ℝ) + ((M:ℕ) : ℝ))
              * (π / ((N:ℕ) : ℝ)))) / 2)
            - (-clausen (2 * ((↑k : ℝ) * (π / ((N:ℕ) : ℝ)))) / 2))
          - (-clausen (2 * (((M:ℕ) : ℝ) * (π / ((N:ℕ) : ℝ)))) / 2))
        - 10 * masterErr N
        ≤ 2 * ((π / ((N:ℕ):ℝ)) * Real.log (whiteheadTerm N M k)) := by
          linarith [hdev.1]
      _ = (2 * π / ((N:ℕ):ℝ)) * Real.log (whiteheadTerm N M k) := by ring
      _ ≤ (2 * π / ((N:ℕ):ℝ)) * Real.log (whiteheadKashaev N M) := hmul
  · -- upper envelope: (M+1) ≤ N terms, each below the W5a ceiling
    filter_upwards [Filter.eventually_ge_atTop 2] with M hM2
    set N := 2 * M + 1 with hNdef
    have hNpos : (0:ℝ) < ((N:ℕ):ℝ) := by exact_mod_cast (by omega : 0 < N)
    have h2πN : (0:ℝ) ≤ 2 * π / ((N:ℕ):ℝ) := by positivity
    have hne : (Finset.range (M + 1)).Nonempty :=
      ⟨0, Finset.mem_range.mpr (by omega)⟩
    obtain ⟨k₀, hk₀, hEq⟩ := Finset.exists_mem_eq_sup' hne (whiteheadTerm N M)
    have hk₀M : k₀ ≤ M := by
      have := Finset.mem_range.mp hk₀
      omega
    have hT0 : 0 < whiteheadTerm N M k₀ := whiteheadTerm_pos (by omega)
    have hsum : whiteheadKashaev N M ≤ ((N:ℕ):ℝ) * whiteheadTerm N M k₀ := by
      unfold whiteheadKashaev
      calc ∑ i ∈ Finset.range (M + 1), whiteheadTerm N M i
          ≤ ∑ _i ∈ Finset.range (M + 1), whiteheadTerm N M k₀ := by
            refine Finset.sum_le_sum fun i hi => ?_
            rw [← hEq]
            exact Finset.le_sup' (whiteheadTerm N M) hi
        _ = ((M + 1 : ℕ) : ℝ) * whiteheadTerm N M k₀ := by
            rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
        _ ≤ ((N:ℕ):ℝ) * whiteheadTerm N M k₀ := by
            have hcard : ((M + 1 : ℕ) : ℝ) ≤ ((N:ℕ):ℝ) := by
              exact_mod_cast (by omega : M + 1 ≤ N)
            nlinarith [hT0]
    have hlogle : Real.log (whiteheadKashaev N M)
        ≤ Real.log ((N:ℕ):ℝ) + Real.log (whiteheadTerm N M k₀) := by
      calc Real.log (whiteheadKashaev N M)
          ≤ Real.log (((N:ℕ):ℝ) * whiteheadTerm N M k₀) :=
            Real.log_le_log (whiteheadKashaev_pos (by omega)) hsum
        _ = Real.log ((N:ℕ):ℝ) + Real.log (whiteheadTerm N M k₀) :=
            Real.log_mul (ne_of_gt hNpos) hT0.ne'
    have hceil := whiteheadTerm_ceiling (N := N) (M := M) (k := k₀)
      rfl hM2 hk₀M
    have hmul := mul_le_mul_of_nonneg_left hlogle h2πN
    calc (2 * π / ((N:ℕ):ℝ)) * Real.log (whiteheadKashaev N M)
        ≤ (2 * π / ((N:ℕ):ℝ)) * (Real.log ((N:ℕ):ℝ)
            + Real.log (whiteheadTerm N M k₀)) := hmul
      _ = (2 * π / ((N:ℕ):ℝ)) * Real.log ((N:ℕ):ℝ)
          + (2 * π / ((N:ℕ):ℝ)) * Real.log (whiteheadTerm N M k₀) := by ring
      _ ≤ (2 * π / ((N:ℕ):ℝ)) * Real.log ((N:ℕ):ℝ)
          + (4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + whiteheadSlack N
            + 10 * masterErr N) := by linarith [hceil]


end QOU.Knot.FigureEightVolume
