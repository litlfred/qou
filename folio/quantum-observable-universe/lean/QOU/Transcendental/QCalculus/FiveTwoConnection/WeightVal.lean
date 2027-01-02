import QOU.Transcendental.MathlibExt.PowerStateIntegral.LambertDefs
import QOU.Transcendental.MathlibExt.PowerStateIntegral.SeriesDefs

/-!
# The three weights, as functions

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex.Faddeev

/-- The values of the three weights `1`, `w = ν − 3 ∑_{j > n} qʲ/(1 − qʲ)` and
`(w² − w)/2 − (3/2) ∑_{j > n} qʲ/(1 − qʲ)²`. -/
noncomputable def weightVal (κ : ℂ) (k n ν : ℕ) : ℂ :=
  match k with
  | 0 => 1
  | 1 => ν - 3 * (lamOneInf κ - lamOne κ n)
  | _ => ((ν - 3 * (lamOneInf κ - lamOne κ n)) ^ 2 - (ν - 3 * (lamOneInf κ - lamOne κ n)) -
      3 * (lamTwoInf κ - lamTwo κ n)) / 2

end QOU.QCalculus.FiveTwoConnection
