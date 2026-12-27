/-
Copyright (c) 2026 QOU contributors. Released under CC BY 4.0.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.BigOperators.Fin

/-!
# The covariant Laplacian on two strands is `(q - p) ^ 2 * ([2] - e)`

The operator is written from the coproduct of `U_q(sl_2)`: `raise` and `lower` are the coproducts
of `E` and `F` on two strands, and `casimir` is `(q - p) ^ 2 F E + q K + p K⁻¹`.  Its value on the
vacuum is `[2] = q + p`.  With `e = q - σ` the cup–cap (`cc_eq`), the difference is
`(q - p) ^ 2 * ([2] - e)` (`laplacian_two_strands`), and any multiple `c` of it follows
(`reeb_two_strands`).  Subtracting the two one-strand values gives `interaction_two_strands`.  Everything holds over a commutative ring with `q * p = 1`.
-/

namespace QOU.Nuclear.TwoStrandReebBond

variable {R : Type*} [CommRing R]

/-- The identity of one strand. -/
def idt (a b : Fin 2) : R := if a = b then 1 else 0

/-- The cup, `|01⟩ - q |10⟩`. -/
def cup (q : R) (a b : Fin 2) : R :=
  if a = 0 ∧ b = 1 then 1 else if a = 1 ∧ b = 0 then -q else 0

/-- Minus the cap, `p ⟨01| - ⟨10|`; the sign makes the loop value `q + p`. -/
def cap (p : R) (a b : Fin 2) : R :=
  if a = 0 ∧ b = 1 then p else if a = 1 ∧ b = 0 then -1 else 0

/-- The cup–cap `e = cup ∘ cap` on two strands; row `(a, b)`, column `(c, d)`. -/
def cc (q p : R) (a b c d : Fin 2) : R := cup q a b * cap p c d

/-- The crossing `σ`. -/
def crossing (q p : R) (a b c d : Fin 2) : R :=
  if a = b then (if c = a ∧ d = a then q else 0)
  else if c = b ∧ d = a then 1
  else if a = 0 ∧ c = 0 ∧ d = 1 then q - p else 0

/-- The bond is `q - σ`. -/
theorem cc_eq (q p : R) (h : q * p = 1) (a b c d : Fin 2) :
    cc q p a b c d = q * (idt a c * idt b d) - crossing q p a b c d := by
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    (simp [cc, cup, cap, idt, crossing]; try grind)

/-- `K` on one strand. -/
def kk (q p : R) (a b : Fin 2) : R := if a = b then (if a = 0 then q else p) else 0

/-- Coproduct of the raising operator, `E ⊗ 1 + K ⊗ E`. -/
def raise (q p : R) (a b c d : Fin 2) : R :=
  (if a = 0 ∧ c = 1 then 1 else 0) * idt b d + kk q p a c * (if b = 0 ∧ d = 1 then 1 else 0)

/-- Coproduct of the lowering operator, `F ⊗ K⁻¹ + 1 ⊗ F`. -/
def lower (q p : R) (a b c d : Fin 2) : R :=
  (if a = 1 ∧ c = 0 then 1 else 0) * kk p q b d + idt a c * (if b = 1 ∧ d = 0 then 1 else 0)

/-- The Casimir `(q - p) ^ 2 F E + q K + p K⁻¹` on two strands. -/
def casimir (q p : R) (a b c d : Fin 2) : R :=
  (q - p) ^ 2 * (∑ x, ∑ y, lower q p a b x y * raise q p x y c d)
    + q * (kk q p a c * kk q p b d) + p * (kk p q a c * kk p q b d)

/-- On two strands the Casimir minus its vacuum value is `(q - p) ^ 2 * (d - e)`. -/
theorem laplacian_two_strands (q p : R) (h : q * p = 1) (a b c d : Fin 2) :
    casimir q p a b c d - (q + p) * (idt a c * idt b d)
      = (q - p) ^ 2 * ((q + p) * (idt a c * idt b d) - cc q p a b c d) := by
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [casimir, raise, lower, kk, cc, cup, cap, idt] <;> grind

/-- The form used in the action, with a free scale `c`. -/
theorem reeb_two_strands (c q p : R) (h : q * p = 1) (i j k l : Fin 2) :
    c * (casimir q p i j k l - (q + p) * (idt i k * idt j l))
      = c * (q - p) ^ 2 * ((q + p) * (idt i k * idt j l) - cc q p i j k l) := by
  rw [laplacian_two_strands q p h]; ring

/-- The interaction part: the pair operator minus the value `c * (q ^ 2 + p ^ 2 - (q + p))` of each
of the two strands, in terms of the loop value `d = q + p` and the bond. -/
theorem interaction_two_strands (c q p : R) (h : q * p = 1) (i j k l : Fin 2) :
    c * (casimir q p i j k l - (q + p) * (idt i k * idt j l))
        - 2 * (c * (q ^ 2 + p ^ 2 - (q + p))) * (idt i k * idt j l)
      = c * (q + p - 2) * (((q + p) ^ 2 - 2) * (idt i k * idt j l)
          - (q + p + 2) * cc q p i j k l) := by
  rw [reeb_two_strands c q p h]
  have h1 : (q - p) ^ 2 = (q + p) ^ 2 - 4 := by linear_combination -4 * h
  have h2 : q ^ 2 + p ^ 2 = (q + p) ^ 2 - 2 := by linear_combination -2 * h
  rw [h1, h2]; ring

end QOU.Nuclear.TwoStrandReebBond
