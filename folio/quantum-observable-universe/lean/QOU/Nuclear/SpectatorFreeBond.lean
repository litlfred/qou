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
# Only at `q = 1` can a bond rule ignore the nucleons in between

Four strands of spin one half with total spin zero have a plane of states. A bond of two of them
acts on this plane as a self-adjoint operator.

* `Op`: the self-adjoint operator `t + x σ₁ + y σ₂ + z σ₃` on a plane with complex coordinates.
* `Op.tr`, `Op.det`: the sum and the product of its two values.
* `Rule`: bonds for all pairs of four strands, such that one bond has the same values for every
  pair, two bonds that share a strand have a sum with the same values for every three strands, and
  neighbours have the usual bond `β U`, with loop value `q + p`.
* `no_rule`: a rule with `q p = 1`, `q > 0` and `β ≠ 0` has `q = 1`.
* `rule_at_one`: at `q = 1` there is one.
* `cup_cup`, `cup_sum`: the cups on the plane, which give the usual bond of neighbours.
-/

namespace QOU.Nuclear.SpectatorFreeBond

/-- The operator `t + x σ₁ + y σ₂ + z σ₃`, with the entries `t + z`, `x - iy`, `x + iy`, `t - z`. -/
@[ext] structure Op (R : Type*) where
  /-- half of the trace -/
  t : R
  /-- first coordinate -/
  x : R
  /-- second coordinate -/
  y : R
  /-- third coordinate -/
  z : R

variable {R : Type*} [CommRing R]

namespace Op

/-- The sum of two operators. -/
def add (a b : Op R) : Op R := ⟨a.t + b.t, a.x + b.x, a.y + b.y, a.z + b.z⟩

/-- The sum of the two values. -/
def tr (a : Op R) : R := (a.t + a.z) + (a.t - a.z)

/-- The product of the two values: `(t + z)(t - z) - (x - iy)(x + iy)`. -/
def det (a : Op R) : R := (a.t + a.z) * (a.t - a.z) - (a.x ^ 2 + a.y ^ 2)

end Op

/-- Bonds `B i j`, `i < j`, for four strands in a row, numbered from `0`. -/
structure Rule (q p β : R) (B : Fin 4 → Fin 4 → Op R) : Prop where
  /-- One bond has the values `β (q + p)` and `0`, for every pair. -/
  one_tr : ∀ i j, i < j → (B i j).tr = β * (q + p)
  one_det : ∀ i j, i < j → (B i j).det = 0
  /-- Bonds `ij` and `jk`: the values of the sum do not depend on the three strands. -/
  chain : ∀ i j k i' j' k', i < j → j < k → i' < j' → j' < k' →
    ((B i j).add (B j k)).det = ((B i' j').add (B j' k')).det
  /-- Bonds `ij` and `ik`. -/
  left : ∀ i j k i' j' k', i < j → j < k → i' < j' → j' < k' →
    ((B i j).add (B i k)).det = ((B i' j').add (B i' k')).det
  /-- Bonds `ik` and `jk`. -/
  right : ∀ i j k i' j' k', i < j → j < k → i' < j' → j' < k' →
    ((B i k).add (B j k)).det = ((B i' k').add (B j' k')).det
  /-- With total spin zero, the first and the last pair have the same bond. -/
  ends : B 0 1 = B 2 3
  /-- The usual bonds `β U₁` and `β U₂` of neighbours: the product of the values of their sum. -/
  near : ((B 0 1).add (B 1 2)).det = β ^ 2 * ((q + p) ^ 2 - 1)

/-- Three coordinate vectors with equal lengths and equal products: four times the square of their
sum, from the values of the bonds. -/
theorem sum_sq {q p β : R} {B : Fin 4 → Fin 4 → Op R} (h : Rule q p β B) :
    4 * (((B 0 1).x + (B 1 2).x + (B 0 2).x) ^ 2 + ((B 0 1).y + (B 1 2).y + (B 0 2).y) ^ 2
      + ((B 0 1).z + (B 1 2).z + (B 0 2).z) ^ 2) = 3 * β ^ 2 * (4 - (q + p) ^ 2) := by
  have t1 := h.one_tr 0 1 (by decide)
  have t2 := h.one_tr 1 2 (by decide)
  have t3 := h.one_tr 0 2 (by decide)
  have t4 := h.one_tr 1 3 (by decide)
  have d1 := h.one_det 0 1 (by decide)
  have d2 := h.one_det 1 2 (by decide)
  have d3 := h.one_det 0 2 (by decide)
  have n := h.near
  have c1 := h.chain 0 2 3 0 1 2 (by decide) (by decide) (by decide) (by decide)
  have c2 := h.chain 0 1 3 0 1 2 (by decide) (by decide) (by decide) (by decide)
  have r1 := h.right 0 1 2 1 2 3 (by decide) (by decide) (by decide) (by decide)
  rw [← h.ends] at c1 r1
  generalize B 0 1 = a at *
  generalize B 1 2 = b at *
  generalize B 0 2 = c at *
  generalize B 1 3 = d at *
  simp only [Op.tr, Op.det, Op.add] at *
  linear_combination (-12 : R) * n - 4 * c1 - 4 * c2 - 4 * r1 + 4 * d1 + 4 * d2 + 4 * d3
    + ((q+p)*β + 2*a.t + 4*b.t + 4*c.t) * t1 + (3*(q+p)*β + 2*b.t + 4*c.t) * t2 + (5*(q+p)*β + 2*c.t) * t3

