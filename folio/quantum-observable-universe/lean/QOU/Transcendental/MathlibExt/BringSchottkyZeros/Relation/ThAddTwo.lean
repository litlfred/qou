import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Relation.FShift

/-!
# The relation under the generators of `Γ₀(5)`: `th_add_two`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `th_add_two`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

theorem th_add_two (τ : ℂ) : th2 (τ + 2) = I * th2 τ ∧ th3 (τ + 2) = th3 τ ∧
    th4 (τ + 2) = th4 τ := by
  have hz : cexp (π * I / 4) * cexp (π * I / 4) = I := by
    rw [← Complex.exp_add, show (π * I / 4 + π * I / 4 : ℂ) = π / 2 * I by ring,
      exp_pi_div_two_mul_I]
  rw [show τ + 2 = τ + 1 + 1 by ring]
  refine ⟨?_, ?_, ?_⟩ <;> simp only [(theta_add_one _).1, (theta_add_one _).2.1,
    (theta_add_one _).2.2]
  rw [← mul_assoc, hz]

end

end MathlibExt.BringSchottkyZeros
