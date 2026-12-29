import QOU.Transcendental.MathlibExt.BringSchottkyZeros.SquareRoots.SerUTail

/-!
# The nome on the line `Re τ = 1/2`: `nome_line`

One step towards `no_holomorphic_root`: no holomorphic function gives the Schottky relation with
square roots on Bring's half-plane; see `SquareRoots/NoHolomorphicRoot.lean`.

Archimedean step: T3 `nome_line`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology MathlibExt.SingularModuli
open scoped Real ComplexConjugate

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- The point `1/2 + it` with `exp (-πt) = x`. -/
def lineP (t : ℝ) : ℂ := 1 / 2 + t * I

theorem nome_line (t : ℝ) : nome (lineP t) = I * (Real.exp (-π * t) : ℝ) ∧
    nome (5 * lineP t) = I * ((Real.exp (-π * t)) ^ 5 : ℝ) := by
  have h1 : nome (lineP t) = I * (Real.exp (-π * t) : ℝ) := by
    rw [nome, lineP, show (π * I * (1 / 2 + t * I) : ℂ) = π / 2 * I + (-π * t : ℝ) by
      push_cast; linear_combination (π * t : ℂ) * I_sq, Complex.exp_add, exp_pi_div_two_mul_I,
      ofReal_exp]
  refine ⟨h1, ?_⟩
  have h2 : nome (5 * lineP t) = nome (lineP t) ^ 5 := by
    rw [nome, nome, ← Complex.exp_nat_mul]; congr 1; push_cast; ring
  rw [h2, h1, mul_pow, ofReal_pow]
  linear_combination (I * (I ^ 2 - 1) * ((Real.exp (-π * t) : ℝ) : ℂ) ^ 5) * I_sq

end

end MathlibExt.BringSchottkyZeros