/-- **No such rule for `q ≠ 1`.** -/
theorem no_rule [LinearOrder R] [IsStrictOrderedRing R] {q p β : R} {B : Fin 4 → Fin 4 → Op R}
    (h : Rule q p β B) (hq : 0 < q) (hqp : q * p = 1) (hβ : β ≠ 0) : q = 1 := by
  have hb : 0 < β ^ 2 := by positivity
  have sq : 0 ≤ β ^ 2 * (4 - (q + p) ^ 2) := by
    have key := sum_sq h
    have : 0 ≤ 3 * β ^ 2 * (4 - (q + p) ^ 2) := by rw [← key]; positivity
    linarith
  have h4 : 0 ≤ 4 - (q + p) ^ 2 := nonneg_of_mul_nonneg_right sq hb
  have h2 : (q - p) ^ 2 ≤ 0 := by
    have r : (q - p) ^ 2 = (q + p) ^ 2 - 4 * (q * p) := by ring
    rw [r, hqp]; linarith
  have e : q = p := sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp (le_antisymm h2 (sq_nonneg _)))
  subst e
  have f : (q - 1) * (q + 1) = 0 := by linear_combination hqp
  rcases mul_eq_zero.mp f with f | f
  · exact sub_eq_zero.mp f
  · linarith

/-- Three bonds at equal angles: `12` and `34`, `23` and `14`, `13` and `24`. -/
def B3 (r : R) (i j : Fin 4) : Op R :=
  if (i = 0 ∧ j = 1) ∨ (i = 2 ∧ j = 3) then ⟨2, 2, 0, 0⟩
  else if (i = 1 ∧ j = 2) ∨ (i = 0 ∧ j = 3) then ⟨2, -1, r, 0⟩ else ⟨2, -1, -r, 0⟩

/-- **At `q = 1` there is such a rule.** It needs a square root of three: the three bonds of three
strands are at equal angles. -/
theorem rule_at_one {r : R} (hr : r ^ 2 = 3) : ∃ B : Fin 4 → Fin 4 → Op R, Rule 1 1 2 B := by
  refine ⟨B3 r, ?_⟩
  constructor
  · intro i j hij; fin_cases i <;> fin_cases j <;> simp at hij <;> simp [B3, Op.tr] <;> ring
  · intro i j hij; fin_cases i <;> fin_cases j <;> simp at hij <;> simp [B3, Op.det, hr] <;> ring
  · intro i j k i' j' k' h1 h2 h3 h4
    have e : ∀ i j k : Fin 4, i < j → j < k → ((B3 r i j).add (B3 r j k)).det = 12 := by
      intro i j k h1 h2
      fin_cases i <;> fin_cases j <;> simp at h1 <;> fin_cases k <;> simp at h2 <;>
        simp [B3, Op.det, Op.add] <;> first | linear_combination (0 : R) * hr | linear_combination (-1 : R) * hr
    exact (e i j k h1 h2).trans (e i' j' k' h3 h4).symm
  · intro i j k i' j' k' h1 h2 h3 h4
    have e : ∀ i j k : Fin 4, i < j → j < k → ((B3 r i j).add (B3 r i k)).det = 12 := by
      intro i j k h1 h2
      fin_cases i <;> fin_cases j <;> simp at h1 <;> fin_cases k <;> simp at h2 <;>
        simp [B3, Op.det, Op.add] <;> first | linear_combination (0 : R) * hr | linear_combination (-1 : R) * hr
    exact (e i j k h1 h2).trans (e i' j' k' h3 h4).symm
  · intro i j k i' j' k' h1 h2 h3 h4
    have e : ∀ i j k : Fin 4, i < j → j < k → ((B3 r i k).add (B3 r j k)).det = 12 := by
      intro i j k h1 h2
      fin_cases i <;> fin_cases j <;> simp at h1 <;> fin_cases k <;> simp at h2 <;>
        simp [B3, Op.det, Op.add] <;> first | linear_combination (0 : R) * hr | linear_combination (-1 : R) * hr
    exact (e i j k h1 h2).trans (e i' j' k' h3 h4).symm
  · simp [B3]
  · simp [B3, Op.det, Op.add]; linear_combination (-1 : R) * hr

/-- The cups `U₁` and `U₂` on the plane, in the two ways to join four strands in pairs: first
`12, 34`, then `14, 23`. The cup of the strands `3, 4` is `U₁`. -/
def cup (t : R) (k : Fin 2) (f : Fin 2 → R) : Fin 2 → R := fun i =>
  if i = k then (if k = 0 then t * f 0 + f 1 else f 0 + t * f 1) else 0

theorem cup_cup (t : R) (f : Fin 2 → R) :
    cup t 0 (cup t 1 (cup t 0 f)) = cup t 0 f ∧ cup t 1 (cup t 0 (cup t 1 f)) = cup t 1 f := by
  constructor <;> funext i <;> fin_cases i <;> simp [cup]

/-- `S = U₁ + U₂` satisfies `S² - 2t S + (t² - 1) = 0`: the sum of its values is `2t`, and their
product is `t² - 1`. -/
theorem cup_sum (t : R) (f : Fin 2 → R) :
    (fun i => cup t 0 (cup t 0 f + cup t 1 f) i + cup t 1 (cup t 0 f + cup t 1 f) i
      - 2 * t * (cup t 0 f i + cup t 1 f i) + (t ^ 2 - 1) * f i) = 0 := by
  funext i; fin_cases i <;> simp [cup] <;> ring

end QOU.Nuclear.SpectatorFreeBond
