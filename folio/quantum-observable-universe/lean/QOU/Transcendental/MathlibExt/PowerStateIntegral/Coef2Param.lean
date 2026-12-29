import QOU.Transcendental.MathlibExt.PowerStateIntegral.Defs
import Mathlib.Analysis.Calculus.FDeriv.Analytic

/-!
# The Taylor coefficients depend analytically on a parameter

One step of `PowerStateIntegral.lean`.

A partial derivative is the full derivative applied to a vector.

Archimedean step: T3 coef2_param
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- If `F(b, s)` is analytic at `(b₀, 0)`, then its value, its derivative and its coefficient of `s²` at `s = 0` are
analytic in `b`. -/
theorem coef2_param {F : ℂ → ℂ → ℂ} {b₀ : ℂ} (hF : AnalyticAt ℂ (fun p : ℂ × ℂ => F p.1 p.2) (b₀, 0)) :
    AnalyticAt ℂ (fun b => F b 0) b₀ ∧ AnalyticAt ℂ (fun b => deriv (F b) 0) b₀ ∧
      AnalyticAt ℂ (fun b => coef2 (F b)) b₀ := by
  have cur : ∀ {G : ℂ → ℂ → ℂ}, AnalyticAt ℂ (fun p : ℂ × ℂ => G p.1 p.2) (b₀, 0) →
      AnalyticAt ℂ (fun b => G b 0) b₀ := fun h =>
    AnalyticAt.fun_comp (f := fun b : ℂ => (b, (0 : ℂ))) h (analyticAt_id.prod analyticAt_const)
  have der : ∀ {G : ℂ → ℂ → ℂ}, AnalyticAt ℂ (fun p : ℂ × ℂ => G p.1 p.2) (b₀, 0) →
      AnalyticAt ℂ (fun p : ℂ × ℂ => deriv (G p.1) p.2) (b₀, 0) := by
    intro G h
    have h1 : AnalyticAt ℂ (fun p : ℂ × ℂ => fderiv ℂ (fun p : ℂ × ℂ => G p.1 p.2) p (0, 1)) (b₀, 0) :=
      AnalyticAt.fun_comp ((ContinuousLinearMap.apply ℂ ℂ ((0 : ℂ), (1 : ℂ))).analyticAt _) h.fderiv
    refine h1.congr ?_
    filter_upwards [h.eventually_analyticAt] with p hp
    have h2 : HasDerivAt (fun s : ℂ => (p.1, s)) ((0 : ℂ), (1 : ℂ)) p.2 :=
      (hasDerivAt_const _ _).prodMk (hasDerivAt_id _)
    exact ((hp.differentiableAt.hasFDerivAt.comp_hasDerivAt p.2 h2).deriv).symm
  have h1 := der hF
  have h2 := der (G := fun b s => deriv (F b) s) h1
  exact ⟨cur hF, cur (G := fun b s => deriv (F b) s) h1,
    by simpa only [coef2, div_eq_mul_inv] using (cur (G := fun b s => deriv (deriv (F b)) s) h2).fun_mul analyticAt_const⟩

end Complex.Faddeev
