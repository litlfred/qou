/-
  Vol(Whitehead octahedron) AS A CUT, ONE LEVEL AT A TIME — the explicit
  per-level error band of the four-tetrahedron (Whitehead-chain) positive sum.

  `WhiteheadChainVolume.tendsto_two_pi_log_whiteheadKashaev` proves, along the
  odd orders `N = 2M + 1`,

      (2π/N) · log P_M  →  4·Cl₂(π/2) = 4G = Vol(regular ideal octahedron),

  with both envelopes inside the proof of a limit.  This file states them at a
  single level `M ≥ 4` (`N = 2M + 1 ≥ 9`), every constant written down:

      L_N  ≤  4G  ≤  R_N,

      L_N = (2π/N)·log P_M − (2π/N)·log N − W(N) − 10·E(N),
      R_N = (2π/N)·log P_M + W(N) + 10·E(N) + (3π/N)·log 2,

  with `E(N) = masterErr N` (five windows `2 + 2 + 1` of the multi-window
  squeeze, doubled) and `W(N) = whiteheadSlack N` (one half-grid log-sine cell
  and the endpoint `clausen` value near `π`), both explicit and `O(log N / N)`.

  WHERE THE TETRAHEDRA ARE.  `4G` is one regular ideal octahedron, i.e. four
  ideal tetrahedra of shape `i = ζ₄`; the saddle `k* = ⌊N/4⌋` (`y = π/4`)
  carries `4G`, one `G = Im Li₂(i)` per tetrahedron.  The exact per-tetrahedron
  ħ-jets at this shape are in `QOU.Core.OctahedralShapeDilogJet`.

  CARRIER.  `P_M` is van der Veen's phase-free positive sum (Lemma 1) for the
  Whitehead chains `W_{a,b,c,d}` with `b ≥ 2`; the Whitehead link proper
  (`b = 1`) has an outer phase sum and is not covered here (see the header of
  `WhiteheadChainVolume`).

  THE NEW STEP is the right side.  The lower envelope is the single grid term
  at `k*`; its continuum value is `WF(y) = 2·clausen(2y) − 2·clausen(2y + π)` at
  the moving grid point `y_N = ⌊N/4⌋·π/N`, not `4G` itself.  The mean value
  theorem with `WF′(y) = 4·log(2 cos y) − 4·log(2 sin y) ≤ 4·log 2` on
  `[π/6, π/4]` pays for the offset `π/4 − y_N ≤ 3π/(4N)` with `(3π/N)·log 2`.

  Archimedean (ℝ): `π`, `log`, `sin`, `clausen`.  Lives under
  `QOU/Transcendental/` per the transcendental-boundary rule.

  -- Ref: [vanderveen2008] R. van der Veen, Proof of the volume conjecture for Whitehead chains, arXiv:math/0611181.
-/

import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume

namespace QOU.Knot.FigureEightVolume

open Real

/-- **Right side of the level cut (upper envelope).**  For `N = 2M + 1`, `M ≥ 2`,
    `(2π/N)·log P_M ≤ 4G + (2π/N)·log N + W(N) + 10·E(N)`. -/
theorem two_pi_log_whitehead_le_level {M : ℕ} (hM2 : 2 ≤ M) :
    (2 * π / ((2 * M + 1 : ℕ) : ℝ)) * Real.log (whiteheadKashaev (2 * M + 1) M)
      ≤ (2 * π / ((2 * M + 1 : ℕ) : ℝ)) * Real.log ((2 * M + 1 : ℕ) : ℝ)
          + 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + whiteheadSlack (2 * M + 1)
          + 10 * masterErr (2 * M + 1) := by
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
  have hceil := whiteheadTerm_ceiling (N := N) (M := M) (k := k₀) rfl hM2 hk₀M
  have hmul := mul_le_mul_of_nonneg_left hlogle h2πN
  calc (2 * π / ((N:ℕ):ℝ)) * Real.log (whiteheadKashaev N M)
      ≤ (2 * π / ((N:ℕ):ℝ)) * (Real.log ((N:ℕ):ℝ)
          + Real.log (whiteheadTerm N M k₀)) := hmul
    _ = (2 * π / ((N:ℕ):ℝ)) * Real.log ((N:ℕ):ℝ)
        + (2 * π / ((N:ℕ):ℝ)) * Real.log (whiteheadTerm N M k₀) := by ring
    _ ≤ (2 * π / ((N:ℕ):ℝ)) * Real.log ((N:ℕ):ℝ)
        + 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + whiteheadSlack N
        + 10 * masterErr N := by linarith [hceil]

/-- **The Whitehead functional just below its saddle, one-sided and explicit.**
    For `π/6 ≤ y ≤ π/4`, `WF(y) ≥ 4·Cl₂(π/2) − 4·log 2·(π/4 − y)`.

    Mean value theorem with `WF′(c) = −4·log(2 sin c) + 4·log(2 sin(c + π/2))`:
    `2 sin(c + π/2) ≤ 2` and `2 sin c ≥ 2 sin(π/6) = 1` on this window. -/
