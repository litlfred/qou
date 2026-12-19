import QOU.Transcendental.Observations.BetheLogSeries

/-!
# 1S Bethe-log series: `cont_diff`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T3 cont_diff
-/

namespace QOU.Observations.BetheLogSeries

open Finset Real intervalIntegral

theorem cont_diff (n : ℕ) {ε : ℝ} (hε0 : 0 ≤ ε) (hε1 : ε ≤ 1 / 2) :
    ContinuousOn (fun y => |gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y|) (Set.uIcc 0 ε) := by
  intro y hy
  rw [Set.uIcc_of_le hε0] at hy
  have h1 : 0 < 1 + y := by linarith [hy.1]
  have h2 : 0 < 1 - y := by linarith [hy.2]
  have h3 : 1 - y ^ 2 ≠ 0 := by nlinarith [hy.1, hy.2]
  have h4 : (1 - y ^ 2) ^ 3 * (((n + 1 : ℕ) : ℝ) - y) ≠ 0 := by
    apply mul_ne_zero (pow_ne_zero _ h3)
    push_cast; linarith [hy.2, (Nat.cast_nonneg n : (0:ℝ) ≤ n)]
  apply ContinuousAt.continuousWithinAt
  unfold gq psi qq T
  fun_prop (disch := first | exact h1.ne' | exact h2.ne' | exact h3 | exact h4)

end QOU.Observations.BetheLogSeries
