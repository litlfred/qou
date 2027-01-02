import QOU.InformationTheory.UniversalGates.Circuits
import Mathlib.Algebra.Order.Ring.Abs

/-!
# Real gates on one wire

A real gate on one wire is a rotation or a reflection. The controlled NOT followed by a rotation of
both wires keeps a plane, in which it turns by an angle of cosine `c ^ 2`.

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.InformationTheory.ToffoliHadamard.Universal

variable {R : Type*} [CommRing R]

/-- The rotation with cosine `c` and sine `s`. -/
def rotGate (c s : R) : Bool → Bool → R := fun x y => if x = y then c else if y then -s else s

/-- The reflection with cosine `c` and sine `s`: the rotation after the sign change of `|1⟩`. -/
def reflGate (c s : R) : Bool → Bool → R := fun x y =>
  if x = y then (if x then -c else c) else s

lemma wireKernel_rot {n : ℕ} (c s : R) (i : Fin n) :
    wireKernel (rotGate c s) i = rotKernel c s i := rfl

/-- A real gate on one wire is a rotation or a reflection. -/
lemma rot_or_refl [IsDomain R] {S : Bool → Bool → R} (hS : IsRealGate S) :
    ∃ c s : R, c ^ 2 + s ^ 2 = 1 ∧ (S = rotGate c s ∨ S = reflGate c s) := by
  have h1 := hS false false
  have h2 := hS false true
  have h3 := hS true true
  simp only [Fintype.sum_bool, if_true, reduceCtorEq, if_false] at h1 h2 h3
  refine ⟨S false false, S true false, by linear_combination h1, ?_⟩
  set p := S false false with hp
  set r := S true false with hr
  set q := S false true with hq
  set t := S true true with ht
  have hd : (p * t - r * q - 1) * (p * t - r * q + 1) = 0 := by
    linear_combination (q * q + t * t) * h1 + h3 - (p * q + r * t) * h2
  have e1 : q = -r * (p * t - r * q) := by linear_combination (-q) * h1 + p * h2
  have e2 : t = p * (p * t - r * q) := by linear_combination (-t) * h1 + r * h2
  rcases mul_eq_zero.1 hd with h | h
  · left
    funext x y
    cases x <;> cases y <;> simp only [rotGate, if_true, if_false, reduceCtorEq]
    · exact hp.symm
    · rw [← hq]; linear_combination e1 - r * h
    · exact hr.symm
    · rw [← ht]; linear_combination e2 + p * h
  · right
    funext x y
    cases x <;> cases y <;> simp only [reflGate, if_true, if_false, reduceCtorEq]
    · exact hp.symm
    · rw [← hq]; linear_combination e1 - r * h
    · exact hr.symm
    · rw [← ht]; linear_combination e2 + p * h

lemma preserves_of {S : Bool → Bool → R}
    (h : (S true false = 0 ∧ S false true = 0) ∨ (S false false = 0 ∧ S true true = 0)) :
    PreservesBasis S := by
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · intro y; refine ⟨y, fun z hz => ?_⟩
    cases y <;> cases z <;> simp_all
  · intro y; refine ⟨!y, fun z hz => ?_⟩
    cases y <;> cases z <;> simp_all

/-- The condition of Theorem 1.2: the gate is a rotation by an angle that is not a multiple of an
eighth of a turn. -/
lemma rot_of_sq [IsDomain R] {S : Bool → Bool → R} (hS : IsRealGate S)
    (h : ¬ PreservesBasis (sq S)) :
    ∃ c s : R, c ^ 2 + s ^ 2 = 1 ∧ S = rotGate c s ∧ c ≠ 0 ∧ s ≠ 0 ∧ c ^ 2 ≠ s ^ 2 := by
  obtain ⟨c, s, hcs, rfl | rfl⟩ := rot_or_refl hS
  · refine ⟨c, s, hcs, rfl, ?_, ?_, ?_⟩
    · rintro rfl; exact h (preserves_of (Or.inl (by simp [sq, rotGate])))
    · rintro rfl; exact h (preserves_of (Or.inl (by simp [sq, rotGate])))
    · intro h1
      refine h (preserves_of (Or.inr ?_))
      simp only [sq, rotGate, Fintype.sum_bool, if_true, if_false, reduceCtorEq]
      constructor <;> linear_combination h1
  · refine absurd (preserves_of (Or.inl ?_)) h
    simp only [sq, reflGate, Fintype.sum_bool, if_true, if_false, reduceCtorEq]
    constructor <;> ring

/-- The condition of Theorem 1.1: neither the cosine nor the sine vanishes. -/
lemma ne_zero_of_changing {S : Bool → Bool → R} {c s : R} (hS : S = rotGate c s ∨ S = reflGate c s)
    (h : ¬ PreservesBasis S) : c ≠ 0 ∧ s ≠ 0 := by
  rcases hS with rfl | rfl
  · constructor
    · rintro rfl; exact h (preserves_of (Or.inr (by simp [rotGate])))
    · rintro rfl; exact h (preserves_of (Or.inl (by simp [rotGate])))
  · constructor
    · rintro rfl; exact h (preserves_of (Or.inr (by simp [reflGate])))
    · rintro rfl; exact h (preserves_of (Or.inl (by simp [reflGate])))

