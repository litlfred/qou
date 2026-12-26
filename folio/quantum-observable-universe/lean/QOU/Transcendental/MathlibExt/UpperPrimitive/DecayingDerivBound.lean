import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingBound
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Complex.Liouville
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# The derivative decays at the same rate, by Cauchy's estimate

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 Decaying.deriv_bound
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

variable {h : ℂ → ℂ}

/-- The derivative decays at the same rate, by Cauchy's estimate. -/
theorem Decaying.deriv_bound (H : Decaying h) (R : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ z : ℂ, |z.re| ≤ R → ε ≤ z.im → ‖deriv h z‖ ≤ C * Real.exp (-z.im) := by
  obtain ⟨C, hC0, hC⟩ := H.bound (R + ε / 2) (half_pos hε)
  refine ⟨C * Real.exp (ε / 2) / (ε / 2), by positivity, fun z hz hi => ?_⟩
  have hs : ∀ w ∈ Metric.closedBall z (ε / 2), |w.re| ≤ R + ε / 2 ∧ z.im - ε / 2 ≤ w.im := by
    intro w hw
    rw [Metric.mem_closedBall, dist_eq] at hw
    have h1 := (abs_re_le_norm (w - z)).trans hw
    have h2 := (abs_im_le_norm (w - z)).trans hw
    rw [sub_re, abs_le] at h1; rw [sub_im, abs_le] at h2; rw [abs_le] at hz ⊢
    exact ⟨⟨by linarith [h1.1, hz.1], by linarith [h1.2, hz.2]⟩, by linarith [h2.1]⟩
  have hsub : Metric.closedBall z (ε / 2) ⊆ {w | 0 < w.im} := fun w hw => by
    have := (hs w hw).2; simp only [mem_setOf_eq]; linarith
  have := norm_deriv_le_of_forall_mem_sphere_norm_le (half_pos hε)
    (C := C * Real.exp (-(z.im - ε / 2)))
    ((H.diff.mono (Metric.closure_ball_subset_closedBall.trans hsub)).diffContOnCl)
    (fun w hw => by
      have hw' := hs w (Metric.sphere_subset_closedBall hw)
      refine (hC w hw'.1 (by linarith [hw'.2])).trans ?_
      gcongr; exact hw'.2)
  refine this.trans (le_of_eq ?_)
  rw [neg_sub, sub_eq_add_neg, Real.exp_add]; ring

end UpperPrimitive
