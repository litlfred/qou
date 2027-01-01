import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Relation.ThEll

/-!
# The relation under the generators of `Γ₀(5)`: `th_ell'`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `th_ell'`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- The nullvalues at the image under the element which fixes `-2 + i`. -/
theorem th_ell' {τ : ℂ} (h : 0 < τ.im) : ∃ w : ℂ, w ^ 2 = -I * (τ + 2) ∧
    th3 ((-2 * τ - 5) / (τ + 2)) = w * th3 τ ∧
    th4 ((-2 * τ - 5) / (τ + 2)) = w * (I * th2 τ) ∧
    th2 ((-2 * τ - 5) / (τ + 2)) = w * -(I * th4 τ) := by
  have h2 : τ + 2 ≠ 0 := by simpa using lin_ne h one_ne_zero 2
  obtain ⟨a, ha, a1, a2, a3⟩ := th_inv h2
  have e : (-2 * τ - 5) / (τ + 2) = -1 / (τ + 2) - 2 := by field_simp; ring
  obtain ⟨s1, s2, s3⟩ := th_sub_two (-1 / (τ + 2))
  obtain ⟨t1, t2, t3⟩ := th_add_two τ
  refine ⟨a, ha, ?_, ?_, ?_⟩
  · rw [e, s2, a1, t2]
  · rw [e, s3, a2, t1]
  · rw [e, s1, a3, t3]; ring

end

end MathlibExt.BringSchottkyZeros
