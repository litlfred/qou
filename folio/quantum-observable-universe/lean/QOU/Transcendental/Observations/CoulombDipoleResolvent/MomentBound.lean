import QOU.Transcendental.Observations.CoulombDipoleResolvent.MomentIntegrable
import QOU.Transcendental.Observations.CoulombDipoleResolvent.LamContinuous
import QOU.Transcendental.Observations.CoulombDipoleResolvent.WeightIntegrable

/-!
# The Coulomb dipole resolvent: `moment_bound`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 moment_bound
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- Every moment of the kernel decays: `|M_j(r)| ≤ C e^{−mr}` with `m > 0`. -/
theorem moment_bound {ν β κ t : ℝ} (hκ : 0 < κ) (ht : |t| < 1) (hβ : β < ν) (j : ℕ) :
    ∃ C m : ℝ, 0 ≤ C ∧ 0 < m ∧ ∀ r, 0 < r → |moment ν β κ t j r| ≤ C * exp (-(m * r)) := by
  have lam_pos : ∀ {s : ℝ}, s ∈ Icc (0:ℝ) 1 → 0 < lam κ t s := by
    intro s hs
    have h1 := one_sub_pos ht hs
    have h2 := one_sub_pos (t := -t) (by rwa [abs_neg]) hs
    unfold lam
    exact div_pos (mul_pos hκ (by linarith)) h1
  have hl := lam_continuousOn (κ := κ) ht
  obtain ⟨s₀, hs₀, hmin⟩ := isCompact_Icc.exists_isMinOn (nonempty_Icc.2 zero_le_one) hl
  have hw : IntervalIntegrable (fun s => |wt ν β t s * lam κ t s ^ j|) volume 0 1 := by
    refine IntervalIntegrable.abs ((wt_integrable ht hβ).mul_continuousOn ?_)
    rw [uIcc_of_le zero_le_one]
    exact hl.pow j
  refine ⟨∫ s in (0:ℝ)..1, |wt ν β t s * lam κ t s ^ j|, lam κ t s₀,
    intervalIntegral.integral_nonneg zero_le_one fun s _ => abs_nonneg _, lam_pos hs₀,
    fun r hr => ?_⟩
  rw [← intervalIntegral.integral_mul_const]
  refine (intervalIntegral.abs_integral_le_integral_abs zero_le_one).trans ?_
  refine intervalIntegral.integral_mono_on zero_le_one (moment_integrable ht hβ j r).abs
    (hw.mul_const _) fun s hs => ?_
  rw [abs_mul, abs_of_pos (exp_pos _)]
  refine mul_le_mul_of_nonneg_left (exp_le_exp.2 ?_) (abs_nonneg _)
  have := mul_le_mul_of_nonneg_right (hmin hs) hr.le
  linarith

end QOU.Observations.CoulombDipoleResolvent
