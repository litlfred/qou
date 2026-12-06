/-
  Vol(Borromean) AS A CUT, ONE LEVEL AT A TIME — the explicit per-level error
  band of the eight-tetrahedron (Borromean) state sum.

  `BorromeanVolume.tendsto_two_pi_log_borromeanKashaev` proves

      (2π/N) · log ⟨𝓑₃⟩_N  →  Vol(𝓑₃) = 8·Cl₂(π/2) = 8G,

  with both envelopes inside the proof of a limit.  This file states them at
  a single level `N ≥ 6`, with every constant written down, so each level of
  the tower gives a left and a right option for `Vol(𝓑₃)`:

      L_N  ≤  8G  ≤  R_N,

      L_N = (2π/N)·log ⟨𝓑₃⟩_N − (2π/N)·log N − 2·S(N) − 24·E(N),
      R_N = (2π/N)·log ⟨𝓑₃⟩_N + 2·S(N) + 24·E(N) + (12π/N)·log 2,

  with `E(N) = masterErr N` (the k-uniform Riemann-sum error of the
  multi-window squeeze, 12 windows `8 + 2 + 2`) and `S(N) = borromeanSlack N`
  (endpoint `clausen` values and one log-sine cell).  Both are explicit and
  of size `O(log N / N)`.  Same shape as `KashaevLevelCut` for `4₁`.

  WHERE THE TETRAHEDRA ARE.  The Borromean complement is two regular ideal
  octahedra, i.e. eight ideal tetrahedra of shape `i = ζ₄`; the saddle
  `l* = ⌊3N/4⌋` carries `8G`, one `G = Im Li₂(i)` per tetrahedron.  The exact
  per-tetrahedron ħ-jets at this shape are in `QOU.Core.OctahedralShapeDilogJet`.

  THE NEW STEP is the right side.  The lower envelope is the single grid term
  at `l*`; its continuum value is the Borromean functional
  `G(a) = −4·clausen(2a) + clausen(4a − 2π)` at the moving grid point
  `a_N = ⌊3N/4⌋·π/N`, not `8G` itself.  The mean value theorem with
  `G′(a) = 8·log(2 sin a) − 4·log(2 sin(2a − π)) ≤ 8·log 2` on
  `[7π/12, 3π/4]` pays for the offset `3π/4 − a_N ≤ 3π/(4N)` with
  `(6π/N)·log 2` per term, `(12π/N)·log 2` after scaling.

  Archimedean (ℝ): `π`, `log`, `sin`, `clausen`.  Lives under
  `QOU/Transcendental/` per the transcendental-boundary rule.

  -- Ref: [garoufalidis-le-2011] https://doi.org/10.2140/gt.2011.15.2135
  -- Ref: [vanderveen2008] R. van der Veen, Proof of the volume conjecture for Whitehead chains, arXiv:math/0611181.
-/

import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume

namespace QOU.Knot.FigureEightVolume

open Real

/-- **Right side of the level cut (upper envelope).**  For every `N ≥ 6`,
    `(2π/N)·log ⟨𝓑₃⟩_N ≤ 8G + (2π/N)·log N + 2·S(N) + 24·E(N)`. -/
theorem two_pi_log_borromean_le_level {N : ℕ} (hN6 : 6 ≤ N) :
    (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N)
      ≤ (2 * π / N) * Real.log N + 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)
          + 2 * borromeanSlack N + 24 * masterErr N := by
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

/-- **The Borromean functional just below its saddle, one-sided and explicit.**
    For `7π/12 ≤ a ≤ 3π/4`, `G(a) ≥ 4·Cl₂(π/2) − 8·log 2·(3π/4 − a)`.

    Mean value theorem with `G′(c) = 8·log(2 sin c) − 4·log(2 sin(2c − π))`:
    `2 sin c ≤ 2` and `2 sin(2c − π) ≥ 2 sin(π/6) = 1` on this window. -/
theorem borromeanFunctional_ge_near_saddle {a : ℝ}
    (hlo : 7 * π / 12 ≤ a) (hhi : a ≤ 3 * π / 4) :
    4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) - 8 * Real.log 2 * (3 * π / 4 - a)
      ≤ borromeanFunctional a := by
  have hpi := Real.pi_pos
  rcases eq_or_lt_of_le hhi with hae | halt
  · rw [hae, borromeanFunctional_three_quarters]; simp
  · obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope borromeanFunctional
      (fun t => 8 * Real.log (2 * Real.sin t) - 4 * Real.log (2 * Real.sin (2 * t - π)))
      halt continuous_borromeanFunctional.continuousOn
      (fun t ht => hasDerivAt_borromeanFunctional (by linarith [ht.1]) (by linarith [ht.2]))
    have hsinc : 0 < Real.sin c :=
      Real.sin_pos_of_pos_of_lt_pi (by linarith [hc.1]) (by linarith [hc.2])
    have hlogc : Real.log (2 * Real.sin c) ≤ Real.log 2 :=
      Real.log_le_log (by positivity) (by linarith [Real.sin_le_one c])
    have hsin6 : 1 / 2 ≤ Real.sin (2 * c - π) := by
      rw [← Real.sin_pi_div_six]
      exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith [hc.2])
        (by linarith [hc.1])
    have hlog2c : 0 ≤ Real.log (2 * Real.sin (2 * c - π)) :=
      Real.log_nonneg (by linarith)
    have hd : 0 < 3 * π / 4 - a := by linarith
    have hslope : borromeanFunctional (3 * π / 4) - borromeanFunctional a
        = (8 * Real.log (2 * Real.sin c) - 4 * Real.log (2 * Real.sin (2 * c - π)))
          * (3 * π / 4 - a) := by
      rw [hcd, div_mul_cancel₀ _ (ne_of_gt hd)]
    have hm : (8 * Real.log (2 * Real.sin c) - 4 * Real.log (2 * Real.sin (2 * c - π)))
          * (3 * π / 4 - a) ≤ 8 * Real.log 2 * (3 * π / 4 - a) :=
      mul_le_mul_of_nonneg_right (by linarith) (le_of_lt hd)
    rw [borromeanFunctional_three_quarters] at hslope
    linarith

