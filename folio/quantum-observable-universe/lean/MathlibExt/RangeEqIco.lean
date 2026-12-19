/-
Copyright (c) 2026 Quantum Observable Universe Contributors.
Released under CC BY 4.0 as described in the repository LICENSE.

Up to Mathlib v4.24, `Finset.range_eq_Ico` was the function equality
`range = Ico 0`, so `rw [Finset.range_eq_Ico_fun]` rewrote every `range n` in a
goal at once, including those under binders.  Mathlib now states it pointwise
(`range a = Ico 0 a`), which `rw` instantiates at the first match only.  qou
proofs written against the old form use `Finset.range_eq_Ico_fun` below, which
is the old statement.
-/
import Mathlib.Order.Interval.Finset.Nat

namespace Finset

/-- `range = Ico 0` as functions (the pre-2026 form of `Finset.range_eq_Ico`). -/
theorem range_eq_Ico_fun : range = Ico 0 :=
  funext fun a => range_eq_Ico (a := a)

end Finset
