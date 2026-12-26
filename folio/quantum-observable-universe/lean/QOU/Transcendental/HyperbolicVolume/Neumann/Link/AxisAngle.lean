import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisIntegrable
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# A smooth choice of half of the angle around an axis

Outside the first axis of `ℝ³`, a square root of `(y₁ + i y₂) / |y₁ + i y₂|` has near every point a smooth choice, with the logarithmic
derivative `i/2` times the derivative of the angle.

Archimedean step: T3 exists_halfAngle
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Filter Topology

/-- The derivative of the angle around the first axis. -/
noncomputable def angleForm (y : Fin 3 → ℝ) : Fin 3 → ℝ := ![0, -y 2 / axisSq y, y 1 / axisSq y]

/-- The transverse coordinate. -/
noncomputable def axisCoord : (Fin 3 → ℝ) →L[ℝ] ℂ :=
  Complex.ofRealCLM.comp (ContinuousLinearMap.proj 1) + Complex.I • Complex.ofRealCLM.comp (ContinuousLinearMap.proj 2)

theorem axisCoord_apply (y : Fin 3 → ℝ) : axisCoord y = y 1 + Complex.I * y 2 := rfl

theorem norm_axisCoord (y : Fin 3 → ℝ) : ‖axisCoord y‖ = √(axisSq y) := by
  rw [axisCoord_apply, Complex.norm_def, Complex.normSq_apply]
  congr 1; simp [axisSq]; ring

