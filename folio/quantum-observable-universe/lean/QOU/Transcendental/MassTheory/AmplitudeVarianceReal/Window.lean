import QOU.Transcendental.MassTheory.AmplitudeVarianceReal.MomentStep

/-!
# `AmplitudeVarianceReal`: `variance_window`

One step of the chain whose overview is in `AmplitudeVarianceReal.lean`.

Archimedean step: T3 variance_window
-/

set_option autoImplicit false

namespace QOU.Archimedean.AmplitudeVarianceReal

open MeasureTheory Real

/-- The proposed `α`: the variance of the amplitude under `e^{−S}`. -/
noncomputable def variance (T u v : ℝ) : ℝ := rawMoment T u v 1 / rawMoment T u v 0

/-- **The window follows.** For `T > 0` and `u, v ≥ 0` the variance is positive and `T α ≤ 1`. -/
theorem variance_window {T u v : ℝ} (hT : 0 < T) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    0 < variance T u v ∧ T * variance T u v ≤ 1 := by
  have hn : ∀ k, 0 ≤ rawMoment T u v k := fun k =>
    integral_nonneg fun a => mul_nonneg ((even_two_mul k).pow_nonneg a) (exp_pos _).le
  have h0 : 0 < rawMoment T u v 0 := by
    have h := integral_exp_pos (μ := (volume : Measure ℝ)) (f := fun a => -action T u v a)
      (by simpa using integrable_moment hT hu hv 0)
    simpa [rawMoment] using h
  have h1 : 0 < rawMoment T u v 1 := by
    refine lt_of_le_of_ne (hn 1) fun h => ?_
    have hf : (fun a : ℝ => a ^ (2 * 1) * exp (-action T u v a)) =ᵐ[volume] fun _ => (0 : ℝ) :=
      (integral_eq_zero_iff_of_nonneg
        (fun a => mul_nonneg ((even_two_mul 1).pow_nonneg a) (exp_pos _).le)
        (integrable_moment hT hu hv (2 * 1))).1 h.symm
    have hc : Continuous fun a : ℝ => a ^ (2 * 1) * exp (-action T u v a) := by
      unfold action; fun_prop
    have h2 := congrFun ((hc.ae_eq_iff_eq volume continuous_const).1 hf) 1
    rw [one_pow, one_mul] at h2
    exact (exp_pos _).ne' h2
  have hs := moment_step hT hu hv 0
  norm_num at hs
  refine ⟨div_pos h1 h0, ?_⟩
  rw [variance, ← mul_div_assoc, div_le_one h0]
  nlinarith [mul_nonneg hu (hn 2), mul_nonneg hv (hn 3)]

end QOU.Archimedean.AmplitudeVarianceReal
