import QOU.Transcendental.MathlibExt.PowerStateIntegral.Defs

/-!
# The Taylor coefficients of `(eˣ − 1)/x`

One step of `PowerStateIntegral.lean`.

Differentiate `x f(x) = eˣ − 1` three times.

Archimedean step: T3 dslope_exp_jet
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- The value and the first two Taylor coefficients of `(eˣ − 1)/x`. -/
theorem dslope_exp_jet : AnalyticAt ℂ (dslope exp 0) 0 ∧ dslope exp 0 0 = 1 ∧ deriv (dslope exp 0) 0 = 1 / 2 ∧
    coef2 (dslope exp 0) = 1 / 6 := by
  have ds : Differentiable ℂ (dslope exp 0) := fun x =>
    ((differentiableOn_dslope (univ_mem' fun _ => trivial)).2
      differentiable_exp.differentiableOn).differentiableAt univ_mem
  have ds1 : Differentiable ℂ (deriv (dslope exp 0)) := fun x => (ds.analyticAt x).deriv.differentiableAt
  have ds2 : Differentiable ℂ (deriv (deriv (dslope exp 0))) := fun x => (ds.analyticAt x).deriv.deriv.differentiableAt
  have st : ∀ (f : ℂ → ℂ), Differentiable ℂ f → ∀ x, deriv (fun x => x * f x) x = f x + x * deriv f x := fun f hf x => by
    have := ((hasDerivAt_id x).fun_mul (hf x).hasDerivAt).deriv
    simpa using this
  obtain ⟨f, hf⟩ : ∃ f, f = dslope exp 0 := ⟨_, rfl⟩
  rw [← hf] at ds ds1 ds2 ⊢
  have h0 : (fun u : ℂ => u * f u) = fun u => exp u - 1 := funext fun u => by
    have := sub_smul_dslope exp (0 : ℂ) u
    simpa [hf] using this
  have h1 : (fun u : ℂ => f u + u * deriv f u) = exp := funext fun u => by
    rw [← st f ds u, h0]; simp
  have h2 : (fun u : ℂ => 2 * deriv f u + u * deriv (deriv f) u) = exp := funext fun u => by
    have := congrFun (congrArg deriv h1) u
    rw [deriv_fun_add (ds u) (by fun_prop), st _ ds1, Complex.deriv_exp] at this
    linear_combination this
  have h3 : ∀ u : ℂ, 3 * deriv (deriv f) u + u * deriv (deriv (deriv f)) u = exp u := fun u => by
    have := congrFun (congrArg deriv h2) u
    rw [deriv_fun_add (by fun_prop) (by fun_prop), st _ ds2, Complex.deriv_exp, deriv_const_mul _ (ds1 u)] at this
    linear_combination this
  have a1 := congrFun h1 0
  have a2 := congrFun h2 0
  have a3 := h3 0
  simp only [zero_mul, add_zero, exp_zero] at a1 a2 a3
  exact ⟨ds.analyticAt 0, a1, by linear_combination a2 / 2, by rw [coef2]; linear_combination a3 / 6⟩

end Complex.Faddeev
