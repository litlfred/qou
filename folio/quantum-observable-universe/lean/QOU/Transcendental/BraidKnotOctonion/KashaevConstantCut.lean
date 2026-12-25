import QOU.Core.KashaevSaddleFloor
import QOU.Transcendental.BraidKnotOctonion.KashaevConstant

/-!
# The 4₁ constant as an explicit per-level cut

`KashaevConstant` proves `⟨4₁⟩_N ∼ 3^{−1/4} N^{3/2} e^{N·Vol/2π}` as a limit. This file states the
same at every level `N ≥ 100`, for every window `W` with `12(W+1) ≤ N`, with an explicit
relative error `U(N, W)` built only from closed forms in `N` and `W`
(`kashaev_mem_model_cut`). No `eventually`: every threshold is a number.

* `log_kashaev_constant_cut`, `vol41_mem_constant_cut`: the log-scale and volume-scale cuts, with
  centre `ζ_N → −¼·log 3` (`tendsto_cutCentre`), valid whenever `U(N, W) < 1`.

**How sharp, numerically** (probes `computations/probes/kashaev_level_cut/constant_cut_table.py`,
`constant_cut_uscan.py`; not part of any proof). With the best `W`, `U < 1` only from about
`N = 10⁷` (`U ≈ 0.70`), `U ≈ 0.08` at `N = 10⁹`. Below that the lower half of the cut is vacuous and
the `O(1)` band of `KashaevSharpBand` is the better cut. The bottleneck is the cubic Taylor term
`16π²W³/(3N²)` of the window bound against the tails' need for `W² ≳ N log N`; removing it means
putting the cubic term into the model (the `1/N` correction), not tuning constants.

Archimedean step: T2 window_mem' (the marker formerly named `kashaev_mem_model_cut`, now in the chain)

The other archimedean statements of this file are one per module in the `KashaevConstantCut/` chain; import `QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut.TendstoCutCentre` for all of them.
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- The window constant `B(N, W)`. -/
noncomputable def cutB (N W : ℕ) : ℝ :=
  84 / (N : ℝ) ^ 2 + 16 * π ^ 2 * (W : ℝ) ^ 3 / (3 * (N : ℝ) ^ 2)
    + 4 * π * (W : ℝ) / N + 16 * π ^ 2 * (W : ℝ) / (6 * (N : ℝ) ^ 2)

/-- The window sits in `[3π/4, 11π/12]` once `12(W+1) ≤ N`. -/
theorem window_mem' {N W : ℕ} (hN : 12 ≤ N) (hW : 12 * (W + 1) ≤ N) {x : ℝ}
    (hx : x ∈ Set.Icc (((5 * N / 6 - W : ℕ) : ℝ) * π / N)
        (((5 * N / 6 + W : ℕ) : ℝ) * π / N)) :
    3 * π / 4 ≤ x ∧ x ≤ 11 * π / 12 := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hWk : W ≤ 5 * N / 6 := by omega
  have h1 : 6 * (5 * N / 6) ≤ 5 * N := Nat.mul_div_le (5 * N) 6
  have h2 : 5 * N < 6 * (5 * N / 6) + 6 := by omega
  have h1R : 6 * ((5 * N / 6 : ℕ) : ℝ) ≤ 5 * N := by exact_mod_cast h1
  have h2R : 5 * (N : ℝ) < 6 * ((5 * N / 6 : ℕ) : ℝ) + 6 := by exact_mod_cast h2
  have hWR : 12 * ((W : ℝ) + 1) ≤ N := by exact_mod_cast hW
  obtain ⟨hx1, hx2⟩ := hx
  rw [Nat.cast_sub hWk, Nat.cast_add] at *
  constructor
  · refine le_trans ?_ hx1
    rw [le_div_iff₀ hNR]; nlinarith
  · refine hx2.trans ?_
    rw [div_le_iff₀ hNR]; nlinarith

/-- The `Y`-factor of the Gaussian window error at window `W`. -/
noncomputable def cutY (N W : ℕ) : ℝ :=
  Real.exp (-kashaevGaussCoeff N (5 * N / 6) * ((W : ℝ) + 1) ^ 2 / 4)
    * (1 + 2 * Real.exp (-kashaevGaussCoeff N (5 * N / 6) / 4)
         / (1 - Real.exp (-kashaevGaussCoeff N (5 * N / 6) / 4)))

/-- The two tails at window `W`. -/
noncomputable def cutT (N W : ℕ) : ℝ :=
  (N : ℝ) * Real.exp (-(π * ((W : ℝ) + 1) * (W : ℝ) / (Real.sqrt 3 * N)))
    + (N : ℝ) * Real.exp (-(Real.sqrt 3 * π * ((W : ℝ) + 1) * (W : ℝ) / N))

/-- **The explicit relative error `U(N, W)`.** Every piece is a closed form in `N` and `W`. -/
noncomputable def cutU (N W : ℕ) : ℝ :=
  (Real.exp (cutB N W) - 1)
      * (1 + winX N
          + Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
            * cutY N W * winS N)
    + (winX N + Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
            * cutY N W * winS N)
    + (57 + cutT N W) * winS N

/-- The explicit centre `ζ_N = (c_N − log N) + L²/a + ½·log(π/(N·a))`; `ζ_N → −¼·log 3`. -/
noncomputable def cutCentre (N : ℕ) : ℝ :=
  (bandCentre N - Real.log N)
    + kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6)
    + Real.log (π / ((N : ℝ) * kashaevGaussCoeff N (5 * N / 6))) / 2

end QOU.Knot.FigureEightVolume
