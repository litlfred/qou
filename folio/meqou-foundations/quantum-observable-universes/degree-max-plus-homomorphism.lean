import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.CharZero.Defs

/-!
# QOU.LeastAction.DegreeMaxPlus — `lem:degree-max-plus-homomorphism`

Over a commutative ring `R` with a positive cone `C` (a set closed under `+` and `*`
that does not contain `0`), the polynomials whose leading coefficient lies in `C` are
closed under `+` and `*`, and on them the degree is a homomorphism to the max-plus
semiring: `deg (p + q) = max (deg p) (deg q)` and `deg (p * q) = deg p + deg q`.
Leading coefficients in `C` cannot cancel. No order on `R` is used.

Two cones are provided: the strictly positive elements of an ordered ring
(`PositiveCone.ofOrder`, the case `R = ℤ`), and the positive integers in any ring of
characteristic zero (`PositiveCone.posNat`), which covers `ℚ_p`, `ℂ` and the adeles.

The finite-sum form `deg (∑ fᵢ) = max deg fᵢ` is the "best closed path" form used
by `def:dequantised-action`.

Mathlib-only, standalone. LaTeX label: `lem:degree-max-plus-homomorphism`.
-/

universe u v

namespace QOU.LeastAction.DegreeMaxPlus

open Polynomial

/-- A **positive cone** in a commutative ring: a set closed under `+` and `*` that does
not contain `0`. It is all that is needed to stop leading coefficients cancelling. -/
structure PositiveCone (R : Type*) [CommRing R] where
  /-- Membership in the cone. -/
  mem : R → Prop
  add_mem : ∀ {a b}, mem a → mem b → mem (a + b)
  mul_mem : ∀ {a b}, mem a → mem b → mem (a * b)
  ne_zero : ∀ {a}, mem a → a ≠ 0

/-- The strictly positive elements of an ordered ring form a positive cone. -/
def PositiveCone.ofOrder (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    PositiveCone R where
  mem a := 0 < a
  add_mem ha hb := add_pos ha hb
  mul_mem ha hb := mul_pos ha hb
  ne_zero ha := ha.ne'

/-- The positive integers form a positive cone in any commutative ring of characteristic
zero. No order on `R` is needed. -/
def PositiveCone.posNat (R : Type*) [CommRing R] [CharZero R] : PositiveCone R where
  mem a := ∃ n : ℕ, 0 < n ∧ a = n
  add_mem := by
    rintro _ _ ⟨m, hm, rfl⟩ ⟨n, -, rfl⟩
    exact ⟨m + n, by omega, by push_cast; ring⟩
  mul_mem := by
    rintro _ _ ⟨m, hm, rfl⟩ ⟨n, hn, rfl⟩
    exact ⟨m * n, Nat.mul_pos hm hn, by push_cast; ring⟩
  ne_zero := by
    rintro _ ⟨n, hn, rfl⟩
    exact Nat.cast_ne_zero.mpr hn.ne'

section Cone

variable {R : Type*} [CommRing R] (C : PositiveCone R)

/-- Positive leading coefficients are closed under addition, and the degree of the
sum is the max. -/
theorem natDegree_add_of_pos (p q : R[X]) (hp : C.mem p.leadingCoeff)
    (hq : C.mem q.leadingCoeff) :
    (p + q).natDegree = max p.natDegree q.natDegree ∧ C.mem (p + q).leadingCoeff := by
  rcases lt_trichotomy p.natDegree q.natDegree with h | h | h
  · rw [natDegree_add_eq_right_of_natDegree_lt h, leadingCoeff_add_of_degree_lt
      (degree_lt_degree h)]
    exact ⟨(max_eq_right h.le).symm, hq⟩
  · have hc : p.leadingCoeff + q.leadingCoeff ≠ 0 := C.ne_zero (C.add_mem hp hq)
    have hdeg : p.degree = q.degree := by
      rw [degree_eq_natDegree (leadingCoeff_ne_zero.mp (C.ne_zero hp)),
        degree_eq_natDegree (leadingCoeff_ne_zero.mp (C.ne_zero hq)), h]
    refine ⟨?_, ?_⟩
    · have := degree_add_eq_of_leadingCoeff_add_ne_zero hc
      rw [hdeg, max_self] at this
      rw [natDegree_eq_of_degree_eq this, h, max_self]
    · rw [leadingCoeff_add_of_degree_eq hdeg hc]; exact C.add_mem hp hq
  · rw [natDegree_add_eq_left_of_natDegree_lt h, leadingCoeff_add_of_degree_lt'
      (degree_lt_degree h)]
    exact ⟨(max_eq_left h.le).symm, hp⟩

/-- The degree of a product is the sum, and the leading coefficient stays positive. -/
theorem natDegree_mul_of_pos (p q : R[X]) (hp : C.mem p.leadingCoeff)
    (hq : C.mem q.leadingCoeff) :
    (p * q).natDegree = p.natDegree + q.natDegree ∧ C.mem (p * q).leadingCoeff := by
  have h : p.leadingCoeff * q.leadingCoeff ≠ 0 := C.ne_zero (C.mul_mem hp hq)
  exact ⟨natDegree_mul' h, by rw [leadingCoeff_mul' h]; exact C.mul_mem hp hq⟩

