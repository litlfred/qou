import QOU.Transcendental.Observations.CoulombDipoleResolvent

/-!
# The Coulomb dipole resolvent: `log_add_le`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 log_add_le
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- `0 ≤ ln(K + x) − ln K ≤ ln 2 + |ln x|` for `K ≥ 1`. -/
theorem log_add_le {x K : ℝ} (hx : 0 < x) (hK : 1 ≤ K) :
    0 ≤ log (K + x) - log K ∧ log (K + x) - log K ≤ log 2 + |log x| := by
  have hK0 : 0 < K := by linarith
  constructor
  · have := log_le_log hK0 (by linarith : K ≤ K + x); linarith
  · have h1 : log (K + x) ≤ log (K * (1 + x)) := log_le_log (by linarith) (by nlinarith)
    rw [log_mul hK0.ne' (by linarith)] at h1
    have h2 : log (1 + x) ≤ log 2 + |log x| := by
      rcases le_total x 1 with h | h
      · have := log_le_log (by linarith) (by linarith : 1 + x ≤ 2)
        have := abs_nonneg (log x); linarith
      · have := log_le_log (by linarith) (by linarith : 1 + x ≤ 2 * x)
        rw [log_mul two_ne_zero hx.ne'] at this
        have := le_abs_self (log x); linarith
    linarith

end QOU.Observations.CoulombDipoleResolvent
