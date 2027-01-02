import QOU.Electromagnetism.ChargeOnLoops
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# The twenty curves as states with two letters

Turn every curve `a → b` so that the difference field is `e_a - e_b` on it. Then the sum field is
`e_a + e_b - 2/5`, the weight of the state with the two letters `a` and `b`. Statements are about the computed
table of `ChargeOnLoops`.

* `natural_cross`: with these directions `a → b` and `c → d` cross by `δ(a,d) - δ(b,c)`.
* `reverse_cross`: the exchange `a → b` to `b → a` changes the sign of every crossing number.
* `sum_charge`: with the charges `1, 0, -1/3, -1/3, -1/3` (times three) the sum is `3` on two letters of `V`,
  `2` or `-1` on a letter of `V` and one of `W`, and `-2` on two letters of `W`.
* `ninth_state`: `c₁ + c₃ + c₅ + c₇` has the sum weight of the state with the single letter `3`, with the other
  sign (times five).
* `shared_letter`: ordered pairs of curves that share exactly one letter: 120 cross and 120 do not.
* `link_ratio`: two quarks with a common letter cross with the ratio `q²`.
-/

namespace QOU.Electromagnetism.StatesOnCurves

open ZigzagLetters ChargeOnLoops

/-- Crossing number after turning the curves. -/
def nat (x y : Fin 20) : ℤ := sgn (arrow x) * sgn (arrow y) * cross x y

theorem natural_cross : ∀ x y : Fin 20, nat x y =
    (if (arrow x).1 = (arrow y).2 then 1 else 0) - (if (arrow x).2 = (arrow y).1 then 1 else 0) := by
  decide +kernel

theorem reverse_cross : ∀ x y x' y' : Fin 20, arrow x' = ((arrow x).2, (arrow x).1) →
    arrow y' = ((arrow y).2, (arrow y).1) → nat x' y' = -nat x y := by
  intro x y x' y' hx hy
  simp only [natural_cross, hx, hy]
  ring

/-- Three times the electric charge of a letter. -/
def charge3 : Fin 5 → ℤ := ![3, 0, -1, -1, -1]

def inV (a : Fin 5) : Bool := decide (a < 2)

theorem sum_charge : ∀ x : Fin 20,
    let s := charge3 (arrow x).1 + charge3 (arrow x).2
    (inV (arrow x).1 && inV (arrow x).2 → s = 3) ∧
    ((inV (arrow x).1 != inV (arrow x).2) → s = 2 ∨ s = -1) ∧
    (!inV (arrow x).1 && !inV (arrow x).2 → s = -2) := by decide +kernel

/-- Five times the sum weight of a curve, in the directions of the table. -/
def sumWeight (x : Fin 20) (i : Fin 5) : ℤ :=
  sgn (arrow x) * (5 * ((if i = (arrow x).1 then 1 else 0) + (if i = (arrow x).2 then 1 else 0)) - 2)

theorem ninth_state : ∀ i : Fin 5, sumWeight (base 0) i + sumWeight (base 2) i + sumWeight (base 4) i +
    sumWeight (base 6) i = -(5 * (if i = 3 then 1 else 0) - 1) := by decide +kernel

/-- Exactly one common letter. -/
def share (x y : Arrow) : Bool :=
  ((x.1 == y.1 || x.1 == y.2) != (x.2 == y.1 || x.2 == y.2))

theorem shared_letter :
    ((List.finRange 20).flatMap fun x => (List.finRange 20).filter fun y =>
      share (arrow x) (arrow y) && cross x y != 0).length = 120 ∧
    ((List.finRange 20).flatMap fun x => (List.finRange 20).filter fun y =>
      share (arrow x) (arrow y) && cross x y == 0).length = 120 ∧
    (∀ x y : Fin 20, cross x y ≠ 0 → share (arrow x) (arrow y) = true) := by decide +kernel

/-- **One link.** A quark is a letter of `V` and a letter of `W`. On two quarks with a common letter the strand of
that letter is symmetric, with the factor `s q`; the other one crosses by `g` with `(g - s q)(g + s q⁻¹) = 0`; the
turn of unlike strands gives `m`. If `m s² = 1` the crossing `x = m (s q) g` has the two factors `q²` and `-1`. -/
theorem link_ratio {R : Type*} [CommRing R] (s q q' m g : R) (hq : q * q' = 1) (hm : m * s ^ 2 = 1)
    (hg : (g - s * q) * (g + s * q') = 0) :
    (m * (s * q) * g - q ^ 2) * (m * (s * q) * g + 1) = 0 := by
  linear_combination (m * s * q) ^ 2 * hg +
    (m * s * q * g * (q ^ 2 - 1) + q ^ 2 * (m * s ^ 2 + 1)) * hm +
    (m ^ 2 * s ^ 4 * q ^ 2 - m ^ 2 * s ^ 3 * q * g) * hq

end QOU.Electromagnetism.StatesOnCurves
