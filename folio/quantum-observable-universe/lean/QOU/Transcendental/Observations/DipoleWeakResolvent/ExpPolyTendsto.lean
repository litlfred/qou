import QOU.Transcendental.Observations.DipoleWeakResolvent.HasDerivAtExpPoly

/-!
# DipoleWeakResolvent: `expPoly_tendsto`

One archimedean statement of `QOU.Transcendental.Observations.DipoleWeakResolvent`.

Archimedean step: T2 expPoly_tendsto
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.DipoleWeakResolvent

open MeasureTheory Set Polynomial Filter Topology
open QOU.Observations.CoulombDipoleResolvent
open QOU.Transcendental.Observations.CoulombFormDomain

theorem expPoly_tendsto {q : ℝ} (hq : 0 < q) (Q : ℝ[X]) :
    Tendsto (expPoly q Q) atTop (𝓝 0) := by
  have h := (Polynomial.tendsto_div_exp_atTop (Q.comp (C q⁻¹ * X))).comp
    (tendsto_id.const_mul_atTop hq)
  refine h.congr fun r => ?_
  simp only [Function.comp, id, eval_comp, eval_mul, eval_C, eval_X, expPoly, Real.exp_neg]
  rw [inv_mul_cancel_left₀ hq.ne', div_eq_mul_inv, mul_comm]

end QOU.Transcendental.Observations.DipoleWeakResolvent
