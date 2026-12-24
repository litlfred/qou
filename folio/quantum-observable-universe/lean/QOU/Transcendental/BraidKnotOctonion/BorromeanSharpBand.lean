import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.BorromeanKashaevBand

/-
  THE SHARP LEVEL BAND for the Borromean Kashaev sum.

  `h = π/N`, `⟨B⟩_N = Σ_{l=⌊N/2⌋}^{N−1} T_l`, `T_l = g_l³ / D(N,l)`
  (`BorromeanVolume`).  `BorromeanLevelCut` gives a cut for `8G` (two regular
  ideal octahedra) of width `O(log N / N)`.  This file pins `log ⟨B⟩_N`:

      log ⟨B⟩_N = 4NG/π + (3/2) log N − 2 log 2 + O(N^{−1/2}),

  every constant explicit, so `8G` has a cut of width `O(N^{−3/2})`.

  THE STEPS.
  1. Exact term identity (`log_borromeanTerm_eq_kashaev`):
     `log T_l = 4 log g_l − log g_{2l+1−N} − 2 log N`
     (the full product `∏_{j<N} 2 sin(jπ/N) = N`).
  2. Exact step (`log_borromeanTerm_succ_sub`): with `u = (2l+2−N)h`,
     `log T_{l+1} − log T_l = 2φ(u)`,
     `φ(u) = 4 log(2cos(u/2)) − log(2 sin u) − log(2 sin(u+h))`.
  3. `−φ′(u) = 1/sin u + cos(u/2+h)/(cos(u/2) sin(u+h))` (`borPhi_deriv`): two
     cotangent-sum identities.  Hence `−φ′ ≥ 1` everywhere, `−φ′ ≥ 2 − 3h` on
     `u ≤ 2π/3`, and `−φ′ ≤ 2/(1 − (τ+h)²/2)` on `|u − π/2| ≤ τ`;
     `φ(π/2) = −log cos h ∈ [0, 1/cos h − 1]`.
  4. Gaussian sums on both sides of `l₀ = ⌊(3N−1)/4⌋` (`u_{l₀} − π/2 ∈ [0, 3h/2]`).
  5. Peak value (`abs_log_borromeanPeak_sub_le`): pins at `l₀` and `2l₀+1−N`,
     Taylor of `Λ` at `3π/4` and `π/2`:
     `log T_{l₀} = 4NG/π + log N − log 2 + c_N ± O(1/N²)`.

  Archimedean (ℝ).  Lives under `QOU/Transcendental/`.
-/

/-!

The earlier steps of this file are a chain of modules under `BorromeanSharpBand/`, one
archimedean step each (issue #12834).

Archimedean step: T3 eightG_mem_borromean_sharp_cut
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- **Two regular ideal octahedra, `8G`, as a sharp level cut.**  Multiplying the
band by `2π/N`: `8G` lies in an interval of width `O(N^{−3/2})`. -/
theorem eightG_mem_borromean_sharp_cut {N W : ℕ} (hN : 48 ≤ N) (hWr : borPeak N + W + 1 ≤ N)
    (hWl : N ≤ 2 * (borPeak N - W) + 1) (hWp : W ≤ borPeak N)
    (hτ : (2 * ((W : ℝ) + 1) * (π / N) + π / N) ^ 2 < 2)
    (hτπ : 2 * ((W : ℝ) + 1) * (π / N) + 2 * (π / N) ≤ π / 2)
    (hlow : 0 < borLower N W) :
    (2 * π / N) * (Real.log (borromeanKashaev N) - 3 / 2 * Real.log N + 2 * Real.log 2
        - borCentre N - borPeakErr N - Real.log (borUpper N / (Real.sqrt N / 2)))
      ≤ 8 * Cl_2 (π / 2)
    ∧ 8 * Cl_2 (π / 2)
      ≤ (2 * π / N) * (Real.log (borromeanKashaev N) - 3 / 2 * Real.log N + 2 * Real.log 2
        - borCentre N + borPeakErr N - Real.log (borLower N W / (Real.sqrt N / 2))) := by
  obtain ⟨hl, hu⟩ := borromeanKashaev_band hN hWr hWl hWp hτ hτπ hlow
  have hpi := Real.pi_pos
  have hNpos : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hk : (2 * π / N) * (4 * N * Cl_2 (π / 2) / π) = 8 * Cl_2 (π / 2) := by
    field_simp; ring
  have h2 : (0 : ℝ) ≤ 2 * π / N := by positivity
  constructor
  · have := mul_le_mul_of_nonneg_left
      (show Real.log (borromeanKashaev N) - 3 / 2 * Real.log N + 2 * Real.log 2
          - borCentre N - borPeakErr N - Real.log (borUpper N / (Real.sqrt N / 2))
          ≤ 4 * N * Cl_2 (π / 2) / π by linarith) h2
    linarith
  · have := mul_le_mul_of_nonneg_left
      (show 4 * N * Cl_2 (π / 2) / π
          ≤ Real.log (borromeanKashaev N) - 3 / 2 * Real.log N + 2 * Real.log 2
            - borCentre N + borPeakErr N - Real.log (borLower N W / (Real.sqrt N / 2)) by
        linarith) h2
    linarith

end QOU.Knot.FigureEightVolume
