import QOU.Transcendental.MathlibExt.ReebFlow.Simulation.CodeList

/-!
# Simulation, step 4 of 8: `base_eq`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Simulation.CodeInjective`.

Archimedean step: T3 base_eq
-/

set_option autoImplicit false

open Set Turing Complex

open scoped ContDiff

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.ReebSphere MathlibExt.ReversibleTape MathlibExt.TapeBlocks

/-- The point of the upper disc of the 3-sphere over `x + iy`. -/
def over (x y : ℝ) : E := (⟨x, y⟩, (√(1 - x ^ 2 - y ^ 2) : ℝ))

theorem base_eq (N : ℕ) (p : ℝ × ℝ) : base N p = over (p.1 / N) (p.2 / N) := by
  have : (toC ((N : ℝ)⁻¹ • p)) = ⟨p.1 / N, p.2 / N⟩ := by
    apply Complex.ext <;> simp [inv_mul_eq_div]
  simp only [base, Perturbation.lift, this, over, normSq_mk]
  simp only [ofReal_zero, zero_mul, exp_zero, mul_one]
  congr 3; ring_nf

end MathlibExt.SliceFlow

end
