/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Polylog.SymbolReflect
import Mathlib.Algebra.GroupWithZero.Commute
import Mathlib.Tactic.IntervalCases

/-!
# Letters of fractions of base elements

Most letters met in symbol computations are fractions `± Π Bᵢ ^ kᵢ / Π Bⱼ ^ lⱼ` of a fixed list
`B` of units. This file encodes such a fraction by plain data (`Frac`), so that its letter is the
formal combination `linF q` with no computation, and the difference of two fractions is again a
fraction as soon as one polynomial identity holds (`fv_sub`). With it:

* `Li_four_fv`: the symbol of `Li₄` of a fraction whose complement is a fraction;
* `I31_eq_evalS`: the symbol of `I_{3,1}(v, z)` from the letters of `v`, `z`, `v - z`, `v - 1` and
  `z - 1`;
* `FE.sumE`: a sum of structured formal symbols, and its value.
-/

set_option autoImplicit false

namespace MathlibExt.Polylog.Symbol

/-! ## Fractions -/

section Frac

variable {R : Type*} [CommRing R]

/-- `Π B_i ^ k` for a list of pairs `(i, k)`; an index past the end of `B` stands for `1`. -/
def pw (B : List R) (l : List (ℕ × ℕ)) : R := (l.map fun p => B.getD p.1 1 ^ p.2).prod

/-- The sign `1` for `0` and `-1` otherwise. -/
def sg : ℕ → R
  | 0 => 1
  | _ + 1 => -1

/-- A fraction `± Π B_i ^ k / Π B_j ^ l` of base elements, as `(sign, numerator, denominator)`. -/
abbrev Frac := ℕ × List (ℕ × ℕ) × List (ℕ × ℕ)

/-- The value of a fraction. -/
noncomputable def fv (B : List R) (q : Frac) : R :=
  sg q.1 * pw B q.2.1 * Ring.inverse (pw B q.2.2)

/-- The formal letter of a fraction. -/
def linF (q : Frac) : FLin :=
  q.2.1.map (fun p => ((p.2 : ℤ), p.1)) ++ q.2.2.map fun p => (-(p.2 : ℤ), p.1)

@[simp] theorem pw_nil (B : List R) : pw B [] = 1 := rfl

theorem pw_cons (B : List R) (p : ℕ × ℕ) (l : List (ℕ × ℕ)) :
    pw B (p :: l) = B.getD p.1 1 ^ p.2 * pw B l := rfl

theorem pw_append (B : List R) (l l' : List (ℕ × ℕ)) : pw B (l ++ l') = pw B l * pw B l' := by
  simp [pw]

@[simp] theorem sg_zero : (sg 0 : R) = 1 := rfl

@[simp] theorem sg_succ (n : ℕ) : (sg (n + 1) : R) = -1 := rfl

theorem isUnit_sg (n : ℕ) : IsUnit (sg n : R) := by
  cases n
  · exact isUnit_one
  · exact isUnit_one.neg

