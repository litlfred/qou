import QOU.Transcendental.Observations.CoulombFormDomain.FstLApply

/-!
# CoulombFormDomain: `sndL_apply`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 sndL_apply
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

theorem sndL_apply (w : Pair) : sndL w = w.snd := rfl

end QOU.Transcendental.Observations.CoulombFormDomain