lemma isRealGate_rot {c s : R} (h : c ^ 2 + s ^ 2 = 1) : IsRealGate (rotGate c s) := by
  intro y y'
  cases y <;> cases y' <;>
    simp only [rotGate, Fintype.sum_bool, if_true, if_false, reduceCtorEq] <;>
    first | ring1 | linear_combination h

/-- Rotations of the first of two wires multiply like complex numbers. -/
lemma rotKernel_mul (c s c' s' : R) :
    kmul (rotKernel c s (0 : Fin 2)) (rotKernel c' s' 0) =
      rotKernel (c * c' - s * s') (c * s' + s * c') 0 := by
  funext x y
  rw [eq_vec x, eq_vec y]
  generalize x 0 = x0; generalize x 1 = x1; generalize y 0 = y0; generalize y 1 = y1
  simp only [kmul, sum_two, rotKernel_zero]
  cases x0 <;> cases x1 <;> cases y0 <;> cases y1 <;>
    simp only [if_true, if_false, reduceCtorEq] <;> ring1

/-- The vector `|0⟩ (|0⟩ + |1⟩)`. -/
def planeVec : RealQState R 2 := fun x => if x 0 then 0 else 1

/-- The controlled NOT followed by the rotation of both wires. -/
def mixKernel (c s : R) : BitVec 2 → BitVec 2 → R :=
  kmul (rotKernel c s 0) (kmul (rotKernel c s 1) (permKernel (cnotPerm 0 1)))

lemma rotKernel_one (c s : R) (x0 x1 y0 y1 : Bool) :
    rotKernel c s (1 : Fin 2) (b2 x0 x1) (b2 y0 y1) =
      if x0 = y0 then if x1 = y1 then c else if y1 then -s else s else 0 := by
  have : (∀ j : Fin 2, j ≠ 1 → b2 x0 x1 j = b2 y0 y1 j) ↔ x0 = y0 :=
    ⟨fun h => h 0 (by decide), fun h j hj => by
      obtain rfl : j = 0 := by omega
      exact h⟩
  simp only [rotKernel, this, b2_one]
  by_cases h : x0 = y0 <;> cases x1 <;> cases y1 <;> simp [h]

lemma permKernel_01 (x0 x1 y0 y1 : Bool) :
    (permKernel (cnotPerm 0 1) (b2 x0 x1) (b2 y0 y1) : R) =
      if y0 = x0 then if y1 = xor x0 x1 then 1 else 0 else 0 := by
  have h : b2 y0 y1 = b2 x0 (xor x0 x1) ↔ y0 = x0 ∧ y1 = xor x0 x1 :=
    ⟨fun h => ⟨congrFun h 0, congrFun h 1⟩, fun ⟨h1, h2⟩ => by rw [h1, h2]⟩
  rw [permKernel, cnot_b2_01, if_congr h rfl rfl, ite_and]

/-- In the plane of `planeVec` the mixing operator turns by an angle of cosine `c ^ 2`. -/
lemma mix_recurrence {c s : R} (h : c ^ 2 + s ^ 2 = 1) (x : BitVec 2) :
    applyRealOp (mixKernel c s) (applyRealOp (mixKernel c s) planeVec) x + planeVec x =
      2 * c ^ 2 * applyRealOp (mixKernel c s) planeVec x := by
  have e : ∀ x0 x1, applyRealOp (mixKernel c s) (planeVec : RealQState R 2) (b2 x0 x1) =
      (if x0 then s else c) * (if x1 then c + s else c - s) := by
    intro x0 x1
    simp only [applyRealOp, mixKernel, kmul, sum_two, rotKernel_zero, rotKernel_one, permKernel_01,
      planeVec, b2_zero]
    cases x0 <;> cases x1 <;> simp <;> ring
  obtain ⟨w, hw⟩ : ∃ w, w = applyRealOp (mixKernel c s) (planeVec : RealQState R 2) := ⟨_, rfl⟩
  rw [← hw] at e ⊢
  have e2 : ∀ x0 x1, applyRealOp (mixKernel c s) w (b2 x0 x1) + planeVec (b2 x0 x1) =
      2 * c ^ 2 * w (b2 x0 x1) := by
    intro x0 x1
    simp only [applyRealOp, mixKernel, kmul, sum_two, rotKernel_zero, rotKernel_one, permKernel_01,
      planeVec, b2_zero, e]
    cases x0 <;> cases x1 <;> simp <;>
      first | ring1 | linear_combination (-(c ^ 2 + s ^ 2 + 1)) * h
  rw [eq_vec x]; exact e2 _ _

end QOU.InformationTheory.ToffoliHadamard.Universal
