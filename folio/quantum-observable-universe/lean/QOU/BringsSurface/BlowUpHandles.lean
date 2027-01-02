import Mathlib.Tactic.Ring

/-!
# Handles taken away by the blow-ups of a closed braid `T(p, m)`

Algebra for `docs/audits/2027-01-02-blow-up-inside-the-braided-category.md`; the turn itself is in
`QOU/PreTranscription/T0BlowUpTurn.lean`.

* `Peels`, `peels_eq`: the recursion of the blow-ups on `T(p, m)`. The sum of `k (k - 1)` over the
  blow-ups, `k` strands in each, is `(p - 1) (m - 1)`, twice the genus.
* `peels_three_five`: three strands, then two.
-/

namespace QOU.BringsSurface.BlowUpHandles

/-- `Peels p m s`: the closed braid `T(p, m)` is undone by blow-ups, and `s` is the sum of
`k (k - 1)` over them, with `k` strands in each. -/
inductive Peels : ℤ → ℤ → ℤ → Prop
  | one (m : ℤ) : Peels 1 m 0
  | turn {p m s : ℤ} : Peels p m s → Peels p (m + p) (s + p * (p - 1))
  | swap {p m s : ℤ} : Peels p m s → Peels m p s

theorem peels_eq {p m s : ℤ} (h : Peels p m s) : s = (p - 1) * (m - 1) := by
  induction h with
  | one m => ring
  | turn _ ih => rw [ih]; ring
  | swap _ ih => rw [ih]; ring

/-- `T(3,5)`: three strands, then two. Handles `3 + 1 = 4`. -/
theorem peels_three_five : Peels 3 5 8 := by
  have h1 : Peels 1 2 0 := .one 2
  have h2 : Peels 2 3 2 := by simpa using Peels.turn (.swap h1)
  simpa using Peels.turn (.swap h2)

end QOU.BringsSurface.BlowUpHandles