/-- **Finite sums.** A nonempty finite sum of polynomials with positive leading
coefficients has positive leading coefficient, and its degree is the largest degree
of a summand. -/
theorem natDegree_sum_of_pos {ι : Type*} (s : Finset ι) (hs : s.Nonempty) (f : ι → R[X])
    (hf : ∀ i ∈ s, C.mem (f i).leadingCoeff) :
    (∑ i ∈ s, f i).natDegree = s.sup' hs (fun i => (f i).natDegree) ∧
      C.mem (∑ i ∈ s, f i).leadingCoeff := by
  induction hs using Finset.Nonempty.cons_induction with
  | singleton a => simpa using hf a (by simp)
  | cons a t ha ht ih =>
    have ih' := ih (fun i hi => hf i (Finset.mem_cons_of_mem hi))
    have hfa := hf a (Finset.mem_cons_self a t)
    rw [Finset.sum_cons, Finset.sup'_cons ht]
    obtain ⟨h1, h2⟩ := natDegree_add_of_pos C (f a) _ hfa ih'.2
    exact ⟨by rw [h1, ih'.1], h2⟩

/-- **The degree is a map to the max-plus semiring** on polynomials whose leading coefficient
lies in a positive cone `C`: sums and products stay in this set, the degree of a sum is the
maximum, the degree of a product is the sum, and the same holds for a finite nonempty family. -/
theorem degree_max_plus_homomorphism_cone (R : Type u) [CommRing R] (C : PositiveCone R) :
    (∀ f g : R[X], C.mem f.leadingCoeff → C.mem g.leadingCoeff →
      C.mem (f + g).leadingCoeff ∧ (f + g).natDegree = max f.natDegree g.natDegree) ∧
    (∀ f g : R[X], C.mem f.leadingCoeff → C.mem g.leadingCoeff →
      C.mem (f * g).leadingCoeff ∧ (f * g).natDegree = f.natDegree + g.natDegree) ∧
    ∀ (ι : Type v) (s : Finset ι) (hs : s.Nonempty) (f : ι → R[X]),
      (∀ i ∈ s, C.mem (f i).leadingCoeff) →
      C.mem (∑ i ∈ s, f i).leadingCoeff ∧
        (∑ i ∈ s, f i).natDegree = s.sup' hs fun i => (f i).natDegree :=
  ⟨fun f g hf hg => (natDegree_add_of_pos C f g hf hg).symm,
    fun f g hf hg => (natDegree_mul_of_pos C f g hf hg).symm,
    fun _ s hs f hf => (natDegree_sum_of_pos C s hs f hf).symm⟩

end Cone

/-- **The degree is a map to the max-plus semiring** on polynomials with positive leading
coefficient over an ordered ring: the cone `PositiveCone.ofOrder`. -/
theorem degree_max_plus_homomorphism (R : Type u) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] :
    (∀ f g : R[X], 0 < f.leadingCoeff → 0 < g.leadingCoeff →
      0 < (f + g).leadingCoeff ∧ (f + g).natDegree = max f.natDegree g.natDegree) ∧
    (∀ f g : R[X], 0 < f.leadingCoeff → 0 < g.leadingCoeff →
      0 < (f * g).leadingCoeff ∧ (f * g).natDegree = f.natDegree + g.natDegree) ∧
    ∀ (ι : Type v) (s : Finset ι) (hs : s.Nonempty) (f : ι → R[X]),
      (∀ i ∈ s, 0 < (f i).leadingCoeff) →
      0 < (∑ i ∈ s, f i).leadingCoeff ∧
        (∑ i ∈ s, f i).natDegree = s.sup' hs fun i => (f i).natDegree :=
  degree_max_plus_homomorphism_cone.{u, v} R (PositiveCone.ofOrder R)

/-- **Characteristic zero, no order.** In any commutative ring of characteristic zero
(for example `ℚ_p`, `ℂ`, or the adeles of `ℚ`), the degree is a max-plus map on polynomials
whose leading coefficient is a positive integer. -/
theorem degree_max_plus_homomorphism_charZero (R : Type u) [CommRing R] [CharZero R] :
    (∀ f g : R[X], (PositiveCone.posNat R).mem f.leadingCoeff →
      (PositiveCone.posNat R).mem g.leadingCoeff →
      (PositiveCone.posNat R).mem (f + g).leadingCoeff ∧
        (f + g).natDegree = max f.natDegree g.natDegree) ∧
    (∀ f g : R[X], (PositiveCone.posNat R).mem f.leadingCoeff →
      (PositiveCone.posNat R).mem g.leadingCoeff →
      (PositiveCone.posNat R).mem (f * g).leadingCoeff ∧
        (f * g).natDegree = f.natDegree + g.natDegree) ∧
    ∀ (ι : Type v) (s : Finset ι) (hs : s.Nonempty) (f : ι → R[X]),
      (∀ i ∈ s, (PositiveCone.posNat R).mem (f i).leadingCoeff) →
      (PositiveCone.posNat R).mem (∑ i ∈ s, f i).leadingCoeff ∧
        (∑ i ∈ s, f i).natDegree = s.sup' hs fun i => (f i).natDegree :=
  degree_max_plus_homomorphism_cone.{u, v} R (PositiveCone.posNat R)

end QOU.LeastAction.DegreeMaxPlus
