import QOU.Core.CutLimit
import QOU.Transcendental.MathlibExt.ReebFlow.TapeBlocks.CodeSucc
import QOU.Transcendental.MathlibExt.ReebFlow.TapeBlocks.HasSumGeom

/-!
# TapeBlocks, step 5 of 8: `code_convergesTo`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.TapeBlocks.HasSumGeom`.

Archimedean step: T3 code_convergesTo
-/

set_option autoImplicit false

open Set

noncomputable section

namespace MathlibExt.TapeBlocks

open MathlibExt.BoxIsotopy MathlibExt.ReversibleTape

section digits

variable {A : Type*} (d : A → ℕ) (m : ℕ)

variable {d m} (hd : ∀ a, d a < m)

include hd

/-- The number is a located cut: its first `n` digits give it up to `(2 m)⁻ⁿ`. -/
theorem code_convergesTo (u : ℕ → A) : QOU.Core.CutLimit.ConvergesTo
    (fun n => ∑ i ∈ Finset.range n, 2 * (d (u i) : ℝ) / (2 * m : ℝ) ^ (i + 1)) (code d m u) := by
  have hm := one_le hd (u 0)
  have h0 : (2 * m : ℝ) ≠ 0 := by positivity
  refine QOU.Core.CutLimit.convergesTo_of_geometric (r := (2 * m : ℝ)⁻¹) (C := 1) (K₀ := 0) (by positivity)
    (inv_lt_one_of_one_lt₀ (by linarith)) fun n _ => ?_
  rw [Nat.sub_zero, one_mul]
  induction n generalizing u with
  | zero =>
    have := code_mem hd u
    rw [Finset.sum_range_zero, zero_sub, abs_neg, abs_of_nonneg this.1, pow_zero]; exact this.2
  | succ n ih =>
    have h1 : (∑ i ∈ Finset.range (n + 1), 2 * (d (u i) : ℝ) / (2 * m : ℝ) ^ (i + 1)) - code d m u =
        ((∑ i ∈ Finset.range n, 2 * (d (u (i + 1)) : ℝ) / (2 * m : ℝ) ^ (i + 1)) -
          code d m fun i => u (i + 1)) * (2 * m : ℝ)⁻¹ := by
      rw [code_succ hd u, Finset.sum_range_succ', sub_mul, Finset.sum_mul]
      have : ∀ i, 2 * (d (u (i + 1)) : ℝ) / (2 * m : ℝ) ^ (i + 1) * (2 * m : ℝ)⁻¹ =
          2 * (d (u (i + 1)) : ℝ) / (2 * m : ℝ) ^ (i + 1 + 1) := fun i => by
        rw [pow_succ _ (i + 1), div_mul_eq_div_div, div_eq_mul_inv _ (2 * m : ℝ)]
      simp only [this, zero_add, pow_one]
      ring
    rw [h1, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < (2 * m : ℝ)⁻¹), pow_succ]
    exact mul_le_mul_of_nonneg_right (ih (fun i => u (i + 1)) (Nat.zero_le _)) (by positivity)

end digits

end MathlibExt.TapeBlocks

end
