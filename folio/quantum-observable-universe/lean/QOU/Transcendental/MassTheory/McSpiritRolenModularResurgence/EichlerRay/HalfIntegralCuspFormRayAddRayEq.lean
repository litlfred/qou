import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.EichlerRay.HalfIntegralCuspFormEichlerEq

/-!
# `HalfIntegralCuspForm.ray_add_ray_eq`

A step of `EichlerRay`.

Archimedean step: T2 HalfIntegralCuspForm.ray_add_ray_eq
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum Asymptotics
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- **The Eichler integral is the mean of two ray integrals**, up to the constant. -/
theorem HalfIntegralCuspForm.ray_add_ray_eq {x : ℝ} (hG : RayDecay (F.at x)) {w : ℂ} (hw : 0 < w.im)
    {b₁ b₂ : ℝ} (h1 : 0 < b₁) (h2 : b₁ < w.arg) (h3 : w.arg < b₂) (h4 : b₂ < π) :
    ray (F.at x) ((m : ℝ) - 3 / 2 + 1) ((m : ℝ) - 3 / 2) b₁ w +
      ray (F.at x) ((m : ℝ) - 3 / 2 + 1) ((m : ℝ) - 3 / 2) b₂ w =
        medConst ((m : ℝ) - 3 / 2) * F.eichler (x + w) := by
  rw [ray_add_ray_qseries hG (F.qCoeff_tw x) (F.hasSum_tw x) (cos_half_odd m) hw h1 h2 h3 h4,
    F.eichler_eq]

end QOU.MassTheory.McSpiritRolenModularResurgence
