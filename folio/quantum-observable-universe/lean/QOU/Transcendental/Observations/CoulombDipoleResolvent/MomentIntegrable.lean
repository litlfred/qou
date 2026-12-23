import QOU.Transcendental.Observations.CoulombDipoleResolvent

/-!
# The Coulomb dipole resolvent: `moment_integrable`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 moment_integrable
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

/-- The weight is integrable on `[0, 1]`. -/
theorem wt_integrable {ν β t : ℝ} (ht : |t| < 1) (hβ : β < ν) :
    IntervalIntegrable (wt ν β t) volume 0 1 := by
  refine (intervalIntegral.intervalIntegrable_rpow' (by linarith)).mul_continuousOn ?_
  rw [uIcc_of_le zero_le_one]
  intro s hs
  apply ContinuousAt.continuousWithinAt
  exact ContinuousAt.rpow_const (by fun_prop) (Or.inl (one_sub_pos ht hs).ne')

/-- The kernel integrand is integrable on `[0, 1]` when `β < ν` and `|t| < 1`. -/
theorem moment_integrable {ν β κ t : ℝ} (ht : |t| < 1) (hβ : β < ν) (j : ℕ) (r : ℝ) :
    IntervalIntegrable (fun s => wt ν β t s * lam κ t s ^ j * exp (-(lam κ t s * r)))
      volume 0 1 := by
  have hl := lam_continuousOn (κ := κ) ht
  refine ((wt_integrable ht hβ).mul_continuousOn ?_).mul_continuousOn ?_ <;>
    rw [uIcc_of_le zero_le_one]
  · exact hl.pow j
  · exact (hl.mul continuousOn_const).neg.rexp

end QOU.Observations.CoulombDipoleResolvent
