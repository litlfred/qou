/-
Copyright (c) 2026 QOU contributors. Released under CC BY 4.0.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.BigOperators.Fin

/-!
# One cup–cap bond between two three-strand doublets

A nucleon is taken as a doublet inside three strands.  There are two such doublets, labelled by the
channel `j` of the two strands that do not face the other nucleon: `j = 0` (the pair is closed by a
cup) and `j = 1`.  The bond `e = q - σ` acts on the two facing strands.  This file compresses the
bond to the two doublets.  The answer is a combination of the identity and of the cup–cap `E` of
the two doublets, with coefficients polynomial in the loop value `d = q + p`, `q * p = 1`:

* `compress_zero_zero` : `d ^ 2 * E`
* `compress_zero_one`, `compress_one_zero` : `d ^ 2 * (d - E)`
* `compress_one_one` : `d ^ 2 * (d * (d ^ 2 - 2) + E)`

The embeddings are not normalised: the square of the embedding is `d` for `j = 0` and
`d * (d ^ 2 - 1)` for `j = 1` (`norm_zero`, `norm_one` and the mirrored statements).

Everything holds over a commutative ring.  No energy, scale, position or spin occurs here.
-/

namespace QOU.Nuclear.TwoNucleonBondCompression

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

/-- First nucleon: doublet index `a` into strands `i j k`, with `k` the facing strand. -/
def left (q p : R) : Fin 2 → Fin 2 → Fin 2 → Fin 2 → Fin 2 → R
  | 0, a, i, j, k => cup q i j * idt k a
  | 1, a, i, j, k => (q + p) * (idt i a * cup q j k)
      - ∑ x, ∑ y, cc q p i j x y * (idt x a * cup q y k)

/-- The transpose map of `left`. -/
def leftT (q p : R) : Fin 2 → Fin 2 → Fin 2 → Fin 2 → Fin 2 → R
  | 0, a, i, j, k => cap p i j * idt k a
  | 1, a, i, j, k => (q + p) * (idt i a * cap p j k)
      - ∑ x, ∑ y, (idt x a * cap p y k) * cc q p x y i j

/-- Second nucleon: doublet index `a` into strands `i j k`, with `i` the facing strand. -/
def right (q p : R) : Fin 2 → Fin 2 → Fin 2 → Fin 2 → Fin 2 → R
  | 0, a, i, j, k => idt i a * cup q j k
  | 1, a, i, j, k => (q + p) * (cup q i j * idt k a)
      - ∑ x, ∑ y, cc q p j k x y * (cup q i x * idt y a)

/-- The transpose map of `right`. -/
def rightT (q p : R) : Fin 2 → Fin 2 → Fin 2 → Fin 2 → Fin 2 → R
  | 0, a, i, j, k => idt i a * cap p j k
  | 1, a, i, j, k => (q + p) * (cap p i j * idt k a)
      - ∑ x, ∑ y, (cap p i x * idt y a) * cc q p x y j k

/-- The first nucleon seen from its facing strand. -/
def leftPort (q p : R) (s a k a' k' : Fin 2) : R :=
  ∑ i, ∑ j, leftT q p s a i j k * left q p s a' i j k'

/-- The second nucleon seen from its facing strand. -/
def rightPort (q p : R) (s a i a' i' : Fin 2) : R :=
  ∑ j, ∑ k, rightT q p s a i j k * right q p s a' i' j k

/-- The bond compressed to the doublets `s` and `t`. -/
def compress (q p : R) (s t a b a' b' : Fin 2) : R :=
  ∑ k, ∑ l, ∑ k', ∑ l',
    leftPort q p s a k a' k' * rightPort q p t b l b' l' * cc q p k l k' l'

theorem leftPort_zero (q p : R) (a k a' k' : Fin 2) :
    leftPort q p 0 a k a' k' = (q + p) * (idt k a * idt k' a') := by
  fin_cases a <;> fin_cases k <;> fin_cases a' <;> fin_cases k' <;>
    simp [leftPort, left, leftT, cup, cap, idt] <;> grind

theorem rightPort_zero (q p : R) (a k a' k' : Fin 2) :
    rightPort q p 0 a k a' k' = (q + p) * (idt k a * idt k' a') := by
  fin_cases a <;> fin_cases k <;> fin_cases a' <;> fin_cases k' <;>
    simp [rightPort, right, rightT, cup, cap, idt] <;> grind