/-- The saddle grid point `a_N = ⌊3N/4⌋·(π/N)` sits in `[3π/4 − 3π/(4N), 3π/4]`. -/
theorem borromean_saddle_grid_mem {N : ℕ} (hN1 : 1 ≤ N) :
    3 * π / 4 - 3 * π / (4 * N) ≤ (↑(3 * N / 4) : ℝ) * (π / N)
      ∧ (↑(3 * N / 4) : ℝ) * (π / N) ≤ 3 * π / 4 := by
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast hN1
  have hh : (0:ℝ) < π / N := by positivity
  have hfield : (N:ℝ) * (π / N) = π := by field_simp
  constructor
  · have h6 : 3 * N ≤ 4 * (3 * N / 4) + 3 := by omega
    have h6' : (3:ℝ) * N ≤ 4 * (↑(3 * N / 4) : ℝ) + 3 := by exact_mod_cast h6
    have hmul := mul_le_mul_of_nonneg_right h6' (le_of_lt hh)
    have h3π : (3:ℝ) * ↑N * (π / ↑N) = 3 * π := by field_simp
    rw [h3π] at hmul
    have hdiv : (3:ℝ) * π / (4 * N) = 3 / 4 * (π / N) := by field_simp
    rw [hdiv]
    linarith [hmul]
  · have h6 : 4 * (3 * N / 4) ≤ 3 * N := by omega
    have h6' : (4:ℝ) * (↑(3 * N / 4) : ℝ) ≤ 3 * N := by exact_mod_cast h6
    nlinarith [mul_le_mul_of_nonneg_right h6' (le_of_lt hh), hfield]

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

/-- **Left side of the level cut (lower envelope, against `8G` itself).**
    For every `N ≥ 6`,
    `8G − 2·S(N) − 24·E(N) − (12π/N)·log 2 ≤ (2π/N)·log ⟨𝓑₃⟩_N`. -/
theorem level_le_two_pi_log_borromean {N : ℕ} (hN6 : 6 ≤ N) :
    8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) - 2 * borromeanSlack N - 24 * masterErr N
        - 12 * π / N * Real.log 2
      ≤ (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N) := by
  have hpsi := psi_ge_saddle hN6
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
  have h12 : 12 * π / N * Real.log 2 = 2 * (6 * π / N * Real.log 2) := by ring
  calc 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) - 2 * borromeanSlack N - 24 * masterErr N
        - 12 * π / N * Real.log 2
      ≤ 2 * (8 * (-clausen (2 * ((l : ℝ) * (π / N))) / 2)
          - 2 * (-clausen (2 * (((N - 1 : ℕ) : ℝ) * (π / N))) / 2)
          - 2 * (-clausen (2 * (((2 * l + 1 - N : ℕ) : ℝ) * (π / N))) / 2))
        - 24 * masterErr N := by
        rw [h12]; linarith [hpsi]
    _ ≤ 2 * ((π / N) * Real.log (borromeanTerm N l)) := by
        linarith [hdev.1]
    _ = (2 * π / N) * Real.log (borromeanTerm N l) := by ring
    _ ≤ (2 * π / N) * Real.log (borromeanKashaev N) := hmul

/-- **`Vol(𝓑₃) = 8G` as the level-`N` cut `{L_N | R_N}`.**  Both options are
    explicit in `N`, `⟨𝓑₃⟩_N`, `E(N)`, `S(N)`, `log 2`, `π`. -/
theorem volBorromean_mem_level_cut {N : ℕ} (hN6 : 6 ≤ N) :
    (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N) - (2 * π / N) * Real.log N
        - 2 * borromeanSlack N - 24 * masterErr N ≤ 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)
      ∧ 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)
        ≤ (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N) + 2 * borromeanSlack N
          + 24 * masterErr N + 12 * π / N * Real.log 2 := by
  have hu := two_pi_log_borromean_le_level hN6
  have hl := level_le_two_pi_log_borromean hN6
  constructor <;> linarith

/-- **Per-level error, absolute form.**
    `|(2π/N)·log ⟨𝓑₃⟩_N − 8G| ≤ (2π/N)·log N + 2·S(N) + 24·E(N) + (12π/N)·log 2`. -/
theorem abs_two_pi_log_borromean_sub_vol_le {N : ℕ} (hN6 : 6 ≤ N) :
    |(2 * π / (N : ℝ)) * Real.log (borromeanKashaev N) - 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)|
      ≤ (2 * π / N) * Real.log N + 2 * borromeanSlack N + 24 * masterErr N
          + 12 * π / N * Real.log 2 := by
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hlogN : 0 ≤ Real.log (N : ℝ) :=
    Real.log_nonneg (by exact_mod_cast (by omega : 1 ≤ N))
  have hlog2 : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have h1 : 0 ≤ (2 * π / N) * Real.log N := by positivity
  have h2 : 0 ≤ 12 * π / N * Real.log 2 := by positivity
  obtain ⟨hl, hu⟩ := volBorromean_mem_level_cut hN6
  rw [abs_le]
  constructor <;> linarith

end QOU.Knot.FigureEightVolume