theorem whiteheadFunctional_ge_near_saddle {y : ℝ}
    (hlo : π / 6 ≤ y) (hhi : y ≤ π / 4) :
    4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) - 4 * Real.log 2 * (π / 4 - y)
      ≤ whiteheadFunctional y := by
  have hpi := Real.pi_pos
  rcases eq_or_lt_of_le hhi with hye | hylt
  · rw [hye, whiteheadFunctional_quarter]; simp
  · obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope whiteheadFunctional
      (fun t => -4 * Real.log (2 * Real.sin t) + 4 * Real.log (2 * Real.sin (t + π / 2)))
      hylt continuous_whiteheadFunctional.continuousOn
      (fun t ht => hasDerivAt_whiteheadFunctional (by linarith [ht.1]) (by linarith [ht.2]))
    have hsin6 : 1 / 2 ≤ Real.sin c := by
      rw [← Real.sin_pi_div_six]
      exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith [hc.2])
        (by linarith [hc.1])
    have hlogc : 0 ≤ Real.log (2 * Real.sin c) := Real.log_nonneg (by linarith)
    have hsinc2 : 0 < Real.sin (c + π / 2) :=
      Real.sin_pos_of_pos_of_lt_pi (by linarith [hc.1]) (by linarith [hc.2])
    have hlog2c : Real.log (2 * Real.sin (c + π / 2)) ≤ Real.log 2 :=
      Real.log_le_log (by positivity) (by linarith [Real.sin_le_one (c + π / 2)])
    have hd : 0 < π / 4 - y := by linarith
    have hslope : whiteheadFunctional (π / 4) - whiteheadFunctional y
        = (-4 * Real.log (2 * Real.sin c) + 4 * Real.log (2 * Real.sin (c + π / 2)))
          * (π / 4 - y) := by
      rw [hcd, div_mul_cancel₀ _ (ne_of_gt hd)]
    have hm : (-4 * Real.log (2 * Real.sin c) + 4 * Real.log (2 * Real.sin (c + π / 2)))
          * (π / 4 - y) ≤ 4 * Real.log 2 * (π / 4 - y) :=
      mul_le_mul_of_nonneg_right (by linarith) (le_of_lt hd)
    rw [whiteheadFunctional_quarter] at hslope
    linarith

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

/-- **Left side of the level cut (lower envelope, against `4G` itself).**
    For `N = 2M + 1`, `M ≥ 4`:
    `4G − W(N) − 10·E(N) − (3π/N)·log 2 ≤ (2π/N)·log P_M`. -/
theorem level_le_two_pi_log_whitehead {M : ℕ} (hM4 : 4 ≤ M) :
    4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) - whiteheadSlack (2 * M + 1)
        - 10 * masterErr (2 * M + 1) - 3 * π / ((2 * M + 1 : ℕ) : ℝ) * Real.log 2
      ≤ (2 * π / ((2 * M + 1 : ℕ) : ℝ)) * Real.log (whiteheadKashaev (2 * M + 1) M) := by
  have hfl := whiteheadTerm_floor_saddle hM4
  set N := 2 * M + 1 with hNdef
  set k := N / 4 with hkdef
  have hNpos : (0:ℝ) < ((N:ℕ):ℝ) := by exact_mod_cast (by omega : 0 < N)
  have h2πN : (0:ℝ) ≤ 2 * π / ((N:ℕ):ℝ) := by positivity
  have hT := whiteheadTerm_le_whiteheadKashaev (N := N) (M := M) (k := k)
    (by omega) (Finset.mem_range.mpr (by omega))
  have hTpos : 0 < whiteheadTerm N M k := whiteheadTerm_pos (by omega)
  have hlog := Real.log_le_log hTpos hT
  have hmul := mul_le_mul_of_nonneg_left hlog h2πN
  linarith [hfl, hmul]

/-- **`4G` as the level-`N` cut `{L_N | R_N}`** (`N = 2M + 1`, `M ≥ 4`).  Both
    options are explicit in `N`, `P_M`, `E(N)`, `W(N)`, `log 2`, `π`. -/
theorem volOctahedron_mem_whitehead_level_cut {M : ℕ} (hM4 : 4 ≤ M) :
    (2 * π / ((2 * M + 1 : ℕ) : ℝ)) * Real.log (whiteheadKashaev (2 * M + 1) M)
        - (2 * π / ((2 * M + 1 : ℕ) : ℝ)) * Real.log ((2 * M + 1 : ℕ) : ℝ)
        - whiteheadSlack (2 * M + 1) - 10 * masterErr (2 * M + 1)
        ≤ 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)
      ∧ 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)
        ≤ (2 * π / ((2 * M + 1 : ℕ) : ℝ)) * Real.log (whiteheadKashaev (2 * M + 1) M)
          + whiteheadSlack (2 * M + 1) + 10 * masterErr (2 * M + 1)
          + 3 * π / ((2 * M + 1 : ℕ) : ℝ) * Real.log 2 := by
  have hu := two_pi_log_whitehead_le_level (M := M) (by omega)
  have hl := level_le_two_pi_log_whitehead hM4
  constructor <;> linarith

end QOU.Knot.FigureEightVolume
