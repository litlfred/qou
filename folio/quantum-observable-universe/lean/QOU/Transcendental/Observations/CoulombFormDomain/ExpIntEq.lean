import QOU.Transcendental.Observations.CoulombFormDomain.ExpL2Smul

/-!
# CoulombFormDomain: `expInt_eq`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 expInt_eq
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

/-- `∫₀^∞ e^{−cr} Q(r) dr`. -/
noncomputable def expInt {c : ℝ} (hc : 0 < c) : ℝ[X] →+ ℝ := radialReal (a := 0) (by norm_num) hc

theorem expInt_eq {c : ℝ} (hc : 0 < c) (Q : ℝ[X]) : expInt hc Q = ∫ r in Ioi 0, expPoly c Q r := by
  simp [expInt, radialReal, expPoly]

end QOU.Transcendental.Observations.CoulombFormDomain
