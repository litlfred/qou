import QOU.Transcendental.MathlibExt.PowerStateIntegral.ResSerParam
import QOU.Transcendental.MathlibExt.PowerStateIntegral.Coef2Param
import QOU.Transcendental.MathlibExt.FaddeevStateShift.RegExtensionAnalyticAt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStatePole.StatePole

/-!
# The sum of the residues along a curve

One step of `PowerStateIntegral.lean`.

All factors are analytic in the parameter and in `s`.

Archimedean step: T3 coef2_resFun_analyticAt
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add)

/-- The sum of the residues is analytic along an analytic curve `(b, ζ)`. -/
theorem coef2_resFun_analyticAt {A D : ℕ} (hA : A ≠ 0) (hD : D ≠ 0) {b ζ : ℂ → ℂ} {t₀ : ℂ} (ab : AnalyticAt ℂ b t₀)
    (aζ : AnalyticAt ℂ ζ t₀) (h1 : 0 < (b t₀).re) (h2 : 0 < (b t₀).im) :
    AnalyticAt ℂ (fun t => coef2 (resFun A D (b t) (ζ t))) t₀ := by
  have hb0 : b t₀ ≠ 0 := by intro h; simp [h] at h1
  have hbi : 0 < (b t₀)⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have hq : ‖e (b t₀ ^ 2)‖ < 1 := by
    have : nome (b t₀) = e (b t₀ ^ 2) := by unfold nome e; rw [sq]
    exact this ▸ norm_nome_lt_one h1 h2
  have hq' : ‖e (-1 / b t₀ ^ 2)‖ < 1 := by
    have : dualNome (b t₀) = e (-1 / b t₀ ^ 2) := by unfold dualNome e; congr 1; field_simp
    exact this ▸ norm_dualNome_lt_one h1 h2
  have B : AnalyticAt ℂ (fun p : ℂ × ℂ => b p.1) (t₀, 0) := AnalyticAt.fun_comp (g := b) (f := Prod.fst) ab analyticAt_fst
  have Z : AnalyticAt ℂ (fun p : ℂ × ℂ => ζ p.1) (t₀, 0) := AnalyticAt.fun_comp (g := ζ) (f := Prod.fst) aζ analyticAt_fst
  have S : AnalyticAt ℂ (fun p : ℂ × ℂ => p.2) (t₀, 0) := analyticAt_snd
  have Bi : AnalyticAt ℂ (fun p : ℂ × ℂ => (b p.1)⁻¹) (t₀, 0) := B.fun_inv hb0
  have ex : ∀ {f : ℂ × ℂ → ℂ}, AnalyticAt ℂ f (t₀, 0) → AnalyticAt ℂ (fun p => e (f p)) (t₀, 0) := fun h => by
    unfold e; exact AnalyticAt.cexp' (analyticAt_const.fun_mul h)
  have R : AnalyticAt ℂ (fun p : ℂ × ℂ => regExtension (b p.1) p.2) (t₀, 0) :=
    AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => regExtension p.1 p.2) (f := fun p : ℂ × ℂ => (b p.1, p.2))
      (regExtension_analyticAt h1 (by simpa using h1) (by simpa using hbi)) (B.prod S)
  refine (coef2_param (F := fun t s => resFun A D (b t) (ζ t) s) (b₀ := t₀) ?_).2.2
  unfold resFun powNumer
  refine ((((R.fun_pow _).fun_mul (AnalyticAt.cexp' ?_)).fun_mul (AnalyticAt.cexp' ?_)).fun_mul
    (resSer_comp_analyticAt hD (ex (B.fun_pow 2)) (ex (Z.fun_mul B).fun_neg) (ex (S.fun_mul B).fun_neg) hq
      (by simp [e]))).fun_mul
    (resSer_comp_analyticAt hA (ex (analyticAt_const.fun_div (B.fun_pow 2) (pow_ne_zero 2 hb0)))
      (ex (Z.fun_mul Bi).fun_neg) (ex (S.fun_mul Bi)) hq' (by simp [e]))
  · exact (analyticAt_const.fun_mul (analyticAt_const.fun_mul ((S.fun_pow 2).fun_sub ((B.fun_add Bi).fun_mul S)))).fun_neg
  · exact (analyticAt_const.fun_mul Z).fun_mul S

end Complex.Faddeev
