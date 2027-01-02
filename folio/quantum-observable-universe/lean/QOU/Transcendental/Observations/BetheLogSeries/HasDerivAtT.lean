import QOU.Transcendental.Observations.BetheLogSeries

/-!
# 1S Bethe-log series: `hasDerivAt_T`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T3 hasDerivAt_T
-/

namespace QOU.Observations.BetheLogSeries

open Real

lemma hasDerivAt_T {y : ℝ} (h1 : -1 < y) (h2 : y < 1) : HasDerivAt T (1 / (1 - y ^ 2)) y := by
  have a : HasDerivAt (fun y => log (1 + y)) (1 / (1 + y)) y := by
    have := ((hasDerivAt_id y).const_add 1).log (by simp; linarith)
    simpa using this
  have b : HasDerivAt (fun y => log (1 - y)) (-1 / (1 - y)) y := by
    have := ((hasDerivAt_id y).const_sub 1).log (by simp; linarith)
    simpa [div_eq_mul_inv] using this
  have := (a.sub b).div_const 2
  convert this using 1
  · funext z; simp only [T, Pi.sub_apply]
  have : 1 + y ≠ 0 := by linarith
  have : 1 - y ≠ 0 := by linarith
  have : 1 - y ^ 2 ≠ 0 := by nlinarith
  field_simp; ring

end QOU.Observations.BetheLogSeries
