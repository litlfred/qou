import Mathlib.Algebra.Module.BigOperators
import Mathlib.Algebra.Module.Pi
import Mathlib.Algebra.Ring.CharZero
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# The traceless symmetric square of the vector of `SO(10)` does not act between strand sets

The ten basis vectors are `(i, false)`, which adds strand `i`, and `(i, true)`, which removes it.
The element `a ∧ b` of the Lie algebra sends `x` to `[x = b*] a - [x = a*] b`, where `*` exchanges
adding and removing. A symmetric family `B x y` of kernels on strand sets (tables of entries) that
is equivariant for these elements vanishes unless `y = x*`, and `B x x*` does not depend on `x`.
The action of `a ∧ b` on kernels may be any additive map, except that `i ∧ i*` measures the charge.
-/

set_option autoImplicit false

namespace QOU.StandardModel.SymmetricSquareOnStrandSets

open Finset

/-- A strand set. -/
abbrev Sets := Fin 5 → Bool

/-- The ten basis vectors: a strand, and whether it is removed. -/
abbrev Vec := Fin 5 × Bool

/-- An operator between strand sets, or a bilinear form on them, given by its entries. -/
abbrev Kernel (R : Type*) := Sets → Sets → R

/-- Exchange adding and removing. -/
def dual (x : Vec) : Vec := (x.1, !x.2)

/-- `1` if strand `i` is present and `0` if not. -/
def num {R : Type*} [CommRing R] (s : Sets) (i : Fin 5) : R := if s i then 1 else 0

variable {R : Type*} [CommRing R]

/-- Equivariance of `B` for all elements `a ∧ b`, which act on kernels by `A a b`. -/
def Equivariant (A : Vec → Vec → Kernel R →+ Kernel R)
    (B : Vec → Vec → Kernel R) : Prop :=
  ∀ a b x y : Vec,
    (if x = dual b then B a y else 0) - (if x = dual a then B b y else 0) +
      ((if y = dual b then B x a else 0) - (if y = dual a then B x b else 0)) = A a b (B x y)

/-- The charge of strand `i` acts on operators from strand sets to strand sets by the commutator. -/
def ChargeOnOperators (A : Vec → Vec → Kernel R →+ Kernel R) : Prop :=
  ∀ (i : Fin 5) (X : Kernel R) (s t : Sets),
    A (i, false) (i, true) X s t = (num s i - num t i) * X s t

/-- The charge of strand `i` acts on bilinear forms on strand sets by minus the sum of the two
charges `n - 1/2`. -/
def ChargeOnPairs (A : Vec → Vec → Kernel R →+ Kernel R) : Prop :=
  ∀ (i : Fin 5) (X : Kernel R) (s t : Sets),
    A (i, false) (i, true) X s t = (1 - num s i - num t i) * X s t

variable [NoZeroDivisors R] [CharZero R]

/-- A strand is added or removed at most once, so the squares act as zero. -/
theorem square_eq_zero {A : Vec → Vec → Kernel R →+ Kernel R}
    {B : Vec → Vec → Kernel R} (hB : Equivariant A B)
    (hA : ChargeOnOperators A ∨ ChargeOnPairs A) (x : Vec) : B x x = 0 := by
  obtain ⟨i, e⟩ := x
  ext s t
  have h := congrFun (congrFun (hB (i, false) (i, true) (i, e) (i, e)) s) t
  have h3 : (3 : R) ≠ 0 := by exact_mod_cast (show (3 : ℕ) ≠ 0 by decide)
  rcases hA with hA | hA <;> rw [hA] at h <;>
    cases e <;> cases hs : s i <;> cases ht : t i <;>
    simp [dual, num, hs, ht] at h ⊢ <;>
    first
      | exact h
      | exact (mul_eq_zero.mp (by linear_combination h : (3 : R) * B _ _ s t = 0)).resolve_left h3
      | exact (mul_eq_zero.mp (by linear_combination -h : (3 : R) * B _ _ s t = 0)).resolve_left h3

