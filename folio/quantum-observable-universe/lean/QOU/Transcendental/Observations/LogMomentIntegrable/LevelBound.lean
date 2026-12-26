import QOU.Transcendental.Observations.CoulombDipoleResolvent.SpectralBridge

/-!
# LogMomentIntegrable: `level_bound`

One archimedean statement of `QOU.Transcendental.Observations.LogMomentIntegrable`.

Archimedean step: T2 level_bound
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.LogMomentIntegrable

open Real MeasureTheory Set Filter Topology
open QOU.Observations.CoulombDipoleResolvent

/-- `x ln((K + x)/x)` lies between `0` and `K`. -/
theorem level_bound {x K : ℝ} (hx : 0 < x) (hK : 0 ≤ K) :
    0 ≤ x * (log (K + x) - log x) ∧ x * (log (K + x) - log x) ≤ K := by
  rw [← log_div (by linarith) hx.ne']
  have h1 : (K + x) / x = 1 + K / x := by field_simp; ring
  have h0 : 0 ≤ K / x := by positivity
  rw [h1]
  refine ⟨mul_nonneg hx.le (log_nonneg (by linarith)), ?_⟩
  have h2 := log_le_sub_one_of_pos (show 0 < 1 + K / x by linarith)
  calc x * log (1 + K / x) ≤ x * (K / x) := mul_le_mul_of_nonneg_left (by linarith) hx.le
    _ = K := by field_simp

end QOU.Transcendental.Observations.LogMomentIntegrable
