import QOU.Transcendental.Observations.CoulombFormDomain.ExpIntEq

/-!
# CoulombFormDomain: `expInt_boundary`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 expInt_boundary
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

theorem expInt_boundary {c : ℝ} (hc : 0 < c) : IsBoundaryIntegral c (expInt hc) := isBoundaryIntegral_real hc

end QOU.Transcendental.Observations.CoulombFormDomain
