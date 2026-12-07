import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Int.Cast.Lemmas

/-!
# The PawLei dimension formula

Content block `prop:pawlowski-leitner-basis`. Adding one strand to `V_s`
gives `V_{s+1/2} ⊕ V_{s-1/2}` (Clebsch–Gordan, cited [kassel1995]), so the
copies of `V_j` in `V_{1/2}^{⊗n}` are the spin paths from `0` to `j` that never
go below `0`: ballot sequences with `a` up-steps and `b` down-steps,
`a + b = n`, `a − b = 2j`. A two-row standard Young tableau records the same
path. `ballot a b` counts them by the last step, and the theorem is the
hook-length formula `ballot a b · (a+1)! · b! = (a − b + 1) · (a+b)!`, i.e.
`dim = (2j+1) n! / ((n/2 + j + 1)! (n/2 − j)!)`.
-/

namespace QOU.PawLeiBasis

/-- Ballot paths with `a` up-steps and `b` down-steps that never go below `0`,
counted by their last step. -/
def ballot : ℕ → ℕ → ℕ
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | a + 1, b + 1 => if b + 1 ≤ a + 1 then ballot a (b + 1) + ballot (a + 1) b else 0

theorem ballot_zero_right (a : ℕ) : ballot a 0 = 1 := by cases a <;> simp [ballot]

/-- **Hook-length formula for two-row tableaux.** -/
theorem ballot_hook : ∀ a b : ℕ, b ≤ a + 1 →
    (ballot a b : ℤ) * (a + 1).factorial * b.factorial = ((a : ℤ) - b + 1) * (a + b).factorial
  | 0, 0, _ => by simp [ballot]
  | 0, 1, _ => by simp [ballot]
  | 0, b + 2, h => by omega
  | a + 1, 0, _ => by
      simp only [ballot, Nat.factorial_zero, Nat.cast_one, mul_one, add_zero, one_mul]
      rw [Nat.factorial_succ (a + 1)]; push_cast; ring
  | a + 1, b + 1, h => by
      by_cases hb : b + 1 ≤ a + 1
      · have ih1 := ballot_hook a (b + 1) (by omega)
        have ih2 := ballot_hook (a + 1) b (by omega)
        simp only [ballot, if_pos hb]
        have e1 : (a + 1 + 1).factorial = (a + 2) * (a + 1).factorial := Nat.factorial_succ _
        have e2 : (b + 1).factorial = (b + 1) * b.factorial := Nat.factorial_succ _
        have e3 : (a + 1 + (b + 1)).factorial = (a + b + 2) * (a + b + 1).factorial := by
          rw [show a + 1 + (b + 1) = (a + b + 1) + 1 by ring]; exact Nat.factorial_succ _
        have e4 : a + (b + 1) = a + b + 1 := by ring
        have e5 : a + 1 + b = a + b + 1 := by ring
        rw [e4, e2] at ih1; rw [e5, e1] at ih2
        rw [e1, e2, e3]; push_cast at ih1 ih2 ⊢
        linear_combination (a + 2 : ℤ) * ih1 + (b + 1 : ℤ) * ih2
      · have : b = a + 1 := by omega
        subst this
        simp [ballot]
  termination_by a b => a + b

/-- **PawLei dimension.** For `n = a + b` strands and spin `j` with `2j = a − b`,
the number of spin paths, equivalently of two-row standard tableaux, is
`(2j + 1) n! / ((n/2 + j + 1)! (n/2 − j)!)`. -/
theorem pawLei_dim (a b : ℕ) (h : b ≤ a) :
    ballot a b * ((a + 1).factorial * b.factorial) = (a - b + 1) * (a + b).factorial := by
  have := ballot_hook a b (by omega)
  have hc : ((a - b + 1 : ℕ) : ℤ) = (a : ℤ) - b + 1 := by push_cast [h]; ring
  exact_mod_cast (by rw [← mul_assoc]; push_cast [hc]; linarith [this] :
    ((ballot a b * ((a + 1).factorial * b.factorial) : ℕ) : ℤ) = ((a - b + 1) * (a + b).factorial : ℕ))

-- Ref: [kassel1995] Clebsch–Gordan rule for U_q(sl₂)
-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/pawlowski-leitner-basis.ts
end QOU.PawLeiBasis
