import QOU.Transcendental.Observations.CoulombRadialIntegralReal
import QOU.Transcendental.Observations.CoulombRadialIntegralReal.Boundary
import QOU.Transcendental.Observations.MomentDeterminacy
import QOU.Observations.CoulombFormAlgebra
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.Analysis.InnerProductSpace.ProdL2

/-!
# CoulombFormDomain: `expPoly_continuous`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 expPoly_continuous
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

/-- `L²(0, ∞)`. -/
abbrev L2 : Type := Lp ℂ 2 (volume.restrict (Ioi (0 : ℝ)))

/-- `e^{−qr} Q(r)`. -/
noncomputable def expPoly (q : ℝ) (Q : ℝ[X]) (r : ℝ) : ℝ := Real.exp (-(q * r)) * Q.eval r

theorem expPoly_continuous (q : ℝ) (Q : ℝ[X]) : Continuous (expPoly q Q) := by
  unfold expPoly; fun_prop

end QOU.Transcendental.Observations.CoulombFormDomain
