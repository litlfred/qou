import QOU.Electromagnetism.ZigzagLetters
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The charge of an arrow is a flat field on the loops

The twenty shortest curves of Bring's surface are the arrows `a → b` on five letters. Their signed
intersection numbers `cross` are the output of an exact computation (`zigzag_letters.py`), not a theorem
here. Eight of them, `base`, form a chain of arrows between `{0, 1}` and `{2, 3, 4}`.

* `cross_meets`: two arrows have intersection number `±1` when they meet in the sense of letters, else `0`.
* `base_unimodular`: the intersection numbers of `base` have an inverse over the integers, so `base` is a
  basis of the loops.
* `expand_cross`: `coef` writes each arrow in this basis.
* `field_linear`: the values `sgn(a → b) (e_a - e_b)` respect these relations. So they define one linear map
  from the loops to the letters.
* `field_charge`: hence for any five charges `w` of the letters there is a linear function on the loops with
  the value `±(w_a - w_b)` on `a → b`.
* `field_unique`: up to one common sign there is no other choice of signs for the difference.
* `sum_field_linear`: with the same signs the *sum* `e_a + e_b - (2/5)(e₀ + … + e₄)` is linear on the loops
  too (cleared by `5`). So the difference is a choice, and for it arrows between letters of equal charge
  are not seen; for the sum they are.
* `ninth_field`: the loop `c₁ + c₃ + c₅ + c₇` has the value `e₀ + e₁ - e₂ - e₄`.
-/

namespace QOU.Electromagnetism.ChargeOnLoops

open ZigzagLetters

def arrows : Array Arrow := #[(0, 1), (0, 2), (0, 3), (0, 4), (1, 0), (1, 2), (1, 3), (1, 4), (2, 0), (2, 1), (2, 3), (2, 4), (3, 0), (3, 1), (3, 2), (3, 4), (4, 0), (4, 1), (4, 2), (4, 3)]

def crossTable : Array (Array ℤ) := #[#[0, 0, 0, 0, 0, -1, 1, -1, 1, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0],
  #[0, 0, 0, 0, 1, 0, 0, 0, 0, -1, 1, -1, 1, 0, 0, 0, -1, 0, 0, 0],
  #[0, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, -1, 1, -1, 1, 0, 0, 0],
  #[0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, -1, 1, -1],
  #[0, -1, 1, -1, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0],
  #[1, 0, 0, 0, 0, 0, 0, 0, -1, 0, -1, 1, 0, 1, 0, 0, 0, -1, 0, 0],
  #[-1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -1, 0, -1, 1, 0, 1, 0, 0],
  #[1, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, -1, 0, -1, 1],
  #[-1, 0, -1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 1, 0],
  #[0, 1, 0, 0, -1, 0, -1, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0],
  #[0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, -1, 0, -1, 0, 0, 1, 0],
  #[0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, -1, 0, -1],
  #[1, -1, 0, -1, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 1],
  #[0, 0, 1, 0, 1, -1, 0, -1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, -1],
  #[0, 0, -1, 0, 0, 0, 1, 0, 1, -1, 0, -1, 0, 0, 0, 0, 0, 0, 0, 1],
  #[0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0, 0, -1, 1, -1, 0],
  #[-1, 1, -1, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, 0],
  #[0, 0, 0, 1, -1, 1, -1, 0, 0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 0],
  #[0, 0, 0, -1, 0, 0, 0, 1, -1, 1, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0],
  #[0, 0, 0, 1, 0, 0, 0, -1, 0, 0, 0, 1, -1, 1, -1, 0, 0, 0, 0, 0]]

def coefTable : Array (Array ℤ) := #[#[-1, 0, -1, -1, -1, 1, 0, 1],
  #[1, 0, 0, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0, 1, 0],
  #[0, 0, 0, 0, 1, 0, 0, 0],
  #[1, -1, 2, 1, 1, -2, 1, -1],
  #[-1, 0, -1, 0, 0, 0, -1, 0],
  #[0, 0, 1, 0, 0, 0, 0, 0],
  #[0, 0, -1, 0, -1, 0, -1, 0],
  #[0, 0, 0, 0, 0, 1, 0, 0],
  #[0, 1, 0, 0, 0, 0, 0, 0],
  #[1, -1, 1, 1, 1, -1, 1, -1],
  #[-1, 1, -1, -1, 0, 1, 0, 1],
  #[0, -1, 0, 0, 0, -1, 0, -1],
  #[0, 0, 0, 0, 0, 0, 0, 1],
  #[0, 0, -1, -1, -1, 1, 0, 0],
  #[1, 0, 1, 1, 0, -1, 0, 0],
  #[0, 1, 0, -1, 0, 1, 0, 0],
  #[0, 0, 0, 1, 0, 0, 0, 0],
  #[0, 0, 1, 0, 1, -1, 0, -1],
  #[-1, 0, -1, 0, -1, 1, -1, 1]]

def inverseTable : Array (Array ℤ) := #[#[0, 1, 0, -1, 0, 1, 0, 1],
  #[-1, 0, 0, 0, 0, 0, 0, 0],
  #[0, 0, 0, -1, 0, 1, 0, 1],
  #[1, 0, 1, 0, 0, 0, 0, 0],
  #[0, 0, 0, 0, 0, 1, 0, 1],
  #[-1, 0, -1, 0, -1, 0, 0, 0],
  #[0, 0, 0, 0, 0, 0, 0, 1],
  #[-1, 0, -1, 0, -1, 0, -1, 0]]

