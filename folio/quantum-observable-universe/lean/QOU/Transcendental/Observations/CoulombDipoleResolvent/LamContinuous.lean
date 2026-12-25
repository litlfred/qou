import QOU.Transcendental.Observations.CoulombDipoleResolvent

/-!
# The Coulomb dipole resolvent: `lam_continuousOn`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 lam_continuousOn
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- `λ` is continuous on `[0, 1]`. -/
theorem lam_continuousOn {κ t : ℝ} (ht : |t| < 1) : ContinuousOn (lam κ t) (Icc 0 1) := by
  intro s hs
  have := (one_sub_pos ht hs).ne'
  apply ContinuousAt.continuousWithinAt
  unfold lam
  fun_prop (disch := assumption)

end QOU.Observations.CoulombDipoleResolvent