theorem evalL_append {R : Type*} [CommRing R] (b : ℕ → Letters R) (L L' : FLin) :
    evalL b (L ++ L') = evalL b L + evalL b L' := by
  simp [evalL]

theorem evalL_map_neg {R : Type*} [CommRing R] (b : ℕ → Letters R) (l : List (ℕ × ℕ)) :
    evalL b (l.map fun p => (-(p.2 : ℤ), p.1)) = -evalL b (l.map fun p => ((p.2 : ℤ), p.1)) := by
  induction l with
  | nil => simp [evalL]
  | cons p l ih =>
    simp only [evalL, List.map_cons, List.sum_cons, List.map_map] at ih ⊢
    rw [neg_add, ← ih, neg_smul]

@[simp] theorem fv_one (B : List R) : fv (B : List R) ((0, [], []) : Frac) = 1 := by
  simp [fv, Ring.inverse_one]

variable (B : List R) (hB : ∀ c ∈ B, IsUnit c)
include hB

theorem isUnit_getD (i : ℕ) : IsUnit (B.getD i 1) := by
  rw [List.getD_eq_getElem?_getD]
  cases h : B[i]? with
  | none => exact isUnit_one
  | some c => exact hB c (List.mem_of_getElem? h)

theorem isUnit_pw (l : List (ℕ × ℕ)) : IsUnit (pw B l) := by
  induction l with
  | nil => exact isUnit_one
  | cons p l ih => rw [pw_cons]; exact ((isUnit_getD B hB _).pow _).mul ih

theorem isUnit_fv (q : Frac) : IsUnit (fv B q) :=
  ((isUnit_sg _).mul (isUnit_pw B hB _)).mul (isUnit_ringInverse.2 (isUnit_pw B hB _))

/-- The difference of two fractions is the fraction over the product of the denominators whose
numerator is the cross difference. -/
theorem fv_sub_of (p q : Frac) (r : ℕ × List (ℕ × ℕ))
    (h : sg p.1 * pw B p.2.1 * pw B q.2.2 - sg q.1 * pw B q.2.1 * pw B p.2.2 = sg r.1 * pw B r.2) :
    fv B p - fv B q = fv B (r.1, r.2, p.2.2 ++ q.2.2) := by
  have rp := Ring.mul_inverse_cancel _ (isUnit_pw B hB p.2.2)
  have rq := Ring.mul_inverse_cancel _ (isUnit_pw B hB q.2.2)
  simp only [fv, pw_append, Ring.mul_inverse_rev]
  generalize Ring.inverse (pw B p.2.2) = ip at rp ⊢
  generalize Ring.inverse (pw B q.2.2) = iq at rq ⊢
  linear_combination (iq * ip) * h - (sg p.1 * pw B p.2.1 * ip) * rq +
    (sg q.1 * pw B q.2.1 * iq) * rp

theorem fv_sub_eq_zero (p q : Frac)
    (h : sg p.1 * pw B p.2.1 * pw B q.2.2 - sg q.1 * pw B q.2.1 * pw B p.2.2 = 0) :
    fv B p - fv B q = 0 := by
  have rp := Ring.mul_inverse_cancel _ (isUnit_pw B hB p.2.2)
  have rq := Ring.mul_inverse_cancel _ (isUnit_pw B hB q.2.2)
  simp only [fv]
  generalize Ring.inverse (pw B p.2.2) = ip at rp ⊢
  generalize Ring.inverse (pw B q.2.2) = iq at rq ⊢
  linear_combination (iq * ip) * h - (sg p.1 * pw B p.2.1 * ip) * rq +
    (sg q.1 * pw B q.2.1 * iq) * rp

/-- The complement `1 - a` of a fraction `a = ± P / Q` is the fraction `± N / Q` when
`Q ∓ P = ± N`. -/
theorem one_sub_fv (a : Frac) (r : ℕ × List (ℕ × ℕ))
    (h : pw B a.2.2 - sg a.1 * pw B a.2.1 = sg r.1 * pw B r.2) :
    1 - fv B a = fv B (r.1, r.2, a.2.2) := by
  rw [← fv_one B, fv_sub_of B hB _ a r (by simpa using h)]
  rfl

variable [DecidablePred (IsUnit : R → Prop)]

/-- The base letters of `B`. -/
noncomputable def bL : ℕ → Letters R := fun i => letter (B.getD i 1)

omit hB in
theorem letter_sg (n : ℕ) : letter (sg n : R) = 0 := by
  cases n
  · exact letter_one
  · exact letter_neg_one

theorem letter_pw (l : List (ℕ × ℕ)) :
    letter (pw B l) = evalL (bL B) (l.map fun p => ((p.2 : ℤ), p.1)) := by
  induction l with
  | nil => simp [evalL]
  | cons p l ih =>
    rw [pw_cons, letter_mul ((isUnit_getD B hB _).pow _) (isUnit_pw B hB _),
      letter_pow (isUnit_getD B hB _), ih]
    simp [evalL, bL, natCast_zsmul]

theorem letter_fv (q : Frac) : letter (fv B q) = evalL (bL B) (linF q) := by
  have hu := isUnit_pw B hB q.2.2
  rw [fv, letter_mul ((isUnit_sg _).mul (isUnit_pw B hB _)) (isUnit_ringInverse.2 hu),
    letter_mul (isUnit_sg _) (isUnit_pw B hB _), letter_sg,
    letter_inv_of_mul (Ring.mul_inverse_cancel _ hu), letter_pw B hB, letter_pw B hB, linF,
    evalL_append, evalL_map_neg, zero_add]

/-- The symbol of `Li₄` of a fraction `a = ± P / Q` with `Q ∓ P = ± N`. -/
theorem Li_four_fv (a : Frac) (r : ℕ × List (ℕ × ℕ))
    (h : pw B a.2.2 - sg a.1 * pw B a.2.1 = sg r.1 * pw B r.2) :
    Li 4 (fv B a) = evalS (bL B) (li4F (linF (r.1, r.2, a.2.2)) (linF a)) := by
  have e1 := one_sub_fv B hB a r h
  refine Li_four_eq_evalS (bL B) (isUnit_fv B hB a) (e1 ▸ isUnit_fv B hB _) ?_ (letter_fv B hB a)
  rw [e1, letter_fv B hB]

end Frac

/-! ## `I_{3,1}` -/

section I31

/-- The class of a position of `[0, v, 0, 0, z, 1]` (and the point `0` past the end):
`0`, `v`, `z` or `1`. -/
def i31cls : ℕ → ℕ
  | 1 => 1
  | 4 => 2
  | 5 => 3
  | _ => 0

/-- The formal letter of the difference of two of the points `0, v, z, 1`. -/
def i31pick (Lv Lz Lvz Lv1 Lz1 : FLin) : ℕ → ℕ → FLin
  | 0, 1 => Lv | 1, 0 => Lv
  | 0, 2 => Lz | 2, 0 => Lz
  | 1, 2 => Lvz | 2, 1 => Lvz
  | 1, 3 => Lv1 | 3, 1 => Lv1
  | 2, 3 => Lz1 | 3, 2 => Lz1
  | _, _ => []

/-- The formal symbol of `I_{3,1}(v, z)`, from the formal letters of `v`, `z`, `v - z`, `v - 1`,
`z - 1`. -/
def i31F (Lv Lz Lvz Lv1 Lz1 : FLin) : FSym :=
  gsymF (fun i j => i31pick Lv Lz Lvz Lv1 Lz1 (i31cls i) (i31cls j)) 6

variable {R : Type*} [CommRing R] [DecidablePred (IsUnit : R → Prop)] (b : ℕ → Letters R)

theorem I31_eq_evalS {v z : R} {Lv Lz Lvz Lv1 Lz1 : FLin} (ev : letter v = evalL b Lv)
    (ez : letter z = evalL b Lz) (evz : letter (v - z) = evalL b Lvz)
    (ev1 : letter (v - 1) = evalL b Lv1) (ez1 : letter (z - 1) = evalL b Lz1) :
    I31 v z = evalS b (i31F Lv Lz Lvz Lv1 Lz1) := by
  have ezv : letter (z - v) = evalL b Lvz := by rw [← neg_sub, letter_neg, evz]
  have e1v : letter (1 - v) = evalL b Lv1 := by rw [← neg_sub, letter_neg, ev1]
  have e1z : letter (1 - z) = evalL b Lz1 := by rw [← neg_sub, letter_neg, ez1]
  have e0 : evalL b [] = 0 := rfl
  rw [I31, gsym_eq_evalS b _ _ fun i j hi hj => ?_]
  · rfl
  simp only [List.length_cons, List.length_nil, Nat.reduceAdd] at hi hj
  interval_cases i <;> interval_cases j <;>
    simp [i31cls, i31pick, ev, ez, evz, ev1, ez1, ezv, e1v, e1z, e0]

end I31

/-! ## Sums of structured formal symbols -/

namespace FE

/-- The sum of a list of structured formal symbols. -/
def sumE : List FE → FE
  | [] => raw 0 []
  | [A] => A
  | A :: l => add A (sumE l)

theorem evalS_sumE {R : Type*} [CommRing R] (b : ℕ → Letters R) :
    ∀ l : List FE, evalS b (expand (sumE l)) = (l.map fun A => evalS b (expand A)).sum
  | [] => rfl
  | [A] => by simp [sumE]
  | A :: B :: l => by
    show evalS b (expand (add A (sumE (B :: l)))) = _
    rw [expand, evalS_append, evalS_sumE b (B :: l)]
    simp

/-- `Li₄` as a structured formal symbol. -/
def li4E (L1 L : FLin) : FE := smul (-1) (mul (lin L1) (mul (lin L) (mul (lin L) (lin L))))

theorem expand_li4E (L1 L : FLin) : expand (li4E L1 L) = li4F L1 L := rfl

end FE

end MathlibExt.Polylog.Symbol