/-- The arrow number `x`, in the order of the letters. -/
def arrow (x : Fin 20) : Arrow := arrows.getD x (0, 0)

/-- Signed intersection number (computed data). -/
def cross (x y : Fin 20) : ℤ := (crossTable.getD x #[]).getD y 0

/-- Coefficient of the base curve `a` in the curve `x`. -/
def coef (x : Fin 20) (a : Fin 8) : ℤ := (coefTable.getD x #[]).getD a 0

def inverse (a b : Fin 8) : ℤ := (inverseTable.getD a #[]).getD b 0

/-- The chain 0 → 2, 2 → 1, 1 → 3, 4 → 1, 0 → 4, 2 → 0, 0 → 3, 3 → 1. -/
def base : Fin 8 → Fin 20 := ![1, 9, 6, 17, 3, 8, 2, 13]

def sum8 (f : Fin 8 → ℤ) : ℤ := f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7

def sum5 (f : Fin 5 → ℤ) : ℤ := f 0 + f 1 + f 2 + f 3 + f 4

/-- The sign of an arrow: `(-1)^(a+b)`, and one more sign if `b < a`. -/
def sgn (x : Arrow) : ℤ :=
  (if (x.1.val + x.2.val) % 2 = 0 then 1 else -1) * (if x.1 < x.2 then 1 else -1)

theorem arrows_all : ∀ a b : Fin 5, a ≠ b → ∃ x : Fin 20, arrow x = (a, b) := by decide +kernel

theorem cross_meets : ∀ x y : Fin 20,
    cross x y = -cross y x ∧ (if meets (arrow x) (arrow y) then cross x y * cross x y = 1
      else cross x y = 0) := by decide +kernel

theorem base_unimodular : ∀ a c : Fin 8,
    sum8 (fun b => cross (base a) (base b) * inverse b c) = if a = c then 1 else 0 := by decide +kernel

/-- **Every arrow in the basis**, tested against all twenty. -/
theorem expand_cross : ∀ x y : Fin 20, cross x y = sum8 fun a => coef x a * cross (base a) y := by
  decide +kernel

/-- **The signed roots respect the relations between the loops.** -/
theorem field_linear : ∀ (x : Fin 20) (i : Fin 5), sgn (arrow x) * root (arrow x) i =
    sum8 fun a => coef x a * (sgn (arrow (base a)) * root (arrow (base a)) i) := by decide +kernel

theorem root_charge (w : Fin 5 → ℤ) : ∀ x : Arrow,
    sum5 (fun i => w i * root x i) = w x.1 - w x.2 := by
  rintro ⟨a, b⟩
  fin_cases a <;> fin_cases b <;> simp [sum5, root] <;> ring

/-- **Any five charges of the letters give a linear function on the loops**, with the value
`±(w_a - w_b)` on `a → b`. In particular it vanishes on arrows between letters of equal charge. -/
theorem field_charge (w : Fin 5 → ℤ) (x : Fin 20) :
    sgn (arrow x) * (w (arrow x).1 - w (arrow x).2) =
      sum8 fun a => coef x a * (sgn (arrow (base a)) * (w (arrow (base a)).1 - w (arrow (base a)).2)) := by
  have h := field_linear x
  simp only [← root_charge w]
  simp only [sum5, sum8] at h ⊢
  linear_combination w 0 * h 0 + w 1 * h 1 + w 2 * h 2 + w 3 * h 3 + w 4 * h 4

/-- **A second field:** the sum of the two letters, less its mean, with the same signs; times `5`. -/
theorem sum_field_linear : ∀ (x : Fin 20) (i : Fin 5),
    sgn (arrow x) * (5 * ((if i = (arrow x).1 then 1 else 0) + (if i = (arrow x).2 then 1 else 0)) - 2) =
      sum8 fun a => coef x a * (sgn (arrow (base a)) *
        (5 * ((if i = (arrow (base a)).1 then 1 else 0) + (if i = (arrow (base a)).2 then 1 else 0)) - 2)) := by
  decide +kernel

def sg (b : Bool) : ℤ := if b then 1 else -1

/-- The value on `x` of the linear map with signs `s` on the basis. -/
def image (s : Fin 8 → Bool) (x : Fin 20) (i : Fin 5) : ℤ :=
  sum8 fun a => coef x a * (sg (s a) * root (arrow (base a)) i)

/-- **The signs are unique up to one common sign.** -/
theorem field_unique : ∀ s : Fin 8 → Bool,
    (∀ x, (∀ i, image s x i = root (arrow x) i) ∨ (∀ i, image s x i = -root (arrow x) i)) →
    (∀ a, sg (s a) = sgn (arrow (base a))) ∨ (∀ a, sg (s a) = -sgn (arrow (base a))) := by
  decide +kernel

/-- **The ninth curve** carries both letters of the two and, with the other sign, two of the three. -/
theorem ninth_field : ∀ i : Fin 5,
    sgn (arrow (base 0)) * root (arrow (base 0)) i + sgn (arrow (base 2)) * root (arrow (base 2)) i +
      sgn (arrow (base 4)) * root (arrow (base 4)) i + sgn (arrow (base 6)) * root (arrow (base 6)) i =
    (![1, 1, -1, 0, -1] : Fin 5 → ℤ) i := by decide +kernel

end QOU.Electromagnetism.ChargeOnLoops
