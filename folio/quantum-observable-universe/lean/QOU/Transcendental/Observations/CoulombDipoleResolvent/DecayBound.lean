import QOU.Transcendental.Observations.CoulombDipoleResolvent.MomentIntegrable

/-!
# The Coulomb dipole resolvent: `chi_bound`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 chi_bound
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- `χ` decays: `|χ(r)| ≤ C r^ν e^{−mr}` with `m > 0`. -/
theorem chi_bound {ν β κ t : ℝ} (hκ : 0 < κ) (ht : |t| < 1) (hβ : β < ν) :
    ∃ C m : ℝ, 0 < m ∧ ∀ r, 0 < r → |chi ν β κ t r| ≤ C * (r ^ ν * exp (-(m * r))) := by
  have lam_pos : ∀ {s : ℝ}, s ∈ Icc (0:ℝ) 1 → 0 < lam κ t s := by
    intro s hs
    have h1 := one_sub_pos ht hs
    have h2 := one_sub_pos (t := -t) (by rwa [abs_neg]) hs
    unfold lam
    exact div_pos (mul_pos hκ (by linarith)) h1
  have hl := lam_continuousOn (κ := κ) ht
  obtain ⟨s₀, hs₀, hmin⟩ := isCompact_Icc.exists_isMinOn (nonempty_Icc.2 zero_le_one) hl
  refine ⟨∫ s in (0:ℝ)..1, |wt ν β t s|, lam κ t s₀, lam_pos hs₀, fun r hr => ?_⟩
  have hb : |moment ν β κ t 0 r| ≤ ∫ s in (0:ℝ)..1, |wt ν β t s| * exp (-(lam κ t s₀ * r)) := by
    refine (intervalIntegral.abs_integral_le_integral_abs zero_le_one).trans ?_
    refine intervalIntegral.integral_mono_on zero_le_one (moment_integrable ht hβ 0 r).abs
      ((wt_integrable ht hβ).abs.mul_const _) fun s hs => ?_
    rw [pow_zero, mul_one, abs_mul, abs_of_pos (exp_pos _)]
    refine mul_le_mul_of_nonneg_left (exp_le_exp.2 ?_) (abs_nonneg _)
    have := mul_le_mul_of_nonneg_right (hmin hs) hr.le
    linarith
  rw [intervalIntegral.integral_mul_const] at hb
  rw [chi, abs_mul, abs_of_pos (rpow_pos_of_pos hr _)]
  calc _ ≤ r ^ ν * _ := mul_le_mul_of_nonneg_left hb (rpow_nonneg hr.le _)
    _ = _ := by ring

end QOU.Observations.CoulombDipoleResolvent
