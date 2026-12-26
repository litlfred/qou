import QOU.Transcendental.Observations.CoulombFormDomain.ExpPolyContinuous

/-!
# CoulombFormDomain: `expPoly_mul`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 expPoly_mul
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

theorem expPoly_mul (p q : ℝ) (P Q : ℝ[X]) (r : ℝ) :
    expPoly p P r * expPoly q Q r = expPoly (p + q) (P * Q) r := by
  simp only [expPoly, eval_mul]
  rw [show -((p + q) * r) = -(p * r) + -(q * r) by ring, Real.exp_add]; ring

end QOU.Transcendental.Observations.CoulombFormDomain
