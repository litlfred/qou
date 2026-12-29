import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Identities.IdentityOne
import QOU.Transcendental.MathlibExt.BringPeriodUnique

/-!
# The zeros of the relation: `thT_ne`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `thT_ne`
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

theorem thT_ne {τ : ℂ} (h : 0 < τ.im) : thT τ ≠ 0 :=
  pow_ne_zero 2 (mul_ne_zero (mul_ne_zero (theta_ne h).2.1 (theta_ne h).2.2) (theta_ne h).1)

end

end MathlibExt.BringSchottkyZeros