theorem axisCoord_ne {y : Fin 3 → ℝ} (h : axisSq y ≠ 0) : axisCoord y ≠ 0 :=
  norm_pos_iff.1 (by rw [norm_axisCoord]; exact Real.sqrt_pos.2 ((axisSq_nonneg y).lt_of_ne' h))

theorem im_div_axisCoord {y : Fin 3 → ℝ} (k : Fin 3) : (axisCoord (Pi.single k 1) / axisCoord y).im = angleForm y k := by
  have h1 : Complex.normSq (axisCoord y) = axisSq y := by
    rw [axisCoord_apply, Complex.normSq_apply]; simp [axisSq]; ring
  rw [Complex.div_im, h1, axisCoord_apply, axisCoord_apply]
  fin_cases k <;> simp [angleForm]; ring

/-- **A smooth half of the angle.** -/
theorem exists_halfAngle {y₀ : Fin 3 → ℝ} (h0 : axisSq y₀ ≠ 0) {e₀ : Circle} (he : (e₀ : ℂ) ^ 2 * ‖axisCoord y₀‖ = axisCoord y₀) :
    ∃ ε : (Fin 3 → ℝ) → Circle, ε y₀ = e₀ ∧ ∀ᶠ y in 𝓝 y₀, ContDiffAt ℝ 2 (fun y => (ε y : ℂ)) y ∧
      (ε y : ℂ) ^ 2 * ‖axisCoord y‖ = axisCoord y ∧ ∀ k, fderiv ℝ (fun y => (ε y : ℂ)) y (Pi.single k 1) = Complex.I / 2 * angleForm y k * ε y := by
  have hw0 := axisCoord_ne h0
  let L : (Fin 3 → ℝ) → ℂ := fun y => Complex.log (axisCoord y / axisCoord y₀)
  let ε : (Fin 3 → ℝ) → Circle := fun y => e₀ * Circle.exp ((L y).im / 2)
  have hε : ∀ y, (ε y : ℂ) = e₀ * Complex.exp (((L y).im / 2 : ℝ) * Complex.I) := fun y => by
    show ((e₀ * Circle.exp _ : Circle) : ℂ) = _
    rw [Circle.coe_mul, Circle.coe_exp]
  refine ⟨ε, by simp [ε, L, hw0], ?_⟩
  have hc : Continuous axisCoord := axisCoord.continuous
  have h1 : ∀ᶠ y in 𝓝 y₀, axisCoord y / axisCoord y₀ ∈ Complex.slitPlane :=
    (hc.div_const _).continuousAt.preimage_mem_nhds (Complex.isOpen_slitPlane.mem_nhds (by rw [div_self hw0]; exact Complex.one_mem_slitPlane))
  filter_upwards [h1, hc.continuousAt.eventually_ne hw0] with y hy hw
  have hd : ContDiffAt ℝ 2 (fun y => axisCoord y / axisCoord y₀) y := axisCoord.contDiff.contDiffAt.div_const _
  have hL : ContDiffAt ℝ 2 L y := ContDiffAt.comp y (g := Complex.log) ((Complex.contDiffAt_log hy (n := 2)).restrict_scalars ℝ) hd
  have hLd : HasFDerivAt L ((axisCoord y)⁻¹ • axisCoord) y := by
    have h2 : HasFDerivAt (fun y => axisCoord y / axisCoord y₀) ((axisCoord y₀)⁻¹ • axisCoord) y := by
      have := axisCoord.hasFDerivAt (x := y) |>.mul_const (axisCoord y₀)⁻¹
      simpa only [div_eq_mul_inv] using this
    refine (((Complex.hasStrictDerivAt_log hy).hasDerivAt.hasFDerivAt.restrictScalars ℝ).comp y h2).congr_fderiv ?_
    ext v
    simp
    field_simp
  have hLi : HasFDerivAt (fun y => (((L y).im / 2 : ℝ) : ℂ) * Complex.I)
      ((Complex.I / 2) • Complex.ofRealCLM.comp (Complex.imCLM.comp ((axisCoord y)⁻¹ • axisCoord))) y := by
    have h2 := (Complex.ofRealCLM.hasFDerivAt.comp y (Complex.imCLM.hasFDerivAt.comp y hLd)).const_mul (Complex.I / 2)
    refine h2.congr_of_eventuallyEq (Eventually.of_forall fun q => ?_)
    show (((L q).im / 2 : ℝ) : ℂ) * Complex.I = Complex.I / 2 * ((L q).im : ℂ)
    push_cast; ring
  refine ⟨?_, ?_, fun k => ?_⟩
  · simp only [hε]
    exact contDiffAt_const.mul ((((Complex.ofRealCLM.contDiff.contDiffAt.comp y ((Complex.imCLM.contDiff.contDiffAt.comp y hL).div_const 2))).mul
      contDiffAt_const).cexp)
  · have h3 : axisCoord y / axisCoord y₀ = ‖axisCoord y / axisCoord y₀‖ * Complex.exp ((L y).im * Complex.I) := by
      rw [show (L y).im = Complex.arg (axisCoord y / axisCoord y₀) from Complex.log_im _]
      exact (Complex.norm_mul_exp_arg_mul_I _).symm
    have h4 : Complex.exp (((L y).im / 2 : ℝ) * Complex.I) ^ 2 = Complex.exp ((L y).im * Complex.I) := by
      rw [← Complex.exp_nat_mul]; congr 1; push_cast; ring
    have h5 : (‖axisCoord y₀‖ : ℂ) ≠ 0 := by exact_mod_cast (norm_pos_iff.2 hw0).ne'
    rw [hε, mul_pow, h4]
    rw [norm_div, Complex.ofReal_div, div_eq_iff hw0] at h3
    have h6 : (‖axisCoord y‖ : ℂ) / ‖axisCoord y₀‖ * ‖axisCoord y₀‖ = ‖axisCoord y‖ := div_mul_cancel₀ _ h5
    linear_combination -h3 + (‖axisCoord y‖ : ℂ) / ‖axisCoord y₀‖ * Complex.exp ((L y).im * Complex.I) * he -
      (e₀ : ℂ) ^ 2 * Complex.exp ((L y).im * Complex.I) * h6
  · have h3 := (hLi.cexp).const_mul (e₀ : ℂ)
    have h4 : HasFDerivAt (fun y => (ε y : ℂ)) _ y := h3.congr_of_eventuallyEq (Eventually.of_forall hε)
    rw [h4.fderiv, hε, ← im_div_axisCoord]
    simp only [ContinuousLinearMap.smul_apply, ContinuousLinearMap.comp_apply, smul_eq_mul, Complex.imCLM_apply, Complex.ofRealCLM_apply]
    rw [show (axisCoord y)⁻¹ * axisCoord (Pi.single k 1) = axisCoord (Pi.single k 1) / axisCoord y by rw [div_eq_mul_inv, mul_comm]]
    ring

end QOU.HyperbolicVolume.Neumann
