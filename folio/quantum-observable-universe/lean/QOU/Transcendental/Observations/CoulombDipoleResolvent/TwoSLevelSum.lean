import QOU.Transcendental.Observations.CoulombDipoleResolvent.TwoSBound
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# The Coulomb dipole resolvent: `gTwo_hasSum`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 gTwo_hasSum
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- On `(0, 1)` the bounds sum to `24` and the levels converge. -/
theorem gTwo_hasSum {z : ℝ} (h0 : 0 < z) (h1 : z < 1) :
    HasSum (fun n : ℕ => 24 * ((1 - qq z) * qq z ^ n)) 24 ∧
      HasSum (fun n => gTwo n z) (∑' n, gTwo n z) := by
  have hy : 0 < 1 - z := by linarith
  have hq0 : 0 ≤ qq z := by unfold qq; positivity
  have hq1 : qq z < 1 := by unfold qq; rw [div_pow, div_lt_one (by positivity)]; nlinarith
  have h := ((hasSum_geometric_of_lt_one hq0 hq1).mul_left (1 - qq z)).mul_left 24
  rw [mul_inv_cancel₀ (by linarith), mul_one] at h
  exact ⟨h, (Summable.of_norm_bounded h.summable fun n => gTwo_bound n h0 h1).hasSum⟩

end QOU.Observations.CoulombDipoleResolvent
