import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Relation.ThAddTwo

/-!
# The relation under the generators of `Γ₀(5)`: `th_sub_two`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `th_sub_two`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

theorem th_sub_two (τ : ℂ) : th2 (τ - 2) = -(I * th2 τ) ∧ th3 (τ - 2) = th3 τ ∧
    th4 (τ - 2) = th4 τ := by
  obtain ⟨h1, h2, h3⟩ := th_add_two (τ - 2)
  rw [sub_add_cancel] at h1 h2 h3
  refine ⟨?_, h2.symm, h3.symm⟩
  rw [h1, ← mul_assoc, I_mul_I, neg_one_mul, neg_neg]

end

end MathlibExt.BringSchottkyZeros
