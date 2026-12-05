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

/-! ## Part 1 — where `2 sin θ` crosses 1 -/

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

/-! ## Part 2 — the exact ratio of successive terms -/

/-- **`kashaevProd N (k+1) = kashaevProd N k · (2 sin((k+1)π/N))²`.**
The whole argument is this identity plus where `2 sin` crosses `1`. -/
theorem kashaevProd_succ (N k : ℕ) :
    kashaevProd N (k + 1)
      = kashaevProd N k * (2 * Real.sin (((k : ℝ) + 1) * π / N)) ^ 2 := by
  have hcast : ((k + 1 : ℕ) : ℝ) = (k : ℝ) + 1 := by push_cast; ring
  unfold kashaevProd
  rw [Finset.prod_Icc_succ_top (by omega) _, kashaev_factor_eq_sin_sq N (k + 1),
    hcast]

/-! ## Part 3 — the factor signs, and the algebra in Core

Everything from here on is the algebra of `QOU.Core.KashaevLevelProduct` (monotone runs
and the down–up–down argmax of a product of non-negative factors), applied to the factor
`y_j = 2 − 2cos(2πj/N) = (2 sin(jπ/N))²`. The one analytic input is
`kashaevFactor_signs` (in `KashaevFactorSigns`): where `2 sin(jπ/N)` crosses `1`.

The rising and falling runs are `levelProd_le_of_rising` / `levelProd_le_of_falling` in
Core, applied to `kashaevFactor N`. The Real-number wrappers that used to sit here
(`kashaevProd_le_succ`, `kashaevProd_le_of_rising`, …) were retired to the Recycle Bin on
2026-12-04 (owner card, fsh-guts `retired-lean/kashaev-strangler-2026-12-04`). -/

/-! ## Part 4 — the argmax -/

/-- **The largest Kashaev term is at `k = ⌊5N/6⌋`** — the discrete saddle, an instance
of the down–up–down argmax `QOU.Core.KashaevLevelProduct.levelProd_le_argmax` with
`n₁ = ⌊N/6⌋`. -/
theorem kashaevProd_le_argmax {N k : ℕ} (hN : 6 ≤ N) (hkN : k < N) :
    kashaevProd N k ≤ kashaevProd N (5 * N / 6) := by
  have hN0 : N ≠ 0 := by omega
  have hdiv5 := Nat.div_add_mod (5 * N) 6
  have hmod5 : 5 * N % 6 < 6 := Nat.mod_lt _ (by norm_num)
  have hdiv1 := Nat.div_add_mod N 6
  have hmod1 : N % 6 < 6 := Nat.mod_lt _ (by norm_num)
  have hend : 1 ≤ kashaevProd N (N - 1) := by
    rw [kashaevProd_endpoint hN0]
    have : (1 : ℝ) ≤ N := by exact_mod_cast (by omega : 1 ≤ N)
    nlinarith
  exact QOU.Core.KashaevLevelProduct.levelProd_le_argmax (fun j => (kashaevFactor_signs hN0 j).1)
    (n₁ := N / 6) (by omega)
    (fun j _ hj => ((kashaevFactor_signs hN0 j).2 (by omega)).1 (by omega))
    (fun j hj1 hj2 => ((kashaevFactor_signs hN0 j).2 (by omega)).2.1 (by omega) (by omega))
    (fun j hj1 hj2 => ((kashaevFactor_signs hN0 j).2 (by omega)).2.2 (by omega))
    hend hkN

end QOU.Knot.FigureEightVolume
