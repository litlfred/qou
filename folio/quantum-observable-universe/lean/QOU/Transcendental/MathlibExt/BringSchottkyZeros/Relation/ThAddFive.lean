import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Relation.ZetaPow

/-!
# The relation under the generators of `Γ₀(5)`: `th_add_five`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `th_add_five`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

theorem th_add_five (τ : ℂ) : th2 (τ + 5) = cexp (π * I / 4) ^ 5 * th2 τ ∧ th3 (τ + 5) = th4 τ ∧
    th4 (τ + 5) = th3 τ := by
  have e : τ + 5 = τ + 1 + 1 + 1 + 1 + 1 := by ring
  rw [e]
  refine ⟨?_, ?_, ?_⟩ <;> simp only [(theta_add_one _).1, (theta_add_one _).2.1,
    (theta_add_one _).2.2]
  ring

end

end MathlibExt.BringSchottkyZeros
