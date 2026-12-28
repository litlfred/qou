import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Complex.HasPrimitives

/-!
# An entire function without zeros is an exponential

Archimedean step: T3 `exists_exp_eq`. The logarithmic derivative has a primitive, by Morera's
theorem on discs of growing radius.
-/

namespace QOU.QGeometricLanglands.RankOne

open Complex

/-- An entire function without zeros is an exponential. -/
theorem exists_exp_eq {F : ℂ → ℂ} (hF : Differentiable ℂ F) (h0 : ∀ w, F w ≠ 0) :
    ∃ H : ℂ → ℂ, Differentiable ℂ H ∧ ∀ w, exp (H w) = F w := by
  have hd : Differentiable ℂ (deriv F) :=
    (hF.contDiff (n := 2)).differentiable_deriv_two
  have hf : Differentiable ℂ (deriv F / F) := hd.div hF h0
  obtain ⟨P, hP⟩ : ∃ P : ℂ → ℂ, ∀ w, HasDerivAt P ((deriv F / F) w) w :=
    ⟨fun w => wedgeIntegral 0 w (deriv F / F), fun w =>
      hf.differentiableOn.isConservativeOn.hasDerivAt_wedgeIntegral
        (r := ‖w‖ + 1) hf.continuous.continuousOn (by simp)⟩
  have hG : ∀ w, HasDerivAt (fun w => F w * exp (-P w)) 0 w := fun w => by
    have h1 := (hF w).hasDerivAt.mul ((hP w).neg.cexp)
    refine h1.congr_deriv ?_
    have := h0 w
    simp only [Pi.div_apply]
    field_simp
    ring
  have hc : ∀ w, F w * exp (-P w) = F 0 * exp (-P 0) := fun w =>
    is_const_of_deriv_eq_zero (fun w => (hG w).differentiableAt) (fun w => (hG w).deriv) w 0
  refine ⟨fun w => P w + (-P 0 + log (F 0)), fun w => ((hP w).differentiableAt.add_const _),
    fun w => ?_⟩
  rw [exp_add, exp_add, exp_log (h0 0)]
  have h2 := hc w
  rw [exp_neg] at h2
  have := exp_ne_zero (P w)
  field_simp at h2
  linear_combination -h2

end QOU.QGeometricLanglands.RankOne
