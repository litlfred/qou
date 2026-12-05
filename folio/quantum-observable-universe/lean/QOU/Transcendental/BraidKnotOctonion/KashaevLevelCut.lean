/-
  Vol(4₁) AS A CUT, ONE LEVEL AT A TIME — the explicit per-level error band of
  the two-tetrahedron (Kashaev) state sum.

  `FigureEightVolumeSqueeze.tendsto_log_kashaev_vol` proves

      (2π/N) · log ⟨4₁⟩_N  →  Vol(4₁) = 2·Cl₂(π/3),

  but its two envelopes live inside the proof of a limit.  This file pulls
  them out as statements about a single level `N`, with every constant
  written down, so each level of the tower gives a left option and a right
  option for `Vol(4₁)`:

      L_N  ≤  Vol(4₁)  ≤  R_N,

      L_N = (2π/N)·log ⟨4₁⟩_N − (2π/N)·log N − 4·E(N),
      R_N = (2π/N)·log ⟨4₁⟩_N + 4·E(N) + (10π/3N)·log 2,

  with `E(N) = masterErr N` the k-uniform Riemann-sum error (explicit, of
  size `O(log N / N)`).  Read as a cut `{L_N | R_N}`, this is the per-level
  error bookkeeping asked for in bean `qou-myts` (errors as cuts, not ε–δ).

  WHERE THE TETRAHEDRA ARE.  `4₁` is two regular ideal tetrahedra.  The
  Kashaev term is a square, `g_k = (∏_{j ≤ k} 2 sin(jπ/N))²`, and each factor of
  the square is one tetrahedron's state sum; `log_kashaevProd` is the
  statement `log g_k = 2·s_k`.  The ratio `g_{k+1}/g_k = (2 sin θ)²` crosses `1`
  exactly at `θ = π/6, 5π/6`, i.e. where the dihedral angle `π/3` of the
  regular ideal tetrahedron sits, and the peak `k* = ⌊5N/6⌋` carries
  `Vol(4₁) = 2·(3Λ(π/3))`, one `3Λ(π/3)` per tetrahedron.

  THE NEW STEP is the lower side.  The squeeze's lower envelope is
  `−2·clausen(x_N)` at the moving grid point `x_N = 2⌊5N/6⌋π/N`, not
  `Vol(4₁)` itself.  The mean value theorem for `clausen`, with
  `Cl₂′(t) = −log(2 sin(t/2))` and `2 sin ≤ 2`, pays for the offset
  `5π/3 − x_N ≤ 5π/(3N)` with `(10π/3N)·log 2`.

  WHAT THIS IS NOT.  The band is `O(log N / N)`.  The true error of
  `(2π/N)·log⟨4₁⟩_N` is dominated by the `(3/2)·log N` term of Andersen–Hansen
  (`⟨4₁⟩_N ~ 3^{−1/4} N^{3/2} e^{N·Vol/2π}`), so the band is the right order for
  this crude normalisation; the sharp `O(1/N)` band after removing that term
  needs `KashaevFullSum` + `KashaevCSigma` and is not packaged here.

  Archimedean (ℝ): `π`, `log`, `sin`, `clausen`.  Lives under
  `QOU/Transcendental/` per the transcendental-boundary rule.

  -- Ref: [andersen-hansen2006] https://doi.org/10.1142/S0218216506004555
  -- Ref: [kashaev1997] https://doi.org/10.1007/BF01239527
-/

import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze

namespace QOU.Knot.FigureEightVolume

open Real

/-- **Right side of the level cut (upper envelope).**  For every `N ≥ 6`,
    `(2π/N)·log ⟨4₁⟩_N ≤ Vol(4₁) + (2π/N)·log N + 4·E(N)`. -/
theorem two_pi_log_kashaev_le_level {N : ℕ} (hN6 : 6 ≤ N) :
    (2 * π / (N : ℝ)) * Real.log (kashaev N)
      ≤ (2 * π / N) * Real.log N + 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)
          + 4 * masterErr N := by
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

