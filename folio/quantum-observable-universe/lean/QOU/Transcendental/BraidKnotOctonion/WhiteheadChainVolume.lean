import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.WhiteheadFunctionalQuarter

/-
# Whitehead-chain volume — bricks W3–W4: positive-sum carrier, log identity,
# deviation (milestone qou-k49o)

Third volume-conjecture instance, following the 4₁ (E-bricks) and Borromean
(B-bricks) squeezes.  Carrier provenance and epistemic status:

* **Source.** van der Veen, "Proof of the volume conjecture for Whitehead
  chains", arXiv:math/0611181 v2 (`library/arxiv-math-0611181v2/0611181v2.pdf`), Lemma 1: for the
  Whitehead chain `W_{a,b,c,d}` with `b ≥ 2` belts at the Kashaev point
  `t = e^{2πi/N}`, the colored Jones vanishes for even `N`, and for
  `N = 2M+1`,

      J_N(W_{a,b,c,d}) = φ_N · N^b · χ_{N,M}^{4a−c+d} · (Σ_{k=0}^{M} S_{M,k})^{c+d},
      S_{M,k} = ∏_{j=1}^{M} 2 sin²((k+j)π/N) / sin(jπ/N),

  with `φ_N, χ_{N,M}` unimodular.  Hence the EXACT modulus identity
  `|J_N| = N^b (Σ_k S_{M,k})^{c+d}` — a phase-free positive sum (unlike the
  `b = 1` Whitehead link proper, whose outer phase sum needs vdV's Lemma 4
  Gaussian analysis; see `WhiteheadChains.lean`).  Transcription verified by the
  4-anchor battery in `computations/whitehead_vdv_lemma1.py`
  (`whitehead-vdv-lemma1.witness.json`): generic-t tangle form ↔ Lemma 1
  closed form to 3.5e-19; Borromean specialization ↔ the corpus's
  independent GL2011/Habiro transcription to 1e-41; rate → 4G; positivity /
  log-identity / vanishing / modulus checks.

* **What is formalized here** (sorry-free): the positive sum
  `P_M = Σ_{k=0}^{M} S_{M,k}` as `whiteheadKashaev`, its positivity, the
  single-term floor, the exact log identity
  `log S_{M,k} = 2(s_{k+M} − s_k) − s_M` in the E4/E5 Riemann sums
  `s_m = Σ_{j≤m} log(2 sin(jπ/N))`, and the k-uniform deviation
  `|(π/N) log S_{M,k} − Ψ_N(k)| ≤ 5·masterErr N` against the Clausen
  primitive.  Lemma 1, which identifies `P_M` with the value of the
  coloured Jones polynomial, is proved in `WhiteheadChains.lean`
  (`lemma_1_odd`) for every chain, with the asymptotic expansion.
  -- Ref: [leitner2026] docs/audits/2026-08-02-whitehead-chain-positive-sum-route.md

