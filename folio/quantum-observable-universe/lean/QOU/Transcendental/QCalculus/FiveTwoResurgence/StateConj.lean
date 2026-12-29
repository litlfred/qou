import QOU.Transcendental.QCalculus.FiveTwoResurgence.Defs
import QOU.Transcendental.QCalculus.FiveTwoConnection.MirrorConj
import QOU.Transcendental.MathlibExt.PowerStateExtension.IsPowerEq
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Analysis.Calculus.Deriv.Star
import Mathlib.Analysis.Complex.CauchyIntegral

/-!
# Complex conjugation

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 state_conj
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

/-- **For real `b` the integrals of `5₂` and of its mirror image are complex conjugate**, for all `ζ`. -/
theorem state_conj {A D : ℕ} (hAD : A + D = 3) (hA : A ≠ 0) (hD : D ≠ 0) {G G' : ℂ → ℂ → ℂ} (hG : IsPower A D G)
    (hG' : IsPower D A G') {b : ℝ} (hb : 0 < b) (hb1 : b < 1) (ζ : ℂ) :
    (starRingEnd ℂ) (G ζ b) = nrm b ^ 3 * G' (-(starRingEnd ℂ) ζ) b := by
  have A1 : (0 : ℝ) < A := by exact_mod_cast Nat.pos_of_ne_zero hA
  have D1 : (0 : ℝ) < D := by exact_mod_cast Nat.pos_of_ne_zero hD
  have hbc : 0 < (b : ℂ).re := by simpa using hb
  have hbn : ‖(b : ℂ)‖ < 1 := by rwa [norm_real, Real.norm_of_nonneg hb.le]
  have hbi : 0 < b⁻¹ := inv_pos.2 hb
  have Q : ((b : ℂ) + (b : ℂ)⁻¹).re = b + b⁻¹ := by rw [← ofReal_inv, add_re, ofReal_re, ofReal_re]
  have ana : ∀ {A D : ℕ} {G : ℂ → ℂ → ℂ}, IsPower A D G → ∀ z, AnalyticAt ℂ (fun z => G z b) z := fun hG z =>
    AnalyticAt.fun_comp (f := fun z : ℂ => (z, (b : ℂ))) (hG.ana _ _ hbc hbn) (analyticAt_id.prod analyticAt_const)
  have d2 : Differentiable ℂ fun z => (starRingEnd ℂ) (nrm b ^ 3 * G' (-(starRingEnd ℂ) z) b) := by
    have e : (fun z => (starRingEnd ℂ) (nrm b ^ 3 * G' (-(starRingEnd ℂ) z) b)) =
        (starRingEnd ℂ) ∘ (fun z => nrm b ^ 3 * G' (-z) b) ∘ (starRingEnd ℂ) := rfl
    rw [e]
    intro z
    have h : DifferentiableAt ℂ (fun z => nrm b ^ 3 * G' (-z) b) ((starRingEnd ℂ) z) :=
      ((ana hG' (-(starRingEnd ℂ) z)).differentiableAt.comp ((starRingEnd ℂ) z) (f := fun z : ℂ => -z)
        differentiableAt_id.neg).const_mul _
    simpa using h.conj_conj
  have near : (fun z => (starRingEnd ℂ) (nrm b ^ 3 * G' (-(starRingEnd ℂ) z) b)) =ᶠ[𝓝 0] fun z => G z b := by
    have h0 : 0 < (b + b⁻¹) / 4 := by positivity
    filter_upwards [Metric.ball_mem_nhds (0 : ℂ) (lt_min (mul_pos A1 h0) (mul_pos D1 h0))] with z hz
    rw [mem_ball_zero_iff, lt_min_iff] at hz
    have a := abs_le.1 (abs_re_le_norm z)
    have s : InStrip A D ((b + b⁻¹) / 4) b z := ⟨by rw [Q]; linarith [hz.1], by rw [Q]; linarith [hz.2]⟩
    have s' : InStrip D A ((b + b⁻¹) / 4) b (-(starRingEnd ℂ) z) :=
      ⟨by rw [Q, neg_re, conj_re]; linarith [hz.2], by rw [Q, neg_re, conj_re]; linarith [hz.1]⟩
    beta_reduce
    rw [isPower_eq hG' hbc hbn h0 s', ← FiveTwoConnection.mirror_conj hAD hb h0 (by linarith), conj_conj,
      isPower_eq hG hbc hbn h0 s]
  have key := AnalyticOnNhd.eq_of_eventuallyEq (fun z _ => d2.analyticAt z) (fun z _ => ana hG z) near
  rw [← congrFun key ζ, conj_conj]

end QOU.QCalculus.FiveTwoResurgence