/-- The saddle grid point `x_N = 2⌊5N/6⌋·(π/N)` sits in `[5π/3 − 5π/(3N), 5π/3]`. -/
theorem saddle_grid_mem {N : ℕ} (hN1 : 1 ≤ N) :
    5 * π / 3 - 5 * π / (3 * N) ≤ 2 * ((↑(5 * N / 6) : ℝ) * (π / N))
      ∧ 2 * ((↑(5 * N / 6) : ℝ) * (π / N)) ≤ 5 * π / 3 := by
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast hN1
  have hh : (0:ℝ) < π / N := by positivity
  have hfield : (N:ℝ) * (π / N) = π := by field_simp
  constructor
  · have h6 : 5 * N ≤ 6 * (5 * N / 6) + 5 := by omega
    have h6' : (5:ℝ) * N ≤ 6 * (↑(5 * N / 6) : ℝ) + 5 := by exact_mod_cast h6
    have hmul := mul_le_mul_of_nonneg_right h6' (le_of_lt hh)
    have h5π : (5:ℝ) * ↑N * (π / ↑N) = 5 * π := by field_simp
    rw [h5π] at hmul
    have hdiv : (5:ℝ) * π / (3 * N) = 5 / 3 * (π / N) := by field_simp
    rw [hdiv]
    linarith [hmul]
  · have h6 : 6 * (5 * N / 6) ≤ 5 * N := by omega
    have h6' : (6:ℝ) * (↑(5 * N / 6) : ℝ) ≤ 5 * N := by exact_mod_cast h6
    nlinarith [mul_le_mul_of_nonneg_right h6' (le_of_lt hh), hfield]

/-- **Clausen near its minimum, one-sided and explicit.**  For
    `5π/3 − 5π/(3N) ≤ x ≤ 5π/3` and `N ≥ 6`,
    `clausen x ≤ −Cl₂(π/3) + log 2 · (5π/3 − x)`.

    Mean value theorem with `Cl₂′(t) = −log(2 sin(t/2))` and `2 sin(t/2) ≤ 2`. -/
theorem clausen_le_near_saddle {N : ℕ} (hN6 : 6 ≤ N) {x : ℝ}
    (hlo : 5 * π / 3 - 5 * π / (3 * N) ≤ x) (hhi : x ≤ 5 * π / 3) :
    clausen x ≤ -ClausenFunctionMathlibFiller.Cl_2 (π / 3) + Real.log 2 * (5 * π / 3 - x) := by
  have hpi := Real.pi_pos
  have hNpos : (6:ℝ) ≤ N := by exact_mod_cast hN6
  have hstep : 5 * π / (3 * N) ≤ 5 * π / 18 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    nlinarith
  have hx0 : 0 < x := by linarith
  have h53 : clausen (5 * π / 3) = -ClausenFunctionMathlibFiller.Cl_2 (π / 3) := by
    have heq : clausen (5 * π / 3) = ClausenFunctionMathlibFiller.Cl_2 (5 * π / 3) :=
      clausen_eq_series ⟨by linarith, by linarith⟩
    have h2 := Cl_2_two_pi_sub (π / 3)
    rw [show 2 * π - π / 3 = 5 * π / 3 by ring] at h2
    rw [heq, h2]
  have hlog2 : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  rcases eq_or_lt_of_le hhi with hxe | hxlt
  · rw [hxe, h53]; simp
  · obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope clausen
      (fun t => -Real.log (2 * Real.sin (t / 2))) hxlt
      continuous_clausen.continuousOn
      (fun t ht => hasDerivAt_clausen (by linarith [ht.1]) (by linarith [ht.2]))
    have hsinpos : 0 < Real.sin (c / 2) :=
      Real.sin_pos_of_pos_of_lt_pi (by linarith [hc.1]) (by linarith [hc.2])
    have hlogc : Real.log (2 * Real.sin (c / 2)) ≤ Real.log 2 :=
      Real.log_le_log (by positivity) (by linarith [Real.sin_le_one (c / 2)])
    have hd : 0 < 5 * π / 3 - x := by linarith
    have hslope : clausen (5 * π / 3) - clausen x
        = -Real.log (2 * Real.sin (c / 2)) * (5 * π / 3 - x) := by
      rw [hcd, div_mul_cancel₀ _ (ne_of_gt hd)]
    have hm : Real.log (2 * Real.sin (c / 2)) * (5 * π / 3 - x)
        ≤ Real.log 2 * (5 * π / 3 - x) :=
      mul_le_mul_of_nonneg_right hlogc (le_of_lt hd)
    linarith [h53]

/-- **Left side of the level cut (lower envelope, now against `Vol(4₁)` itself).**
    For every `N ≥ 6`,
    `Vol(4₁) − 4·E(N) − (10π/3N)·log 2 ≤ (2π/N)·log ⟨4₁⟩_N`. -/
theorem level_le_two_pi_log_kashaev {N : ℕ} (hN6 : 6 ≤ N) :
    2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3) - 4 * masterErr N
        - 10 * π / (3 * N) * Real.log 2
      ≤ (2 * π / (N : ℝ)) * Real.log (kashaev N) := by
  have hpi := Real.pi_pos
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
  obtain ⟨hxlo, hxhi⟩ := saddle_grid_mem (N := N) (by omega)
  have hcl := clausen_le_near_saddle hN6 hxlo hxhi
  have hlog2 : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have hoff : Real.log 2 * (5 * π / 3 - 2 * ((k : ℝ) * (π / N)))
      ≤ Real.log 2 * (5 * π / (3 * N)) :=
    mul_le_mul_of_nonneg_left (by linarith) hlog2
  have hconst : 10 * π / (3 * N) * Real.log 2 = 2 * (Real.log 2 * (5 * π / (3 * N))) := by
    ring
  calc 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3) - 4 * masterErr N
          - 10 * π / (3 * N) * Real.log 2
      ≤ 4 * (-clausen (2 * ((k:ℝ) * (π / N))) / 2) - 4 * masterErr N := by
        rw [hconst]; linarith
    _ ≤ 4 * ((π / N) * (∑ j ∈ Finset.Icc 1 k,
          Real.log (2 * Real.sin ((j : ℝ) * (π / N))))) := by
        linarith [hdev.1]
    _ = (2 * π / N) * (2 * (∑ j ∈ Finset.Icc 1 k,
          Real.log (2 * Real.sin ((j : ℝ) * (π / N))))) := by ring
    _ ≤ (2 * π / N) * Real.log (kashaev N) := hmul

