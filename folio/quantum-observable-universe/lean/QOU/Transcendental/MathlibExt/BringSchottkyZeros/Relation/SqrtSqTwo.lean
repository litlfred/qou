import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Forms.IsForm5EqZero
import MathlibExt.BringSchottkyPolynomial

/-!
# The relation under the generators of `Γ₀(5)`: `sqrt_sq'`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `sqrt_sq'`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- The three forms of the Schottky relation in the theta nullvalues at `y` and `x`. -/
def F (i : Fin 3) (y x : ℂ) : ℂ := rels i (th3 y) (th4 y) (th2 y) (th3 x) (th4 x) (th2 x)

theorem sqrt_sq' (τ : ℂ) : ((-I * τ) ^ (1 / 2 : ℂ)) ^ 2 = -I * τ := by
  rw [← cpow_nat_mul]; norm_num

end

end MathlibExt.BringSchottkyZeros
