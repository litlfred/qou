import QOU.Transcendental.MathlibExt.PowerStateIntegral.Defs

/-!
# The Taylor coefficients of a Gaussian

One step of `PowerStateIntegral.lean`.

Two derivatives of `e^{αs + βs²}`.

Archimedean step: T3 gauss_jet
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- The Taylor coefficients of `e^{αs + βs²}`. -/
theorem gauss_jet (α β : ℂ) : AnalyticAt ℂ (fun s : ℂ => exp (α * s + β * s ^ 2)) 0 ∧
    deriv (fun s : ℂ => exp (α * s + β * s ^ 2)) 0 = α ∧
    coef2 (fun s : ℂ => exp (α * s + β * s ^ 2)) = α ^ 2 / 2 + β := by
  have d : ∀ s : ℂ, HasDerivAt (fun s : ℂ => exp (α * s + β * s ^ 2))
      (exp (α * s + β * s ^ 2) * (α + β * (2 * s))) s := fun s => by
    have := (((hasDerivAt_id s).const_mul α).fun_add ((hasDerivAt_pow 2 s).const_mul β)).cexp
    simpa using this
  have e : deriv (fun s : ℂ => exp (α * s + β * s ^ 2)) = fun s => exp (α * s + β * s ^ 2) * (α + β * (2 * s)) :=
    funext fun s => (d s).deriv
  have d2 : HasDerivAt (fun s : ℂ => α + β * (2 * s)) (β * 2) 0 := by
    simpa using (((hasDerivAt_id (0 : ℂ)).const_mul 2).const_mul β).const_add α
  refine ⟨AnalyticAt.cexp' ((analyticAt_const.fun_mul analyticAt_id).fun_add
    (analyticAt_const.fun_mul (analyticAt_id.fun_pow 2))), by rw [e]; simp, ?_⟩
  rw [coef2, e, ((d 0).fun_mul d2).deriv]
  simp
  ring

end Complex.Faddeev
