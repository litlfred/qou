import QOU.Transcendental.Observations.CoulombFormDomain
import QOU.Transcendental.Observations.CoulombDipoleResolvent.DecayBound
import QOU.Transcendental.Observations.CoulombDipoleResolvent.MomentDeriv
import QOU.Transcendental.Observations.CoulombDipoleResolvent.MomentRelation
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.SpecialFunctions.PolynomialExp

/-!
# DipoleWeakResolvent: `hasDerivAt_expPoly`

One archimedean statement of `QOU.Transcendental.Observations.DipoleWeakResolvent`.

Archimedean step: T2 hasDerivAt_expPoly
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.DipoleWeakResolvent

open MeasureTheory Set Polynomial Filter Topology
open QOU.Observations.CoulombDipoleResolvent
open QOU.Transcendental.Observations.CoulombFormDomain

theorem hasDerivAt_expPoly (q : ℝ) (Q : ℝ[X]) (r : ℝ) :
    HasDerivAt (expPoly q Q) (expPoly q (derivative Q - C q * Q) r) r := by
  have h1 : HasDerivAt (fun r : ℝ => Real.exp (-(q * r))) (Real.exp (-(q * r)) * -(q * 1)) r :=
    ((hasDerivAt_id r).const_mul q).neg.exp
  refine (h1.mul (Q.hasDerivAt r)).congr_deriv ?_
  simp only [expPoly, eval_sub, eval_mul, eval_C]; ring

end QOU.Transcendental.Observations.DipoleWeakResolvent
