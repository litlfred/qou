import QOU.Transcendental.MassTheory.CrewPartialTheta.ThetaDual.EvenPeriodicDualExp

/-!
# Resurgence of partial theta series: decay of the theta series on rays: `EvenPeriodic.rayDecay`

A step of `ThetaDual`.

Archimedean step: T2 EvenPeriodic.rayDecay
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem EvenPeriodic.rayDecay (h : EvenPeriodic N g) : RayDecay (theta g) := by
  have hN : (0 : ℝ) < N := by exact_mod_cast h.pos
  obtain ⟨C₁, hC₁, h1⟩ := h.qCoeff.decay fun z hz => hasSum_theta_sq h.qCoeff hz
  obtain ⟨C₂, hC₂, h2⟩ := h.qCoeff_four.decay fun z hz => hasSum_theta_sq h.qCoeff_four hz
  refine rayDecay_of_two_cusps (C₁ := C₁) (C₂ := C₂ * (2 * N ^ 2 : ℝ) ^ (-(1 / 2) : ℝ)) (k := 1 / 2)
    (c := 4 * N ^ 2) (fun t ht => (hasDerivAt_qser h.qCoeff 0 ht).differentiableAt) (by positivity)
    hC₁ (by positivity) h1 fun t ht0 ht => ?_
  have hn : 0 < ‖t‖ := norm_pos_iff.2 ht0
  have ht1 : 0 < t.im := by
    by_contra h2
    have : t.im / (4 * N ^ 2 * ‖t‖ ^ 2) ≤ 0 :=
      div_nonpos_of_nonpos_of_nonneg (not_lt.1 h2) (by positivity)
    linarith
  have h3 := h2 (-1 / (4 * N ^ 2 * t)) (by rw [dual_im h.pos]; exact ht)
  rw [dual_im h.pos] at h3
  have hne : (-I * (2 * N ^ 2 * t) : ℂ) ≠ 0 := by
    have hN' : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
    simp [ht0, hN']
  have h4 : ‖(1 / (-I * (2 * N ^ 2 * t)) ^ (1 / 2 : ℂ))‖ =
      (2 * N ^ 2 : ℝ) ^ (-(1 / 2) : ℝ) * ‖t‖⁻¹ ^ (1 / 2 : ℝ) := by
    rw [norm_div, norm_one, show (1 / 2 : ℂ) = ((1 / 2 : ℝ) : ℂ) by push_cast; rfl,
      norm_cpow_real]
    have : ‖(-I * (2 * N ^ 2 * t) : ℂ)‖ = 2 * N ^ 2 * ‖t‖ := by simp
    rw [this, Real.mul_rpow (by positivity) hn.le, one_div, mul_inv, Real.inv_rpow hn.le,
      Real.rpow_neg (by positivity)]
  rw [h.theta_dual ht1, norm_mul, h4]
  calc _ ≤ (2 * N ^ 2 : ℝ) ^ (-(1 / 2) : ℝ) * ‖t‖⁻¹ ^ (1 / 2 : ℝ) *
        (C₂ * Real.exp (-(2 * π * (t.im / (4 * N ^ 2 * ‖t‖ ^ 2))))) := by gcongr
    _ = _ := by ring

end MathlibExt.PartialTheta
