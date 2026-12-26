import QOU.Transcendental.MathlibExt.CompactSurface.CauchyTransform.CauchyHasFDerivAt

/-!
# The Cauchy transform on the plane: `dzbar_cauchy`

One step towards `dzbar_cauchy`; see `CauchyTransform.lean`.

Archimedean step: T3 dzbar_cauchy
-/

set_option autoImplicit false
open Complex MeasureTheory Set Filter Topology
open scoped Real

namespace Dolbeault

/-- **`∂̄` of the Cauchy transform.** -/
theorem dzbar_cauchy {g : ℂ → ℂ} (hg : ContDiff ℝ 1 g) (hc : HasCompactSupport g) (z : ℂ) :
    dzbar (cauchy g) z = g z := by
  have hG : ContDiff ℝ 1 fun w => g (z - w) := hg.comp (contDiff_const.sub contDiff_id)
  have hGc : HasCompactSupport fun w => g (z - w) :=
    hc.comp_homeomorph (Homeomorph.subLeft z)
  have hP := integral_dzbar_mul_inv hG hGc
  have hd : ∀ w v, fderiv ℝ (fun w => g (z - w)) w v = -fderiv ℝ g (z - w) v := fun w v => by
    have h1 : HasFDerivAt (fun w => z - w) (-ContinuousLinearMap.id ℝ ℂ) w := by
      simpa using (hasFDerivAt_id w).const_sub z
    have h2 := ((hg.differentiable one_ne_zero (z - w)).hasFDerivAt.comp w h1).fderiv
    change fderiv ℝ (g ∘ fun w => z - w) w v = _
    rw [h2]; simp
  have hi : ∀ v, Integrable fun w => w⁻¹ * fderiv ℝ g (z - w) v := fun v => by
    have hi := (hc.fderiv ℝ).convolutionExists_right ((ContinuousLinearMap.mul ℝ ℂ).precompR ℂ)
      locallyIntegrable_inv (hg.continuous_fderiv one_ne_zero) z
    exact hi.apply_continuousLinearMap v
  rw [dzbar, (cauchy_hasFDerivAt hg hc z 1).2, (cauchy_hasFDerivAt hg hc z I).2]
  have e : ∀ w, dzbar (fun w => g (z - w)) w * w⁻¹ = -(1 / 2 : ℂ) * (w⁻¹ * fderiv ℝ g (z - w) 1 +
      I * (w⁻¹ * fderiv ℝ g (z - w) I)) := fun w => by
    rw [dzbar, hd, hd]; ring
  simp only [e] at hP
  rw [integral_const_mul, integral_add (hi 1) ((hi I).const_mul I), integral_const_mul,
    sub_zero] at hP
  have hπ : (π : ℂ) ≠ 0 := ofReal_ne_zero.2 Real.pi_ne_zero
  rw [show ((π : ℂ)⁻¹ * (∫ w, w⁻¹ * fderiv ℝ g (z - w) 1) +
    I * ((π : ℂ)⁻¹ * ∫ w, w⁻¹ * fderiv ℝ g (z - w) I)) / 2 = (π : ℂ)⁻¹ * (π * g z) by
      linear_combination -(π : ℂ)⁻¹ * hP, inv_mul_cancel_left₀ hπ]

end Dolbeault