/-- The loop weight of the facing strand. -/
def wt (q p : R) (k k' : Fin 2) : R := if k = k' then (if k = 0 then q else p) else 0

theorem leftPort_one (q p : R) (h : q * p = 1) (a k a' k' : Fin 2) :
    leftPort q p 1 a k a' k'
      = (q + p) * ((q + p) * (idt a a' * wt q p k k') - idt k a * idt k' a') := by
  fin_cases a <;> fin_cases k <;> fin_cases a' <;> fin_cases k' <;>
    simp [leftPort, left, leftT, wt, cc, cup, cap, idt] <;> grind

theorem rightPort_one (q p : R) (h : q * p = 1) (a k a' k' : Fin 2) :
    rightPort q p 1 a k a' k'
      = (q + p) * ((q + p) * (idt a a' * wt p q k k') - idt k a * idt k' a') := by
  fin_cases a <;> fin_cases k <;> fin_cases a' <;> fin_cases k' <;>
    simp [rightPort, right, rightT, wt, cc, cup, cap, idt] <;> grind

/-- The norm of the channel `0` doublet is `d`. -/
theorem norm_zero (q p : R) (a a' : Fin 2) :
    ∑ k, leftPort q p 0 a k a' k = (q + p) * idt a a' ∧
    ∑ k, rightPort q p 0 a k a' k = (q + p) * idt a a' := by
  constructor <;> fin_cases a <;> fin_cases a' <;>
    simp [leftPort_zero q p, rightPort_zero q p, idt]

/-- The norm of the channel `1` doublet is `d * (d ^ 2 - 1)`. -/
theorem norm_one (q p : R) (h : q * p = 1) (a a' : Fin 2) :
    ∑ k, leftPort q p 1 a k a' k = (q + p) * ((q + p) ^ 2 - 1) * idt a a' ∧
    ∑ k, rightPort q p 1 a k a' k = (q + p) * ((q + p) ^ 2 - 1) * idt a a' := by
  constructor <;> fin_cases a <;> fin_cases a' <;>
    simp [leftPort, left, leftT, rightPort, right, rightT, cc, cup, cap, idt] <;> grind

theorem compress_zero_zero (q p : R) (a b a' b' : Fin 2) :
    compress q p 0 0 a b a' b' = (q + p) ^ 2 * cc q p a b a' b' := by
  fin_cases a <;> fin_cases b <;> fin_cases a' <;> fin_cases b' <;>
    simp [compress, leftPort_zero q p, rightPort_zero q p, cc, cup, cap, idt] <;> grind

theorem compress_zero_one (q p : R) (h : q * p = 1) (a b a' b' : Fin 2) :
    compress q p 0 1 a b a' b'
      = (q + p) ^ 2 * ((q + p) * (idt a a' * idt b b') - cc q p a b a' b') := by
  fin_cases a <;> fin_cases b <;> fin_cases a' <;> fin_cases b' <;>
    simp [compress, leftPort_zero q p, rightPort, right, rightT, cc, cup, cap, idt] <;> grind

theorem compress_one_zero (q p : R) (h : q * p = 1) (a b a' b' : Fin 2) :
    compress q p 1 0 a b a' b'
      = (q + p) ^ 2 * ((q + p) * (idt a a' * idt b b') - cc q p a b a' b') := by
  fin_cases a <;> fin_cases b <;> fin_cases a' <;> fin_cases b' <;>
    simp [compress, rightPort_zero q p, leftPort, left, leftT, cc, cup, cap, idt] <;> grind

theorem compress_one_one (q p : R) (h : q * p = 1) (a b a' b' : Fin 2) :
    compress q p 1 1 a b a' b'
      = (q + p) ^ 2 * ((q + p) * ((q + p) ^ 2 - 2) * (idt a a' * idt b b')
          + cc q p a b a' b') := by
  fin_cases a <;> fin_cases b <;> fin_cases a' <;> fin_cases b' <;>
    simp [compress, leftPort_one q p h, rightPort_one q p h, wt, cc, cup, cap, idt] <;> grind

end QOU.Nuclear.TwoNucleonBondCompression