/-- Two vectors that are not dual to each other act as zero. -/
theorem eq_zero_of_ne_dual {A : Vec → Vec → Kernel R →+ Kernel R}
    {B : Vec → Vec → Kernel R} (hB : Equivariant A B) (hs : ∀ x y, B x y = B y x)
    (hA : ChargeOnOperators A ∨ ChargeOnPairs A) {x y : Vec} (hxy : y ≠ dual x) : B x y = 0 := by
  by_cases h : y = x
  · rw [h]; exact square_eq_zero hB hA x
  have hd : x ≠ dual y := fun e => hxy (by rw [e]; simp [dual])
  have hx : x ≠ dual x := fun e => by simpa [dual] using congrArg Prod.snd e
  have e := hB y (dual x) x x
  rw [square_eq_zero hB hA x, map_zero, hs x y] at e
  have dd : dual (dual x) = x := by simp [dual]
  simp only [dd, ite_true, ite_eq_right hd, sub_zero] at e
  ext s t
  have e' := congrFun (congrFun e s) t
  simp only [Pi.add_apply, Pi.zero_apply] at e'
  rw [hs x y]
  exact (mul_eq_zero.mp (by linear_combination e' : (2 : R) * B y x s t = 0)).resolve_left
    two_ne_zero

/-- Adding and removing a strand acts in the same way for all strands. -/
theorem dual_pair_const {A : Vec → Vec → Kernel R →+ Kernel R}
    {B : Vec → Vec → Kernel R} (hB : Equivariant A B) (hs : ∀ x y, B x y = B y x)
    (hA : ChargeOnOperators A ∨ ChargeOnPairs A) (x y : Vec) :
    B x (dual x) = B y (dual y) := by
  have dd : ∀ z : Vec, dual (dual z) = z := fun z => by simp [dual]
  have inj : ∀ {u v : Vec}, dual u = dual v → u = v := fun {u v} e => by
    rw [← dd u, e, dd v]
  by_cases h : x = y
  · rw [h]
  by_cases h' : y = dual x
  · rw [h', dd, hs]
  have hn : dual y ≠ dual x := fun e => h (inj e).symm
  have e := hB y (dual x) x (dual y)
  rw [eq_zero_of_ne_dual hB hs hA hn, map_zero, dd] at e
  have h1 : x ≠ dual y := fun e => h' (by rw [e, dd])
  have h2 : dual y ≠ x := fun e => h1 e.symm
  simp only [ite_true, ite_eq_right h1, ite_eq_right h2, sub_zero, zero_sub] at e
  have e2 := add_neg_eq_zero.mp e
  exact e2.symm

/-- **The traceless symmetric square does not act.** A tensor `c` with trace zero is sent to
zero, both for operators between strand sets and for bilinear forms on strand sets. -/
theorem traceless_eq_zero {A : Vec → Vec → Kernel R →+ Kernel R}
    {B : Vec → Vec → Kernel R} (hB : Equivariant A B) (hs : ∀ x y, B x y = B y x)
    (hA : ChargeOnOperators A ∨ ChargeOnPairs A) (c : Vec → Vec → R)
    (hc : ∑ x, c x (dual x) = 0) : ∑ x, ∑ y, c x y • B x y = 0 := by
  have h : ∀ x, ∑ y, c x y • B x y = c x (dual x) • B (0, false) (0, true) := fun x => by
    rw [sum_eq_single (dual x) (fun y _ hy => by
      rw [eq_zero_of_ne_dual hB hs hA hy, smul_zero]) (fun h => absurd (mem_univ _) h)]
    rw [dual_pair_const hB hs hA x (0, false)]
    rfl
  rw [sum_congr rfl (fun x _ => h x), ← Finset.sum_smul, hc, zero_smul]

omit [NoZeroDivisors R] [CharZero R] in
/-- The trace itself does act, by the identity, so the hypotheses for operators are not empty. -/
theorem trace_acts : ∃ (A : Vec → Vec → Kernel R →+ Kernel R)
    (B : Vec → Vec → Kernel R), Equivariant A B ∧ (∀ x y, B x y = B y x) ∧
      ChargeOnOperators A ∧ B (0, false) (0, true) = fun s t => if s = t then 1 else 0 := by
  have dd : ∀ x y : Vec, y = dual x ↔ x = dual y := fun x y =>
    ⟨fun h => by simp [h, dual], fun h => by simp [h, dual]⟩
  let N : Fin 5 → Kernel R →+ Kernel R := fun i =>
    { toFun := fun X s t => (num s i - num t i) * X s t
      map_zero' := by funext s t; simp
      map_add' := fun X Y => by funext s t; simp [mul_add] }
  refine ⟨fun a b => if a.2 = false ∧ b = (a.1, true) then N a.1 else 0,
    fun x y => if y = dual x then fun s t => if s = t then 1 else 0 else 0, ?_, ?_, ?_, ?_⟩
  · intro a b x y
    have zero : (if a.2 = false ∧ b = (a.1, true) then N a.1 else 0)
        (if y = dual x then (fun s t => if s = t then 1 else 0 : Kernel R) else 0) = 0 := by
      split_ifs
      · funext s t
        by_cases h : s = t <;> simp [N, h]
      all_goals simp
    rw [zero]
    simp only [dd x a, dd x b]
    split_ifs <;> simp
  · intro x y
    simp only [dd x y]
  · intro i X s t
    simp [N]
  · simp [dual]

/-- All items of the proposition: squares act as zero, only dual pairs can act, all dual pairs act
in the same way, and the traceless part acts as zero. -/
theorem symmetric_square_on_strand_sets
    {A : Vec → Vec → Kernel R →+ Kernel R}
    {B : Vec → Vec → Kernel R} (hB : Equivariant A B) (hs : ∀ x y, B x y = B y x)
    (hA : ChargeOnOperators A ∨ ChargeOnPairs A) :
    (∀ x, B x x = 0) ∧ (∀ x y, y ≠ dual x → B x y = 0) ∧
      (∀ x y, B x (dual x) = B y (dual y)) ∧
      ∀ c : Vec → Vec → R, ∑ x, c x (dual x) = 0 → ∑ x, ∑ y, c x y • B x y = 0 :=
  ⟨square_eq_zero hB hA, fun _ _ => eq_zero_of_ne_dual hB hs hA, dual_pair_const hB hs hA,
    traceless_eq_zero hB hs hA⟩

end QOU.StandardModel.SymmetricSquareOnStrandSets
