import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Zeros.IdentityFour

/-!
# The zeros of the relation: `jInv_rel`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `jInv_rel`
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

/-- The two invariants as rational functions of `u / v`. -/
theorem jInv_rel {τ : ℂ} (h : 0 < τ.im) :
    jInv τ * (thT τ ^ 5 * thT (5 * τ)) = quA (thT (5 * τ)) (thT τ) ^ 3 ∧
    jInv (5 * τ) * (thT (5 * τ) ^ 5 * thT τ) = quB (thT (5 * τ)) (thT τ) ^ 3 := by
  have a := jInv_mul τ h
  have b := jInv_mul (5 * τ) (im_five h)
  have h3 := identity_three h
  constructor
  · linear_combination thT τ * thT (5 * τ) * a + h3
  · linear_combination thT (5 * τ) * thT τ * b + identity_four h

end

end MathlibExt.BringSchottkyZeros
