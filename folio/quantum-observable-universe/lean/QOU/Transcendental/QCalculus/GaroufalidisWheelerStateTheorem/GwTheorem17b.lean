import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.StateEqResidueSeries
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem.ExtensionSelfNeZero

/-!
# `GaroufalidisWheelerStateTheorem`, step 6 of 7: `gwTheorem17b`

One archimedean step per module; the overview is in `GaroufalidisWheelerStateTheorem.lean`.

Archimedean step: T2 gwTheorem17b
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

/-- **Garoufalidis–Wheeler, Theorem 1.7(b).** -/
theorem gwTheorem17b : GWTheorem17b := by
  obtain ⟨G, ha, hG⟩ := exists_state_extension
  have ei : ∀ x, e (-x) = (e x)⁻¹ := fun x => by unfold e; rw [← exp_neg]; congr 1; ring
  refine GWTheorem17b_of_extension
    (J := fun z τ => (e z)⁻¹ * (e (z / τ))⁻¹ * (kap (sqrtBranch τ))⁻¹ *
      G (z / sqrtBranch τ) (sqrtBranch τ)) (fun z τ hτ hz => ?_) (fun z τ hτ => ?_)
  · beta_reduce
    have hs : τ ∈ slitPlane := Or.inr hτ.ne'
    have hr := sqrtBranch_re_pos hs
    have hm := sqrtBranch_mul_self τ
    generalize sqrtBranch τ = b at hr hm ⊢
    have hb0 : b ≠ 0 := by rintro rfl; simp at hr
    have him : 0 < b.im := by
      rw [← hm, mul_im] at hτ
      by_contra hc
      push_neg at hc
      nlinarith [mul_nonneg hr.le (neg_nonneg.2 hc)]
    have hk : kap b ≠ 0 :=
      div_ne_zero (mul_ne_zero I_ne_zero (pow_ne_zero 2 (extension_self_ne_zero hr))) hb0
    have hτb : b ^ 2 = τ := by rw [sq, hm]
    have z1 : z / b * b = z := div_mul_cancel₀ z hb0
    have z2 : z / b / b = z / τ := by rw [div_div, hm]
    rw [state_eq_residueSeries ha hG hr him, residueSeries, state_pole hr him, z1, z2, hτb, ei, ei,
      bilinearJ_eq hτ hz]
    field_simp
  · have hr := sqrtBranch_re_pos hτ
    have h0 : τ ≠ 0 := slitPlane_ne_zero hτ
    have aτ : AnalyticAt ℂ (fun p : ℂ × ℂ => p.2) (z, τ) := analyticAt_snd
    have az : AnalyticAt ℂ (fun p : ℂ × ℂ => p.1) (z, τ) := analyticAt_fst
    have as : AnalyticAt ℂ (fun p : ℂ × ℂ => sqrtBranch p.2) (z, τ) :=
      aτ.cpow analyticAt_const hτ
    have hb0 : sqrtBranch τ ≠ 0 := by
      intro h; rw [h] at hr; simp at hr
    have ae : ∀ {f : ℂ × ℂ → ℂ}, AnalyticAt ℂ f (z, τ) →
        AnalyticAt ℂ (fun p => (e (f p))⁻¹) (z, τ) := fun {f} hf => by
      refine AnalyticAt.inv ?_ (e_ne_zero _)
      unfold e
      exact (analyticAt_const.mul hf).cexp
    have hbi : 0 < (sqrtBranch τ)⁻¹.re := by
      rw [inv_re]; have := normSq_pos.2 hb0; positivity
    have aE : AnalyticAt ℂ (fun p : ℂ × ℂ => extension (sqrtBranch p.2) (sqrtBranch p.2)) (z, τ) :=
      AnalyticAt.comp' (g := fun p : ℂ × ℂ => extension p.2 p.1)
        (f := fun p : ℂ × ℂ => (sqrtBranch p.2, sqrtBranch p.2))
        (analyticAt_extension hr (not_pole hr (by linarith) (by linarith) hr.ne')) (as.prod as)
    have ak : AnalyticAt ℂ (fun p : ℂ × ℂ => (kap (sqrtBranch p.2))⁻¹) (z, τ) := by
      refine AnalyticAt.inv ((analyticAt_const.mul (aE.pow 2)).div as hb0) ?_
      exact div_ne_zero (mul_ne_zero I_ne_zero (pow_ne_zero 2 (extension_self_ne_zero hr))) hb0
    have aG : AnalyticAt ℂ (fun p : ℂ × ℂ => G (p.1 / sqrtBranch p.2) (sqrtBranch p.2)) (z, τ) :=
      AnalyticAt.comp' (g := fun p : ℂ × ℂ => G p.1 p.2)
        (f := fun p : ℂ × ℂ => (p.1 / sqrtBranch p.2, sqrtBranch p.2)) (ha _ _ hr)
        ((az.div as hb0).prod as)
    exact (((ae az).mul (ae (az.div aτ h0))).mul ak).mul aG

end QOU.QCalculus.GaroufalidisWheelerFigureEight