/-- **`Vol(4₁)` as the level-`N` cut `{L_N | R_N}`.**  Both options are explicit
    in `N`, `⟨4₁⟩_N`, `E(N)`, `log 2`, `π`. -/
theorem vol41_mem_level_cut {N : ℕ} (hN6 : 6 ≤ N) :
    (2 * π / (N : ℝ)) * Real.log (kashaev N) - (2 * π / N) * Real.log N
        - 4 * masterErr N ≤ VOL_4_1
      ∧ VOL_4_1 ≤ (2 * π / (N : ℝ)) * Real.log (kashaev N) + 4 * masterErr N
        + 10 * π / (3 * N) * Real.log 2 := by
  have h : VOL_4_1 = 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3) := rfl
  rw [h]
  have hu := two_pi_log_kashaev_le_level hN6
  have hl := level_le_two_pi_log_kashaev hN6
  constructor <;> linarith

/-- **Per-level error, absolute form.**
    `|(2π/N)·log ⟨4₁⟩_N − Vol(4₁)| ≤ (2π/N)·log N + 4·E(N) + (10π/3N)·log 2`. -/
theorem abs_two_pi_log_kashaev_sub_vol_le {N : ℕ} (hN6 : 6 ≤ N) :
    |(2 * π / (N : ℝ)) * Real.log (kashaev N) - VOL_4_1|
      ≤ (2 * π / N) * Real.log N + 4 * masterErr N
          + 10 * π / (3 * N) * Real.log 2 := by
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hlogN : 0 ≤ Real.log (N : ℝ) := Real.log_nonneg (by exact_mod_cast (by omega : 1 ≤ N))
  have hlog2 : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have h1 : 0 ≤ (2 * π / N) * Real.log N := by positivity
  have h2 : 0 ≤ 10 * π / (3 * N) * Real.log 2 := by positivity
  obtain ⟨hl, hu⟩ := vol41_mem_level_cut hN6
  rw [abs_le]
  constructor <;> linarith

end QOU.Knot.FigureEightVolume
