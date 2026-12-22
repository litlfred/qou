import QOU.Transcendental.Observations.BetheLogSeries

/-!
# 1S Bethe-log series: `riemann_sum_closed`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T2 riemann_sum_closed
-/

namespace QOU.Observations.BetheLogSeries

open Real

theorem riemann_sum_closed {ε : ℝ} (hε : 0 < ε) :
    HasSum (fun n : ℕ => (2 - Gs ((n + 1) * ε)) / (n + 1))
      (-2 * log (1 - exp (-4 * ε)) - 8 * ε * (exp (-4 * ε) / (1 - exp (-4 * ε)))) := by
  set r := exp (-4 * ε) with hr
  have r0 : 0 ≤ r := (exp_pos _).le
  have r1 : r < 1 := by
    have := Real.exp_lt_exp.mpr (show -4 * ε < 0 by linarith); simpa [hr] using this
  have hlog := (hasSum_pow_div_log_of_abs_lt_one (by rw [abs_of_nonneg r0]; exact r1)).mul_left 2
  have hgeo := ((hasSum_geometric_of_lt_one r0 r1).mul_left r).mul_left (8 * ε)
  have := hlog.sub hgeo
  convert this using 1
  · funext n
    have hn : ((n : ℝ) + 1) ≠ 0 := by positivity
    have e : exp (-4 * ((n + 1) * ε)) = r ^ (n + 1) := by
      rw [hr, ← exp_nat_mul]; push_cast; ring_nf
    unfold Gs; rw [e]; field_simp; ring
  · have : 1 - r ≠ 0 := by linarith
    field_simp

end QOU.Observations.BetheLogSeries
