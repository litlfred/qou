import Mathlib.Data.Int.Interval
import Mathlib.Order.Filter.AtTopBot.Finset
import Mathlib.Tactic.Linarith

/-!
# The windows `[-M, M)` exhaust the integers

Archimedean step: T2 tendsto_window
-/

set_option autoImplicit false

namespace MathlibExt.SequenceTransform

open Finset Filter

/-- Every finite set of integers lies in `[-M, M)` for large `M`. -/
theorem tendsto_window : Tendsto (fun M : ℕ => Ico (-(M : ℤ)) M) atTop atTop := by
  refine tendsto_atTop_finset_of_monotone (fun a b hab x hx => ?_) fun x => ⟨x.natAbs + 1, ?_⟩
  · rw [mem_Ico] at hx ⊢; have : (a : ℤ) ≤ b := by exact_mod_cast hab
    omega
  · rw [mem_Ico]; omega


end MathlibExt.SequenceTransform
