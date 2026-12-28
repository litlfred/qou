import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Families.ThTInv

/-!
# Families of forms: `thT_add_one`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `thT_add_one`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics Equiv
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {k l : ℕ} {c d e c' d' e' : ℂ} {G H : Fin 3 → ℂ → ℂ}

theorem thT_add_one (τ : ℂ) : thT (τ + 1) = I * thT τ := by
  have hz : cexp (π * I / 4) ^ 2 = I := by
    rw [← Complex.exp_nat_mul, show ((2 : ℕ) : ℂ) * (π * I / 4) = π / 2 * I by push_cast; ring,
      exp_pi_div_two_mul_I]
  rw [thT, thT, (theta_add_one _).1, (theta_add_one _).2.1, (theta_add_one _).2.2]
  linear_combination (th3 τ * th4 τ * th2 τ) ^ 2 * hz

end

end MathlibExt.BringSchottkyZeros
