import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Existence.ParSqIsBigO

/-!
# The relation has a zero: `thT_five_isBigO`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `thT_five_isBigO`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics BringSchottkyRelation
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.IntegralMobius
  MathlibExt.BringSchottkyPolynomial MathlibExt.BringSchottkyCoefficients
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

theorem thT_five_isBigO : (fun τ => thT (5 * τ)) =O[comap Complex.im atTop]
    fun τ => par 4 τ ^ 10 :=
  evl_isBigO (f := su) dvd_sU fun _ hτ => (ev_su hτ).1.symm

end

end MathlibExt.BringSchottkyZeros
