import Q6.Defs
import Mathlib.Tactic
open QOU.BraidsAndKnots.RationalAssociator.U4NF
namespace Q6

theorem evalPoly_append (N : ℕ) (px py : Poly) (a b : List (ℤ × String)) :
    evalPoly N px py (a ++ b) = evalPoly N px py a ++ evalPoly N px py b := by
  induction a with
  | nil => rfl
  | cons x a ih => obtain ⟨c, s⟩ := x; simp [evalPoly, ih]

section
variable {R : Type*} [Ring R] {A T : Fin 3 → R}

/-- Split off the next piece of a list of `Lall` rows. -/
theorem stepL (px py : Poly) (l : List (ℤ × String)) (s len t : ℕ) (h : s + len = t) :
    ev A T (evalPoly 7 px py (l.drop s)) =
      ev A T (evalPoly 7 px py ((l.drop s).take len)) + ev A T (evalPoly 7 px py (l.drop t)) := by
  rw [← ev_append, ← evalPoly_append, ← h, ← List.drop_drop, List.take_append_drop]

/-- Split off the next piece of a polynomial. -/
theorem stepP (l : Poly) (s len t : ℕ) (h : s + len = t) :
    ev A T (l.drop s) = ev A T ((l.drop s).take len) + ev A T (l.drop t) := by
  rw [← ev_append, ← h, ← List.drop_drop, List.take_append_drop]

theorem ev_drop_end (l : Poly) (t : ℕ) (h : l.length ≤ t) : ev A T (l.drop t) = 0 := by
  rw [List.drop_eq_nil_of_le h]; rfl

theorem evL_drop_end (px py : Poly) (l : List (ℤ × String)) (t : ℕ) (h : l.length ≤ t) :
    ev A T (evalPoly 7 px py (l.drop t)) = 0 := by
  rw [List.drop_eq_nil_of_le h]; rfl

theorem ev_drop0 (l : Poly) : ev A T l = ev A T (l.drop 0) := by rw [List.drop_zero]

theorem evL_drop0 (px py : Poly) (l : List (ℤ × String)) :
    ev A T (evalPoly 7 px py l) = ev A T (evalPoly 7 px py (l.drop 0)) := by rw [List.drop_zero]

/-- The value of `2903040 · Φ(x, y)` at the `i`-th pentagon substitution. -/
def Φv (A T : Fin 3 → R) (i : Fin 5) : R := ev A T (evalPoly 7 (subs i).1 (subs i).2 Lall)

end
end Q6
