import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Zeros.FEqZeroIff

/-!
# The zeros of the relation: `jInv_mul`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `jInv_mul`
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

theorem jInv_mul (τ : ℂ) (h : 0 < τ.im) : jInv τ * thT τ ^ 4 = 32 * thE τ ^ 3 := by
  have h0 := thD_ne h
  rw [thT_pow, jInv]
  exact div_mul_cancel₀ _ h0

end

end MathlibExt.BringSchottkyZeros
