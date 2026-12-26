import QOU.Transcendental.MathlibExt.ReebFlow.TapeBlocks.PtSrc

/-!
# TapeBlocks, step 7 of 8: `pt_tgt`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.TapeBlocks.HasSumGeom`.

Archimedean step: T3 pt_tgt
-/

set_option autoImplicit false

open Set

noncomputable section

namespace MathlibExt.TapeBlocks

open MathlibExt.BoxIsotopy MathlibExt.ReversibleTape

section rules

variable {C A : Type*} (κ : C → ℕ) (d : A → ℕ) (m : ℕ)

variable {κ d m} (hκ : Function.Injective κ) (hdi : Function.Injective d) (hd : ∀ a, d a < m)

include hd in
/-- One step of the machine is the affine map between the two rectangles of the rule. -/
theorem pt_tgt {r : C → A → A → Option (C × A × Move)} {c : C} {T : ℤ → A} {y : C × A × Move}
    (h : r c (T (-1)) (T 0) = some y) : ∃ x', stepOf r (c, T) = some x' ∧
      pt κ d m x' = (tgt κ d m (T (-1)) y).pt (code d m fun i => T (i + 1))
        (code d m fun i => T (-2 - i)) := by
  have hm := (one_le hd (T 0))
  have hm0 : (2 * m : ℝ) ≠ 0 := by positivity
  refine ⟨_, by simp only [stepOf, h, Option.map_some]; rfl, ?_⟩
  have n1 : ∀ i : ℕ, ((i : ℤ) + 1 = 0) ↔ False := fun i => iff_false_intro (by omega)
  have n2 : ∀ i : ℕ, ((-2 : ℤ) - i = 0) ↔ False := fun i => iff_false_intro (by omega)
  rcases y with ⟨c', a, _ | _ | _⟩
  · have e1 := code_succ hd fun i : ℕ => Function.update T 0 a i
    have e2 := code_succ hd fun i : ℕ => Function.update T 0 a (-1 - i)
    have e3 : ∀ i : ℕ, (-1 : ℤ) - (i + 1) = -2 - i := fun i => by ring
    simp only [Nat.cast_add, Nat.cast_one, Nat.cast_zero, sub_zero, e3, Function.update_apply, n1, n2,
      if_true, if_false, show ((-1 : ℤ) = 0) = False by simp] at e1 e2
    simp only [pt, tgt, box, Box.pt, lo, len, after, Move.shift, Function.update_apply, e1, e2]
    ext <;> simp only <;> ring
  · have e1 := code_succ hd fun i : ℕ => Function.update T 0 a ((i : ℤ) - 1)
    have e2 := code_succ hd fun i : ℕ => Function.update T 0 a ((i : ℤ) + 1 - 1)
    have e3 : ∀ i : ℕ, (-1 : ℤ) - i - 1 = -2 - i := fun i => by ring
    simp only [Nat.cast_add, Nat.cast_one, Nat.cast_zero, zero_sub, zero_add, sub_self,
      add_sub_cancel_right, Function.update_apply, n1, if_true, if_false,
      show ((-1 : ℤ) = 0) = False by simp] at e1 e2
    simp only [pt, tgt, box, Box.pt, lo, len, after, Move.shift, Function.update_apply, e3, n2,
      if_false, e1, e2]
    ext <;> simp only <;> ring
  · have e1 := code_succ hd fun i : ℕ => Function.update T 0 a (-1 - (i : ℤ) + 1)
    have e2 := code_succ hd fun i : ℕ => Function.update T 0 a (-1 - ((i : ℤ) + 1) + 1)
    have e3 : ∀ i : ℕ, (-1 : ℤ) - (i + 1 + 1) + 1 = -2 - i := fun i => by ring
    have e4 : (-1 : ℤ) - (0 + 1) + 1 = -1 := by norm_num
    have e5 : (-1 : ℤ) - 0 + 1 = 0 := by norm_num
    simp only [Nat.cast_add, Nat.cast_one, Nat.cast_zero, e3, e4, e5, Function.update_apply, n2,
      if_true, if_false, show ((-1 : ℤ) = 0) = False by simp] at e1 e2
    simp only [pt, tgt, box, Box.pt, lo, len, after, Move.shift, Function.update_apply, n1,
      if_false, e1, e2]
    ext <;> simp only <;> ring

end rules

end MathlibExt.TapeBlocks

end
