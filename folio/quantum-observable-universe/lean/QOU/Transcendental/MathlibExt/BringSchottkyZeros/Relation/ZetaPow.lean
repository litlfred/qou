import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Relation.FInv

/-!
# The relation under the generators of `Γ₀(5)`: `zeta_pow`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `zeta_pow`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

theorem zeta_pow : cexp (π * I / 4) ^ 4 = -1 := by
  rw [← Complex.exp_nat_mul, show ((4 : ℕ) : ℂ) * (π * I / 4) = π * I by push_cast; ring,
    exp_pi_mul_I]

end

end MathlibExt.BringSchottkyZeros
