import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelConj
import QOU.Transcendental.QCalculus.FigureEightResurgence.StateEqLine
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Analysis.Calculus.Deriv.Star

/-!
# The state integral under complex conjugation

One step of the chain in `FigureEightResurgence.lean`.

On the line `Re w = h` conjugation reverses the line. Both sides are entire in `ζ`.

Archimedean step: T3 state_conj
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **Conjugation of the state integral for real `b`.** -/
theorem state_conj {G : ℂ → ℂ → ℂ} (hG : IsState G) {b : ℝ} (hb : 0 < b) (ζ : ℂ) :
    (starRingEnd ℂ) (nrm b * G ζ b) = nrm b * G (-(starRingEnd ℂ) ζ) b := by
  have hbc : 0 < (b : ℂ).re := by simpa using hb
  have hbi : 0 < b⁻¹ := inv_pos.2 hb
  have Q : ((b : ℂ) + (b : ℂ)⁻¹).re = b + b⁻¹ := by rw [← ofReal_inv, add_re, ofReal_re, ofReal_re]
  have aG : ∀ z, AnalyticAt ℂ (fun z => nrm b * G z b) z := fun z => analyticAt_const.mul
    (AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => G p.1 p.2) (f := fun z : ℂ => (z, (b : ℂ))) (hG.ana _ _ hbc)
      (analyticAt_id.prod analyticAt_const))
  have dG : Differentiable ℂ fun z => nrm b * G z b := fun z => (aG z).differentiableAt
  have d2 : Differentiable ℂ fun z => (starRingEnd ℂ) (nrm b * G (-(starRingEnd ℂ) z) b) := by
    have e : (fun z => (starRingEnd ℂ) (nrm b * G (-(starRingEnd ℂ) z) b)) =
        (starRingEnd ℂ) ∘ (fun z => nrm b * G (-z) b) ∘ (starRingEnd ℂ) := rfl
    rw [e]
    intro z
    have h : DifferentiableAt ℂ (fun z => nrm b * G (-z) b) ((starRingEnd ℂ) z) :=
      (dG (-(starRingEnd ℂ) z)).comp ((starRingEnd ℂ) z) (f := fun z : ℂ => -z) differentiableAt_id.neg
    simpa using h.conj_conj
  have near : (fun z => (starRingEnd ℂ) (nrm b * G (-(starRingEnd ℂ) z) b)) =ᶠ[𝓝 0] fun z => nrm b * G z b := by
    have h0 : 0 < (b + b⁻¹) / 4 := by positivity
    filter_upwards [Metric.ball_mem_nhds (0 : ℂ) h0] with z hz
    rw [mem_ball_zero_iff] at hz
    have hz' : |z.re| < (b + b⁻¹) / 2 - (b + b⁻¹) / 4 := by linarith [abs_re_le_norm z]
    have hz2 : |(-(starRingEnd ℂ) z).re| < (b + b⁻¹) / 2 - (b + b⁻¹) / 4 := by rwa [neg_re, conj_re, abs_neg]
    rw [state_eq_line hG hbc h0 (by rwa [Q]), state_eq_line hG hbc h0 (by rwa [Q]),
      Complex.Faddeev.lineState, Complex.Faddeev.lineState, ← integral_const_mul, ← integral_const_mul,
      ← integral_conj, ← integral_neg_eq_self]
    refine integral_congr_ae (Eventually.of_forall fun y => ?_)
    have fac : ∀ z w : ℂ, nrm b * Complex.Faddeev.stateKernel b z w =
        nrm b * Complex.Faddeev.stateKernel b 0 w * exp (2 * Real.pi * I * z * w) := fun z w => by
      simp only [Complex.Faddeev.stateKernel, mul_zero, zero_mul, exp_zero, mul_one]; ring
    have cw : (starRingEnd ℂ) (((b + b⁻¹) / 4 : ℝ) + ((-y : ℝ) : ℂ) * I) = ((b + b⁻¹) / 4 : ℝ) + y * I := by
      simp only [map_add, map_mul, conj_ofReal, conj_I]; push_cast; ring
    simp only
    rw [fac, fac z, map_mul, kernel_conj hb (by simpa using h0) (by simp only [add_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero]; linarith), cw, ← exp_conj]
    congr 2
    simp only [map_mul, map_neg, conj_conj, cw, conj_ofReal, conj_I, map_ofNat]
    ring
  have key := AnalyticOnNhd.eq_of_eventuallyEq (fun z _ => d2.analyticAt z) (fun z _ => aG z) near
  have := congrFun key (-(starRingEnd ℂ) ζ)
  simp only [map_neg, conj_conj, neg_neg] at this
  exact this

end QOU.QCalculus.FigureEightResurgence
