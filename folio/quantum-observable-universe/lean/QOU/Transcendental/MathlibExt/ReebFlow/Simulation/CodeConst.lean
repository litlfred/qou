import QOU.Transcendental.MathlibExt.ReebFlow.Simulation.CodeInjective

/-!
# Simulation, step 2 of 8: `code_const`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Simulation.CodeInjective`.

Archimedean step: T3 code_const
-/

set_option autoImplicit false

open Set Turing Complex

open scoped ContDiff

noncomputable section

namespace MathlibExt.TapeBlocks

section digits

variable {A : Type*} {d : A → ℕ} {m : ℕ}

/-- The number with constant digits. -/
theorem code_const (hd : ∀ a, d a < m) (a : A) : code d m (fun _ => a) = 2 * d a / (2 * m - 1) := by
  have h := code_succ hd fun _ => a
  have hm := one_le hd a
  have h1 : (2 * m : ℝ) ≠ 0 := by positivity
  have h2 : (2 * m - 1 : ℝ) ≠ 0 := by linarith
  rw [eq_div_iff h1] at h
  rw [eq_div_iff h2]; linarith

end digits

end MathlibExt.TapeBlocks

end
