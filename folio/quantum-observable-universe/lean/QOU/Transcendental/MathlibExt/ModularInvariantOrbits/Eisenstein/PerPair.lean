import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.PerApply

/-!
# `G₄` and `G₆` in theta nullvalues: `per_pair`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `per_pair`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)
open Filter Topology Set Asymptotics EisensteinSeries
open scoped Real

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

theorem per_pair (τ : ℂ) (a b : ℤ) : per τ ![a, b] = a * τ + b := rfl

end

end MathlibExt.ModularInvariantOrbits
