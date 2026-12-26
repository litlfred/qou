import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Int.Order.Basic

/-!
# Statements that hold for large twists

`Large P` says that `P j n` holds for every large natural number `j` and, once `j` is given, for every large integer `n`.
-/

set_option autoImplicit false

namespace MathlibExt.DGBimodule

/-- `P j n` holds for all large `j` and all `n` that are large in terms of `j`. -/
def Large (P : ℕ → ℤ → Prop) : Prop :=
  ∃ J : ℕ, ∀ j ≥ J, ∃ N : ℤ, ∀ n ≥ N, P j n

namespace Large

variable {P Q : ℕ → ℤ → Prop}

theorem of_forall (h : ∀ j n, P j n) : Large P :=
  ⟨0, fun j _ => ⟨0, fun n _ => h j n⟩⟩

theorem mono (h : Large P) (hPQ : ∀ j n, P j n → Q j n) : Large Q := by
  obtain ⟨J, h⟩ := h
  refine ⟨J, fun j hj => ?_⟩
  obtain ⟨N, h⟩ := h j hj
  exact ⟨N, fun n hn => hPQ j n (h n hn)⟩

theorem and (h : Large P) (h' : Large Q) : Large fun j n => P j n ∧ Q j n := by
  obtain ⟨J, h⟩ := h
  obtain ⟨J', h'⟩ := h'
  refine ⟨max J J', fun j hj => ?_⟩
  obtain ⟨N, h⟩ := h j (le_trans (le_max_left _ _) hj)
  obtain ⟨N', h'⟩ := h' j (le_trans (le_max_right _ _) hj)
  exact ⟨max N N', fun n hn => ⟨h n (le_trans (le_max_left _ _) hn), h' n (le_trans (le_max_right _ _) hn)⟩⟩

theorem all_finset {ι : Type*} {R : ι → ℕ → ℤ → Prop} (F : Finset ι) (h : ∀ i ∈ F, Large (R i)) :
    Large fun j n => ∀ i ∈ F, R i j n := by
  induction F using Finset.cons_induction with
  | empty => exact of_forall fun _ _ i hi => absurd hi (Finset.notMem_empty i)
  | cons a F ha ih =>
    refine ((h a (Finset.mem_cons_self a F)).and (ih fun i hi => h i (Finset.mem_cons_of_mem hi))).mono
      fun j n h i hi => ?_
    obtain rfl | hi := Finset.mem_cons.1 hi
    · exact h.1
    · exact h.2 i hi

end Large

end MathlibExt.DGBimodule
