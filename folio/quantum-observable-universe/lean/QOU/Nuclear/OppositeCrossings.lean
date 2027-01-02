/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Spins and isospins that cross with opposite signs (bean qou-6ldx)

Three strands with two states each have total spin one half in two ways. On these two ways the crossings of neighbours are `q - U₁` and
`q - U₂`, in the basis where `U₁` and `U₂` are `(q + p, 1; 0, 0)` and `(0, 0; 1, q + p)`. Here `p` is the inverse of `q`. Spin one half and isospin one half together
have four ways, `ψ i j`.

* `opp`: the crossing acts on the spins and its inverse on the isospins. `nucleon_fixed`: a state is fixed by both crossings.
* `same`: the crossing acts on both. `same_minus`: a state is multiplied by `-1` by both crossings. `same_not_fixed`: no state but zero is
  fixed by both, unless `q² = 1`.
* `middle`: an inequality for three nucleons with two bonds, used in the note.
-/

namespace QOU.Nuclear.OppositeCrossings

variable {R : Type*} [CommRing R]

/-- `U₁` (`k = 0`) and `U₂` (`k = 1`) on a pair of coefficients. -/
def cup (t : R) (k : Fin 2) (f : Fin 2 → R) : Fin 2 → R := fun i =>
  if i = k then (if k = 0 then t * f 0 + f 1 else f 0 + t * f 1) else 0

/-- `x - U` on the spin index. -/
def onSpin (x t : R) (k : Fin 2) (ψ : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R := fun i j =>
  x * ψ i j - cup t k (fun i => ψ i j) i

/-- `x - U` on the isospin index. -/
def onIso (x t : R) (k : Fin 2) (ψ : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R := fun i j =>
  x * ψ i j - cup t k (fun j => ψ i j) j

/-- `p - U` is the inverse of the crossing `q - U`. -/
theorem onIso_inv {q p : R} (h : q * p = 1) (k : Fin 2) (ψ : Fin 2 → Fin 2 → R) (i j : Fin 2) :
    onIso p (q + p) k (onIso q (q + p) k ψ) i j = ψ i j := by
  fin_cases k <;> fin_cases i <;> fin_cases j <;> simp [onIso, cup] <;> linear_combination (ψ _ _) * h

def opp (q p : R) (k : Fin 2) (ψ : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R := onSpin q (q + p) k (onIso p (q + p) k ψ)

def same (q p : R) (k : Fin 2) (ψ : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R := onSpin q (q + p) k (onIso q (q + p) k ψ)

/-- The nucleon: `q + p` on equal ways and `-1` on unequal ones. -/
def nucleon (q p : R) : Fin 2 → Fin 2 → R := fun i j => if i = j then q + p else -1

/-- **With opposite signs the nucleon is unchanged by the crossings of its own strands.** -/
theorem nucleon_fixed {q p : R} (h : q * p = 1) (k i j : Fin 2) : opp q p k (nucleon q p) i j = nucleon q p i j := by
  fin_cases k <;> fin_cases i <;> fin_cases j <;> simp [opp, onSpin, onIso, cup, nucleon] <;>
    first | ring1 | linear_combination h | linear_combination (-1 : R) * h | linear_combination (q + p) * h

/-- With equal signs the state `(0, 1; -1, 0)` is multiplied by `-1`. -/
theorem same_minus {q p : R} (h : q * p = 1) (k i j : Fin 2) :
    same q p k (fun i j => if i = j then 0 else if i = 0 then 1 else -1) i j =
      -(if i = j then 0 else if i = 0 then 1 else -1) := by
  fin_cases k <;> fin_cases i <;> fin_cases j <;> simp [same, onSpin, onIso, cup] <;>
    first | ring1 | linear_combination h | linear_combination (-1 : R) * h

/-- **With equal signs nothing but zero is unchanged**, when `q² - 1` and `2` are not zero. -/
theorem same_not_fixed [NoZeroDivisors R] {q p : R} (h : q * p = 1) (hq : q ^ 2 - 1 ≠ 0) (h2 : (2 : R) ≠ 0)
    {ψ : Fin 2 → Fin 2 → R} (hψ : ∀ k i j, same q p k ψ i j = ψ i j) : ψ = 0 := by
  have a := hψ 0 1 1
  have b := hψ 1 0 0
  have c := hψ 0 0 1
  have d := hψ 0 1 0
  simp [same, onSpin, onIso, cup] at a b c d
  have a' : ψ 1 1 = 0 := (mul_eq_zero.mp (show (q ^ 2 - 1) * ψ 1 1 = 0 by linear_combination a)).resolve_left hq
  have b' : ψ 0 0 = 0 := (mul_eq_zero.mp (show (q ^ 2 - 1) * ψ 0 0 = 0 by linear_combination b)).resolve_left hq
  have c' : ψ 0 1 = 0 := (mul_eq_zero.mp (show 2 * ψ 0 1 = 0 by
    linear_combination -c - ψ 0 1 * h - q * a')).resolve_left h2
  have d' : ψ 1 0 = 0 := (mul_eq_zero.mp (show 2 * ψ 1 0 = 0 by
    linear_combination -d - ψ 1 0 * h - q * a')).resolve_left h2
  funext i j
  fin_cases i <;> fin_cases j <;> assumption

/-- The same inequality as in the note: at `y = w + 2` the quadratic of two bonds is `2 - w`. -/
theorem middle [LinearOrder R] [IsStrictOrderedRing R] {w : R} (hw : 2 < w) : (w + 2) ^ 2 - (w + 3) * (w + 2) + 4 < 0 := by
  linarith [show (w + 2) ^ 2 - (w + 3) * (w + 2) + 4 = 2 - w by ring]

end QOU.Nuclear.OppositeCrossings
