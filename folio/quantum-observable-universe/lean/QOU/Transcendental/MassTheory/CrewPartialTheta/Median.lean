import QOU.Transcendental.MassTheory.CrewPartialTheta.Median.EvenPeriodicIsBorelResummation

/-!
# Resurgence of partial theta series: the median sum is the partial theta series

A step of `Theorem12`.

Archimedean step: T2 EvenPeriodic.isMedianResummation
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- **The median resummation of the asymptotic series is the partial theta series.** -/
theorem EvenPeriodic.isMedianResummation (h : EvenPeriodic N g) {b : ℕ} (hb : 0 < b) {x : ℂ}
    (hx : 0 < x.re) :
    IsMedianResummation (formalSeries N b g) x (partialTheta g (toUpper b x)) := by
  set w := toUpper b x with hw
  have harg := toUpper_arg hb hx
  have hwi := toUpper_im_pos hb hx
  have hd : 0 < π / 2 - |x.arg| := by linarith [abs_arg_lt_pi_div_two_iff.2 (Or.inl hx)]
  set d := π / 2 - |x.arg| with hdd
  have h3 := neg_abs_le x.arg
  have h4 := le_abs_self x.arg
  have hsm : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ε ∈ Ioo 0 (d / 2) := Ioo_mem_nhdsGT (by linarith)
  set b₁ := w.arg - d / 2 with hb1
  set b₂ := w.arg + d / 2 with hb2
  have hr : ∀ ε ∈ Ioo 0 (d / 2), ray (theta g) (-1 / 2) (-3 / 2) (w.arg - ε) w =
      ray (theta g) (-1 / 2) (-3 / 2) b₁ w := fun ε hε =>
    (ray_eq h.rayDecay _ _ (by rw [hb1, harg]; linarith) (by rw [hb1]; linarith [hε.2])
      (by rw [harg]; linarith [hε.1]) hwi (Or.inl (by linarith [hε.1]))).symm
  have hl : ∀ ε ∈ Ioo 0 (d / 2), ray (theta g) (-1 / 2) (-3 / 2) (w.arg - -ε) w =
      ray (theta g) (-1 / 2) (-3 / 2) b₂ w := fun ε hε =>
    ray_eq h.rayDecay _ _ (by rw [harg]; linarith [hε.1]) (by rw [hb2]; linarith [hε.2])
      (by rw [hb2, harg]; linarith) hwi (Or.inr (by linarith [hε.1]))
  refine ⟨2 / medConst (-3 / 2) * ray (theta g) (-1 / 2) (-3 / 2) b₁ w,
    2 / medConst (-3 / 2) * ray (theta g) (-1 / 2) (-3 / 2) b₂ w, hsm.mono fun ε hε => ?_,
    hsm.mono fun ε hε => ?_, ?_⟩
  · rw [← hr ε hε]
    exact h.isBorelResummation hb hx hε.1.ne' (by rw [abs_of_pos hε.1]; linarith [hε.2])
  · rw [← hl ε hε]
    exact h.isBorelResummation hb hx (neg_ne_zero.2 hε.1.ne')
      (by rw [abs_neg, abs_of_pos hε.1]; linarith [hε.2])
  · have hc : Real.cos (π * (-3 / 2)) = 0 := by
      have := QOU.MassTheory.McSpiritRolenModularResurgence.cos_half_odd 0
      convert this using 2; norm_num
    have h5 := ray_add_ray_qseries h.rayDecay h.qCoeff (fun t ht => hasSum_theta_sq h.qCoeff ht) hc
        hwi
      (b₁ := b₁) (b₂ := b₂) (by rw [hb1, harg]; linarith) (by rw [hb1]; linarith)
      (by rw [hb2]; linarith) (by rw [hb2, harg]; linarith)
    rw [show (-3 / 2 + 1 : ℝ) = -1 / 2 by norm_num] at h5
    have h6 := medConst_ne'
    rw [← hw] at h5
    rw [← mul_add, h5, partialTheta]
    generalize medConst (-3 / 2) = m at h6 ⊢
    field_simp

end MathlibExt.PartialTheta
