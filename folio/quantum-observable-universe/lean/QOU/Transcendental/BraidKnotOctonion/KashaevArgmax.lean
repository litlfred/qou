/-
  THE SADDLE IS AT k = ⌊5N/6⌋ — exactly, discretely, with no asymptotics.
  Bean `qou-fybg` (the successor to `qou-mlgp`).

  WHAT THIS PROVES.  For `6 ≤ N` and every `k < N`,

      kashaevProd N k  ≤  kashaevProd N ⌊5N/6⌋.

  The largest term of Kashaev's sum `⟨4₁⟩_N = ∑_k kashaevProd N k` sits at
  `k* = ⌊5N/6⌋`, i.e. at `θ* = k*π/N ≈ 5π/6` — the angle where `2 sin θ = 1`.

  WHY IT IS WORTH HAVING SEPARATELY.  `OneLoopPrefactorInvariance` takes the
  saddle condition `2 sin θ* = 1` as a hypothesis and derives everything from
  it (`saddle_forces_cot`, `c_pow_four_eq_third`, `k_sq_eq_half_of_saddle`).
  That condition is usually justified by differentiating the Euler–Maclaurin
  leading term — which needs the expansion, its remainder, and uniformity in
  `k`.  None of that is needed to locate the maximum.  The ratio of successive
  terms is

      kashaevProd N (k+1) / kashaevProd N k  =  (2 sin((k+1)π/N))²

  exactly, so the term sequence rises precisely while `2 sin > 1` and falls
  precisely while `2 sin < 1`.  `2 sin θ = 1` is not an asymptotic
  stationarity condition here; it is the exact crossover of a ratio.

  THE SHAPE IS DOWN–UP–DOWN, NOT UNIMODAL.  `2 sin(jπ/N) < 1` also holds near
  `j = 0`, so the sequence *falls* on `[0, ⌊N/6⌋]` before it rises.  The proof
  handles that region separately: there `kashaevProd N k ≤ kashaevProd N 0 = 1`,
  and `1 ≤ kashaevProd N k*` because the sequence falls from `k*` to `N−1`
  where `kashaevProd N (N−1) = N²` exactly (`kashaevProd_endpoint`).  Writing
  "unimodal" here would be wrong.

  WHAT IT DOES NOT DO.  It locates the maximum; it says nothing about its
  VALUE, about the width of the peak, or about the sum.  `hc` and `hτ` need the
  Hessian too — that is the rest of `qou-fybg`.

  -- Ref: [leitner2026] QOU/Knot/KashaevProdEndpoint.lean
  -- Ref: [leitner2026] QOU/Knot/FigureEightVolumeSaddle.lean
  -- Ref: [leitner2026] QOU/OneLoopPrefactorInvariance.lean

Archimedean step: T2 kashaevProd_le_argmax (the real-embedding instance of the Core argmax; its only analytic input is `kashaevFactor_signs`).
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevFactorSigns
import QOU.Core.KashaevLevelProduct

namespace QOU.Knot.FigureEightVolume

open Real

/-! ## Part 1 — where `2 sin θ` crosses 1 

Archimedean step: T3 `half_le_sin`. The remaining 2 statement(s) of this file are one per module in the `KashaevArgmax/` chain; import `QOU.Transcendental.BraidKnotOctonion.KashaevArgmax.KashaevProdLeArgmax` for all of them.

-/

/-- `sin θ ≥ 1/2` on `[π/6, 5π/6]`. -/
theorem half_le_sin {θ : ℝ} (h1 : π / 6 ≤ θ) (h2 : θ ≤ 5 * π / 6) :
    1 / 2 ≤ Real.sin θ := by
  have hpi := Real.pi_pos
  rcases le_total θ (π / 2) with h | h
  · have hm := Real.sin_le_sin_of_le_of_le_pi_div_two
      (x := π / 6) (y := θ) (by linarith) (by linarith) (by linarith)
    rwa [Real.sin_pi_div_six] at hm
  · rw [← Real.sin_pi_sub]
    have hm := Real.sin_le_sin_of_le_of_le_pi_div_two
      (x := π / 6) (y := π - θ) (by linarith) (by linarith) (by linarith)
    rwa [Real.sin_pi_div_six] at hm


end QOU.Knot.FigureEightVolume
