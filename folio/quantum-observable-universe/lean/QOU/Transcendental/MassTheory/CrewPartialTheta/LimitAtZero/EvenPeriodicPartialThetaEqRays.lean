import QOU.Transcendental.MassTheory.CrewPartialTheta.LimitAtZero.SectorArg

/-!
# `EvenPeriodic.partialTheta_eq_rays`

A step of `LimitAtZero`.

Archimedean step: T2 EvenPeriodic.partialTheta_eq_rays
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem EvenPeriodic.partialTheta_eq_rays (h : EvenPeriodic N g) {w : ℂ} (hw : 0 < w.im) {b₁ b₂ : ℝ}
    (h1 : 0 < b₁) (h2 : b₁ < w.arg) (h3 : w.arg < b₂) (h4 : b₂ < π) :
    partialTheta g w = (medConst (-3 / 2))⁻¹ * (ray (theta g) (-1 / 2) (-3 / 2) b₁ w +
      ray (theta g) (-1 / 2) (-3 / 2) b₂ w) := by
  have hc : Real.cos (π * (-3 / 2)) = 0 := by
    have := QOU.MassTheory.McSpiritRolenModularResurgence.cos_half_odd 0
    convert this using 2; norm_num
  have h5 := ray_add_ray_qseries h.rayDecay h.qCoeff (fun t ht => hasSum_theta_sq h.qCoeff ht) hc hw
    h1 h2 h3 h4
  rw [show (-3 / 2 + 1 : ℝ) = -1 / 2 by norm_num] at h5
  rw [h5, partialTheta, inv_mul_cancel_left₀ medConst_ne']

end MathlibExt.PartialTheta
