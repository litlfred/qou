import QOU.Core.QPochhammerQDifference
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Limit form of the q-Pochhammer q-difference equation (over `ℝ`)

The ring-level identity `qPoch_qdifference` (`QOU.Core.QPochhammerQDifference`, any commutative
ring) passes to the limit: if `0 < q < 1` and the partial products converge to `Φ(x)` and
`Φ(q x)` (HYPOTHESES; convergence is not proved here), then `Φ(q x)·(1 − x) = Φ(x)`.
This is the only analytic statement of the pair, so it sits behind the transcendental boundary.
-/

set_option autoImplicit false

namespace QOU.Core.QPochhammer

/-- Limit form: the q-difference equation passes to the limit. -/
theorem qdifference_limit (q x Φx Φqx : ℝ) (hq0 : 0 < q) (hq1 : q < 1)
    (h1 : Filter.Tendsto (fun n => qPoch q x n) Filter.atTop (nhds Φx))
    (h2 : Filter.Tendsto (fun n => qPoch q (q * x) n) Filter.atTop (nhds Φqx)) :
    Φqx * (1 - x) = Φx := by
  have hqn : Filter.Tendsto (fun n : ℕ => q ^ n) Filter.atTop (nhds 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one hq0.le hq1
  have hf : Filter.Tendsto (fun n : ℕ => 1 - q ^ n * x) Filter.atTop (nhds 1) := by
    simpa using (tendsto_const_nhds (x := (1 : ℝ))).sub (hqn.mul_const x)
  have lhs := h2.mul_const (1 - x)
  have rhs := hf.mul h1
  have heq : (fun n => qPoch q (q * x) n * (1 - x)) = fun n => (1 - q ^ n * x) * qPoch q x n :=
    funext (qPoch_qdifference q x)
  rw [heq] at lhs
  have := tendsto_nhds_unique lhs rhs
  simpa using this

end QOU.Core.QPochhammer
