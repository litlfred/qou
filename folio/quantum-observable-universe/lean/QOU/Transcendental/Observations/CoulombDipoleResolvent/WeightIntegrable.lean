import QOU.Transcendental.Observations.CoulombDipoleResolvent

/-!
# The Coulomb dipole resolvent: `wt_integrable`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 wt_integrable
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- The weight is integrable on `[0, 1]`. -/
theorem wt_integrable {ν β t : ℝ} (ht : |t| < 1) (hβ : β < ν) :
    IntervalIntegrable (wt ν β t) volume 0 1 := by
  refine (intervalIntegral.intervalIntegrable_rpow' (by linarith)).mul_continuousOn ?_
  rw [uIcc_of_le zero_le_one]
  intro s hs
  apply ContinuousAt.continuousWithinAt
  exact ContinuousAt.rpow_const (by fun_prop) (Or.inl (one_sub_pos ht hs).ne')

end QOU.Observations.CoulombDipoleResolvent
