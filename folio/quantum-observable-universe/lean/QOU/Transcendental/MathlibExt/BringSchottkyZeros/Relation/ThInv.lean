import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Relation.SqrtSqTwo

/-!
# The relation under the generators of `Γ₀(5)`: `th_inv`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `th_inv`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.BringSchottkyPolynomial
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- The nullvalues under the inversion. -/
theorem th_inv {τ : ℂ} (h : τ ≠ 0) : ∃ w : ℂ, w ^ 2 = -I * τ ∧ th3 (-1 / τ) = w * th3 τ ∧
    th4 (-1 / τ) = w * th2 τ ∧ th2 (-1 / τ) = w * th4 τ := by
  have hw : (-I * τ) ^ (1 / 2 : ℂ) ≠ 0 := by simp [cpow_eq_zero_iff, h, I_ne_zero]
  refine ⟨(-I * τ) ^ (1 / 2 : ℂ), sqrt_sq' τ, ?_, ?_, ?_⟩
  · rw [th3_inv τ, ← mul_assoc, mul_one_div_cancel hw, one_mul]
  · rw [th2_inv h, ← mul_assoc, mul_one_div_cancel hw, one_mul]
  · rw [th4_inv τ, ← mul_assoc, mul_one_div_cancel hw, one_mul]

end

end MathlibExt.BringSchottkyZeros
