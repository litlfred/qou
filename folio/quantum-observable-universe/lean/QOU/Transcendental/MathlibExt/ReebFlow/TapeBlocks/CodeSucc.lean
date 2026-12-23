import QOU.Transcendental.MathlibExt.ReebFlow.TapeBlocks.CodeMem

/-!
# TapeBlocks, step 4 of 8: `code_succ`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.TapeBlocks.HasSumGeom`.

Archimedean step: T3 code_succ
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

theorem code_succ (u : ℕ → A) :
    code d m u = (2 * d (u 0) + code d m fun i => u (i + 1)) / (2 * m) := by
  have h0 := one_le hd (u 0)
  have h1 : (2 * m : ℝ) ≠ 0 := by positivity
  unfold code
  rw [(summable_code hd u).tsum_eq_zero_add, add_div, zero_add, pow_one, ← tsum_div_const]
  congr 2
  funext i
  rw [pow_succ _ (i + 1), div_div]

end digits

end MathlibExt.TapeBlocks

end
