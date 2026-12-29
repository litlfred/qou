import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.NormPerInvLe

/-!
# `G₄` and `G₆` in theta nullvalues: `summable_norm_rpow`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `summable_norm_rpow`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)
open Filter Topology Set Asymptotics EisensteinSeries
open scoped Real

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

theorem summable_norm_rpow {k : ℕ} (hk : 3 ≤ k) :
    Summable fun v : Fin 2 → ℤ => ‖v‖ ^ (-(k : ℝ)) :=
  summable_one_div_norm_rpow (by exact_mod_cast hk)

end

end MathlibExt.ModularInvariantOrbits
