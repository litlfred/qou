import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.IsFormThE

/-!
# `G₄` and `G₆` in theta nullvalues: `thD_ne`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `thD_ne`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)
open Filter Topology Set Asymptotics EisensteinSeries
open scoped Real

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

theorem thD_ne {τ : ℂ} (h : 0 < τ.im) : thD τ ≠ 0 :=
  pow_ne_zero 8 (mul_ne_zero (mul_ne_zero (theta_ne h).1 (theta_ne h).2.1) (theta_ne h).2.2)

end

end MathlibExt.ModularInvariantOrbits
