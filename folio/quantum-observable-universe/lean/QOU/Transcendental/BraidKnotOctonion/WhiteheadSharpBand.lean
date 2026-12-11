import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.WhiteheadKashaevBand

/-
  THE SHARP LEVEL BAND for the Whitehead-chain (octahedral) Kashaev sum.

  `N = 2M + 1`, `h = π/N`, `q = e^{iπ/N}`, `P_M = Σ_{k=0}^{M} S_{M,k}`.
  `WhiteheadLevelCut` gives a cut for `4G` (one regular ideal octahedron) of
  width `O(log N / N)`.  This file pins `log P_M` itself:

      log P_M = 2NG/π − log 2 + O(N^{−1/2}),

  every constant written down, so that `4G` has a cut of width `O(N^{−3/2})`.

  THE `U_q(su₂)` STEP.  `whiteheadTerm_eq_sqrt_mul_qbinom_sq` writes
  `S_{M,k} = √N · [k+M choose M]_q²`.  At `q^{2N} = 1` with `N = 2M+1` the
  quantum integers satisfy `[N − j] = [j]`, so `[k+M+1] = [M−k]` and the
  binomial recurrence collapses:

      [k+M choose M]_q = [M choose k]_q,       S_{M,k+1}/S_{M,k} = ([M−k]/[k+1])²

  (`QOU.Core.WhiteheadBand.prod_Icc_succ_shift`, `prod_Icc_reflect`, `sym_split`, in `QOU/Core/WhiteheadBandAlgebra.lean`).  Consequences:

  * the sum is EXACTLY symmetric, `S_{M,k} = S_{M,M−k}`: the peak sits at `M/2`
    and the odd (cubic) Laplace term vanishes identically;
  * the log-ratio is `2·(log sin(σ−t) − log sin(σ+t))`, `σ = (M+1)h/2 = π/4 + h/4`,
    `t = (2k+1−M)h/2`, whose `t`-derivative is `−2 sin 2σ/(sin²σ − sin²t)`.  So
    the term sequence is strongly log-concave with the explicit constant
    `κ_N = sin 2σ / sin² σ = 2cos(h/2)/(1 + sin(h/2))` — globally, not only near
    the peak (`log_whiteheadTerm_succ_sub_le`), and with constant
    `2/(1 − 2τ²)` from the other side inside a window `t ≤ τ`.

  THE BAND (`whiteheadKashaev_band`).  With `k₀ = ⌊M/2⌋`,

      S_{k₀}·(√(π/b) − 2T_W − 2)  ≤  P_M  ≤  S_{k₀}·(4 + √(π/(κ_N h))),

  `b = 2h/(1 − 2(Wh)²)`, `T_W = e^{−b(W+1)²}/(b(W+1))`, for any window `W` with
  `k₀ + W ≤ M` and `2(Wh)² < 1`.  Both factors are `√(N/2)·(1 + O(N^{−1/2}))`.

  THE PEAK (`abs_log_whiteheadPeak_sub_le`).  From the Kashaev-term expansion
  (`log_kashaevProd_asymptotic`, error `O(1/N²)`) at `k₀` and `k₀+M`, and Taylor
  of `Λ` at `π/4` and `3π/4`:

      log S_{k₀} = 2NG/π − ½ log 2 − ½ log N + c_N + O(1/N²),

  `c_N = whCentre M` explicit and `O(1/N)`.  The `−½ log N` (the exact
  half-product `√N`, i.e. `q^M = −q^{−1/2}`…) cancels the Gaussian width `√(N/2)`.

  The formal `h`-adic series of `log P_M` (audit
  `docs/audits/2026-12-04-octahedral-error-jets-and-level-cuts.md`) is
  `2NG/π − log 2 + h/6 + 17h³/1440 + …`; this file proves the first two terms
  with an explicit `O(N^{−1/2})` remainder.

  Archimedean (ℝ).  Lives under `QOU/Transcendental/`.
-/

/-!

The earlier steps of this file are a chain of modules under `WhiteheadSharpBand/`, one
archimedean step each (issue #12834).

Archimedean step: T3 fourG_mem_whitehead_sharp_cut
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **The octahedral volume `4G` as a sharp level cut.**  Multiplying the band
by `2π/N`: `4G` lies in an interval of width `(2π/N)·(band width)` around
`(2π/N)·(log P_M + log 2 − c_N)`, i.e. `O(N^{−3/2})`. -/
theorem fourG_mem_whitehead_sharp_cut {M W : ℕ} (hM : 7 ≤ M) (hW : whPeak M + W ≤ M)
    (hτ : 2 * ((W : ℝ) * (π / ((2 * M + 1 : ℕ) : ℝ))) ^ 2 < 1)
    (hlow : 0 < Real.sqrt (π / whLowRate M W) - 2 * whTail M W - 2) :
    (2 * π / ((2 * M + 1 : ℕ) : ℝ))
        * (Real.log (whiteheadKashaev (2 * M + 1) M) + Real.log 2 - whCentre M - whPeakErr M
          - Real.log ((4 + Real.sqrt (π / (whCurv M * (π / ((2 * M + 1 : ℕ) : ℝ)))))
              / Real.sqrt (((2 * M + 1 : ℕ) : ℝ) / 2)))
      ≤ 4 * Cl_2 (π / 2)
    ∧ 4 * Cl_2 (π / 2)
      ≤ (2 * π / ((2 * M + 1 : ℕ) : ℝ))
        * (Real.log (whiteheadKashaev (2 * M + 1) M) + Real.log 2 - whCentre M + whPeakErr M
          - Real.log ((Real.sqrt (π / whLowRate M W) - 2 * whTail M W - 2)
              / Real.sqrt (((2 * M + 1 : ℕ) : ℝ) / 2))) := by
  obtain ⟨hl, hu⟩ := whiteheadKashaev_band hM hW hτ hlow
  set N : ℝ := ((2 * M + 1 : ℕ) : ℝ) with hNdef
  have hpi := Real.pi_pos
  have hN : 0 < N := by positivity
  have hk : (2 * π / N) * (2 * N * Cl_2 (π / 2) / π) = 4 * Cl_2 (π / 2) := by
    field_simp; ring
  have h2 : (0 : ℝ) ≤ 2 * π / N := by positivity
  constructor
  · have := mul_le_mul_of_nonneg_left
      (show Real.log (whiteheadKashaev (2 * M + 1) M) + Real.log 2 - whCentre M - whPeakErr M
          - Real.log ((4 + Real.sqrt (π / (whCurv M * (π / N)))) / Real.sqrt (N / 2))
          ≤ 2 * N * Cl_2 (π / 2) / π by linarith) h2
    linarith
  · have := mul_le_mul_of_nonneg_left
      (show 2 * N * Cl_2 (π / 2) / π
          ≤ Real.log (whiteheadKashaev (2 * M + 1) M) + Real.log 2 - whCentre M + whPeakErr M
            - Real.log ((Real.sqrt (π / whLowRate M W) - 2 * whTail M W - 2)
                / Real.sqrt (N / 2)) by linarith) h2
    linarith

end QOU.Knot.FigureEightVolume
