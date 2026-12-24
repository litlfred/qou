import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import QOU.Transcendental.MassTheory.AmplitudeVarianceReal.Integrable

/-!
# `AmplitudeVarianceReal`: `moment_step`

One step of the chain whose overview is in `AmplitudeVarianceReal.lean`.

Archimedean step: T3 moment_step
-/

set_option autoImplicit false

namespace QOU.Archimedean.AmplitudeVarianceReal

open MeasureTheory Real

/-- The unnormalised even moment `∫ a²ᵏ e^{−S(a)} da`. -/
noncomputable def rawMoment (T u v : ℝ) (k : ℕ) : ℝ := ∫ a : ℝ, a ^ (2 * k) * exp (-action T u v a)

/-- **The moment equations hold for the integral.** Integration by parts of `a²ᵏ⁺¹ e^{−S}`. -/
theorem moment_step {T u v : ℝ} (hT : 0 < T) (hu : 0 ≤ u) (hv : 0 ≤ v) (k : ℕ) :
    T * rawMoment T u v (k + 1) = (1 + 2 * k) * rawMoment T u v k
      - u * rawMoment T u v (k + 2) - v * rawMoment T u v (k + 3) := by
  have hi := integrable_moment hT hu hv
  have hd : ∀ a : ℝ, HasDerivAt (fun a => a ^ (2 * k + 1) * exp (-action T u v a))
      ((1 + 2 * k) * (a ^ (2 * k) * exp (-action T u v a))
        - T * (a ^ (2 * (k + 1)) * exp (-action T u v a))
        - u * (a ^ (2 * (k + 2)) * exp (-action T u v a))
        - v * (a ^ (2 * (k + 3)) * exp (-action T u v a))) a := by
    intro a
    have hS : HasDerivAt (action T u v) (T * a + u * a ^ 3 + v * a ^ 5) a := by
      have h := (((hasDerivAt_pow 2 a).const_mul (T / 2)).add
        ((hasDerivAt_pow 4 a).const_mul (u / 4))).add ((hasDerivAt_pow 6 a).const_mul (v / 6))
      refine h.congr_deriv ?_
      norm_num
      ring
    refine ((hasDerivAt_pow (2 * k + 1) a).mul hS.neg.exp).congr_deriv ?_
    simp only [Nat.add_sub_cancel, Pi.neg_apply]
    push_cast
    ring
  have h₀ := (hi (2 * k)).const_mul (1 + 2 * (k : ℝ))
  have h₁ := (hi (2 * (k + 1))).const_mul T
  have h₂ := (hi (2 * (k + 2))).const_mul u
  have h₃ := (hi (2 * (k + 3))).const_mul v
  have h := integral_eq_zero_of_hasDerivAt_of_integrable hd (((h₀.sub h₁).sub h₂).sub h₃)
    (hi (2 * k + 1))
  have h₀₁ := h₀.sub h₁
  have h₀₂ := h₀₁.sub h₂
  simp only [Pi.sub_def] at h₀₁ h₀₂
  rw [integral_sub h₀₂ h₃, integral_sub h₀₁ h₂, integral_sub h₀ h₁,
    integral_const_mul, integral_const_mul, integral_const_mul, integral_const_mul] at h
  unfold rawMoment
  linarith

end QOU.Archimedean.AmplitudeVarianceReal
