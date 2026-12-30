import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Zeros.ThTNe

/-!
# The zeros of the relation: `thT_pow`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `thT_pow`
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

theorem thT_pow (τ : ℂ) : thT τ ^ 4 = thD τ := by rw [thT, thD]; ring

end

end MathlibExt.BringSchottkyZeros