* **Target** (brick W5, separate): `(2π/(2M+1)) log P_M → 4·Cl₂(π/2) = 4G
  = 8Λ(π/4) = Vol(W_{a,2,1,0})` (volume by vdV's octahedral decomposition,
  his ref [10] = van der Veen's master thesis).

Indices are well-inside the grid: `j ∈ [k+1, k+M]` with `k ≤ M` gives
`j ≤ 2M = N − 1`, so every sine factor is strictly positive — no
vanishing-term analysis and no mirror-sign bookkeeping (simpler than the
Borromean carrier on both counts).
-/

/-!

The earlier steps of this file are a chain of modules under `WhiteheadChainVolume/`, one
archimedean step each (issue #12834).

Archimedean step: T2 tendsto_log_whiteheadKashaev_vol

Archimedean step: T3 `whiteheadFunctional_le`. The remaining 5 statement(s) of this file are one per module in the `WhiteheadChainVolume/` chain; import `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.TendstoLogWhiteheadKashaevVol` for all of them.

-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **Whitehead brick W5a-max — the continuum max (sorry-free).**  On
    `[0, π/2]` the functional never exceeds its saddle value `4·Cl₂(π/2)`,
    attained at `y = π/4`: compactness gives a maximiser; the boundary
    values vanish while the saddle value is positive; the interior critical
    equation `2 sin(y + π/2) = 2 sin y` forces `cos y = sin y`, hence
    `cos 2y = 0` with `2y ∈ (0, π)`, hence `y = π/4`. -/
theorem whiteheadFunctional_le {y : ℝ} (hy : y ∈ Set.Icc 0 (π / 2)) :
    whiteheadFunctional y ≤ 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) := by
  have hpi := Real.pi_pos
  obtain ⟨y₀, hy₀mem, hmax⟩ :=
    (isCompact_Icc (a := (0:ℝ)) (b := π / 2)).exists_isMaxOn
      (Set.nonempty_Icc.mpr (by linarith))
      continuous_whiteheadFunctional.continuousOn
  have hval : 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) ≤ whiteheadFunctional y₀ := by
    have h := hmax (show (π / 4 : ℝ) ∈ Set.Icc 0 (π / 2) from
      ⟨by linarith, by linarith⟩)
    simp only [Set.mem_setOf_eq] at h
    rwa [whiteheadFunctional_quarter] at h
  have hpos := Cl_2_pi_div_two_pos
  have hne1 : y₀ ≠ 0 := by
    intro h
    rw [h, whiteheadFunctional_zero] at hval
    linarith
  have hne2 : y₀ ≠ π / 2 := by
    intro h
    rw [h, whiteheadFunctional_pi_div_two] at hval
    linarith
  have hint : y₀ ∈ Set.Ioo (0:ℝ) (π / 2) :=
    ⟨lt_of_le_of_ne hy₀mem.1 (Ne.symm hne1), lt_of_le_of_ne hy₀mem.2 hne2⟩
  have hloc : IsLocalMax whiteheadFunctional y₀ :=
    hmax.isLocalMax (Icc_mem_nhds hint.1 hint.2)
  have hd := hasDerivAt_whiteheadFunctional hint.1 hint.2
  have hzero : -4 * Real.log (2 * Real.sin y₀)
      + 4 * Real.log (2 * Real.sin (y₀ + π / 2)) = 0 := by
    rw [← hd.deriv]
    exact hloc.deriv_eq_zero
  have hsa : 0 < Real.sin y₀ :=
    Real.sin_pos_of_pos_of_lt_pi hint.1 (by linarith [hint.2])
  have hsb : 0 < Real.sin (y₀ + π / 2) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith [hint.1]) (by linarith [hint.2])
  have hexp : 2 * Real.sin y₀ = 2 * Real.sin (y₀ + π / 2) := by
    have h2 : Real.log (2 * Real.sin y₀)
        = Real.log (2 * Real.sin (y₀ + π / 2)) := by linarith [hzero]
    have hpos1 : (0:ℝ) < 2 * Real.sin y₀ := by linarith
    have hpos2 : (0:ℝ) < 2 * Real.sin (y₀ + π / 2) := by linarith
    calc 2 * Real.sin y₀
        = Real.exp (Real.log (2 * Real.sin y₀)) := (Real.exp_log hpos1).symm
      _ = Real.exp (Real.log (2 * Real.sin (y₀ + π / 2))) := by rw [h2]
      _ = 2 * Real.sin (y₀ + π / 2) := Real.exp_log hpos2
  have hcossin : Real.cos y₀ = Real.sin y₀ := by
    have hshift : Real.sin (y₀ + π / 2) = Real.cos y₀ := by
      rw [Real.sin_add, Real.sin_pi_div_two, Real.cos_pi_div_two]
      ring
    rw [hshift] at hexp
    linarith
  have hcos2 : Real.cos (2 * y₀) = 0 := by
    rw [Real.cos_two_mul']
    rw [hcossin]
    ring
  have hy4 : y₀ = π / 4 := by
    rcases Real.cos_eq_zero_iff.mp hcos2 with ⟨k, hk⟩
    have hklo : (0:ℝ) < ((2 * k + 1 : ℤ) : ℝ) := by
      have h1 : 0 < 2 * y₀ := by linarith [hint.1]
      rw [hk] at h1
      push_cast at h1 ⊢
      nlinarith
    have hkhi : ((2 * k + 1 : ℤ) : ℝ) < 2 := by
      have h1 : 2 * y₀ < π := by linarith [hint.2]
      rw [hk] at h1
      push_cast at h1 ⊢
      nlinarith
    have hk1 : (2 * k + 1 : ℤ) = 1 := by
      have hlo : (0:ℤ) < 2 * k + 1 := by exact_mod_cast hklo
      have hhi : (2 * k + 1 : ℤ) < 2 := by exact_mod_cast hkhi
      omega
    have hcast : (2 * (k:ℝ) + 1) = 1 := by exact_mod_cast hk1
    have h2y : 2 * y₀ = π / 2 := by
      rw [hk, hcast]; ring
    linarith
  have hfin := hmax hy
  simp only [Set.mem_setOf_eq] at hfin
  calc whiteheadFunctional y ≤ whiteheadFunctional y₀ := hfin
    _ = whiteheadFunctional (π / 4) := by rw [hy4]
    _ = 4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) := whiteheadFunctional_quarter

/-- The Whitehead grid-to-continuum slack: one half-grid log-sine cell (the
    `π/N` offset between `2Mπ/N` and `π` inside the shifted `clausen`) plus
    the endpoint `clausen` value near `π`. -/
noncomputable def whiteheadSlack (N : ℕ) : ℝ :=
  4 * ((π / (2 * N)) * (|Real.log (2 * Real.sin (π / (2 * N)))| + Real.log 2))
    + |clausen (π - π / N)|


end QOU.Knot.FigureEightVolume
