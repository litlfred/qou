import QOU.Transcendental.MathlibExt.ReebFlow.TapeBlocks.CodeConvergesTo

/-!
# TapeBlocks, step 6 of 8: `pt_src`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.TapeBlocks.HasSumGeom`.

Archimedean step: T3 pt_src
-/

set_option autoImplicit false

open Set

noncomputable section

namespace MathlibExt.TapeBlocks

open MathlibExt.BoxIsotopy MathlibExt.ReversibleTape

section rules

variable {C A : Type*} (κ : C → ℕ) (d : A → ℕ) (m : ℕ)

/-- The point of a configuration. -/
def pt (x : C × (ℤ → A)) : ℝ × ℝ :=
  (3 * κ x.1 + code d m fun i => x.2 i, code d m fun i => x.2 (-1 - i))

variable {κ d m} (hκ : Function.Injective κ) (hdi : Function.Injective d) (hd : ∀ a, d a < m)

include hd in
theorem pt_src (c : C) (T : ℤ → A) : pt κ d m (c, T) = (src κ d m c (T (-1)) (T 0)).pt
    (code d m fun i => T (i + 1)) (code d m fun i => T (-2 - i)) := by
  have e1 := code_succ hd fun i : ℕ => T i
  have e2 := code_succ hd fun i : ℕ => T (-1 - i)
  simp only [Nat.cast_add, Nat.cast_one, Nat.cast_zero, sub_zero] at e1 e2
  rw [show (fun i : ℕ => T (-1 - ((i : ℤ) + 1))) = fun i : ℕ => T (-2 - i) by funext i; congr 1; ring] at e2
  simp only [pt, src, box, Box.pt, lo, len, e1, e2]
  ext <;> simp only <;> ring

end rules

end MathlibExt.TapeBlocks

end
