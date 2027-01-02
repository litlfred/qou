import Mathlib.LinearAlgebra.CliffordAlgebra.Contraction
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NoncommRing

/-!
# Legs on letters: `D² = n`, the simplex with the empty cell, and Stokes around a new edge

**A. Legs.** In any ring, let `m i` ("add letter `i`") and `c i` ("remove letter `i`") satisfy
  `m i m j = −m j m i`, `m i m i = 0`, `c i c j = −c j c i`, `c i c i = 0`,
  `c i m j + m j c i = δ i j`.
Then for every finite set `s` of letters:
* `legs_sum_sq`: `(Σ (m i + c i))² = |s|`, the Dirac operator of all `2|s|` legs squares to `n`;
* `add_sq_zero`, `remove_sq_zero`: `d = Σ m i` and `∂ = Σ c i` square to `0`;
* `add_remove_anticomm`: `d ∂ + ∂ d = |s|`;
* `charge_comm`: a charge `Q = Σ w i • (m i c i)` (a two-leg operator, weights `w i` in any
  commutative ring) satisfies `Q m j − m j Q = w j • m j`, so charges are grading weights;
* `CAR.twist`: multiplying `m i` by a unit `u i` and `c i` by `u i⁻¹` keeps all relations, so a
  holonomy that is a potential on the letters changes nothing.
No `q` enters: everything holds at `q = 1`.

**Model.** `exteriorCAR`: on the exterior algebra of any module over a commutative ring, left
multiplication by `ι (e i)` and contraction by `d i`, with `d i (e j) = δ i j`, satisfy the relations.
Over a free module with basis the corners of a simplex, the basis `e_S` of the exterior algebra is the
set of faces including the empty one. `d` is then the augmented simplicial coboundary, and `∂` the
boundary, with the sign convention of the wedge product. This identification is stated here, not
formalised as an isomorphism of chain complexes.

**C. Stokes, abelian.** For phases in an additive commutative group, `F a b c = u a b + u b c + u c a`,
with `u b a = −u a b`:
* `bianchi`: every tetrahedron has `F bcd − F acd + F abd − F abc = 0`;
* `turns_around_new_edge`: after the 2-3 move on corners `0,1,2` (triangle) and `3,4` (tips), the turns
  of the three faces around edge `34` differ by turns of boundary faces only;
* `turns_equal_of_boundary_flat`: if the boundary faces 013, 014, 023, 024 have turn `0`, the three faces around the
  new edge have one and the same turn.
The non-abelian case and the transport of a face to a cell base are not covered here: the book fixes a
base for faces but not for solid cells. No `sorry`.
-/

namespace QOU.BraidsAndKnots.LegsKoszulSimplex

open Finset

section Abstract

variable {A : Type*} [Ring A] {ι : Type*} [DecidableEq ι]

/-- The canonical anticommutation relations of "add" and "remove" legs. -/
structure CAR (m c : ι → A) : Prop where
  mm : ∀ i j, m i * m j = -(m j * m i)
  mm_self : ∀ i, m i * m i = 0
  cc : ∀ i j, c i * c j = -(c j * c i)
  cc_self : ∀ i, c i * c i = 0
  mc : ∀ i j, c i * m j + m j * c i = if i = j then 1 else 0

variable {m c : ι → A}

theorem CAR.leg_anticomm (h : CAR m c) {i j : ι} (hij : i ≠ j) :
    (m i + c i) * (m j + c j) + (m j + c j) * (m i + c i) = 0 := by
  have e : (m i + c i) * (m j + c j) + (m j + c j) * (m i + c i) =
      (m i * m j + m j * m i) + (c i * c j + c j * c i) + (c j * m i + m i * c j) +
        (c i * m j + m j * c i) := by noncomm_ring
  rw [e, h.mm i j, h.cc i j, h.mc j i, h.mc i j, if_neg hij, if_neg (Ne.symm hij)]
  abel

theorem CAR.leg_sq (h : CAR m c) (i : ι) : (m i + c i) * (m i + c i) = 1 := by
  have e : (m i + c i) * (m i + c i) = m i * m i + c i * c i + (c i * m i + m i * c i) := by
    noncomm_ring
  rw [e, h.mm_self, h.cc_self, h.mc i i, if_pos rfl]
  abel

/-- The Dirac operator of all legs squares to the number of letters. -/
theorem legs_sum_sq (h : CAR m c) (s : Finset ι) :
    (∑ i ∈ s, (m i + c i)) * (∑ i ∈ s, (m i + c i)) = (s.card : A) := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [sum_insert ha, card_insert_of_notMem ha]
    have cross : (m a + c a) * (∑ i ∈ s, (m i + c i)) + (∑ i ∈ s, (m i + c i)) * (m a + c a) = 0 := by
      rw [mul_sum, sum_mul, ← sum_add_distrib]
      refine sum_eq_zero fun i hi => ?_
      exact h.leg_anticomm (fun hai => ha (hai ▸ hi))
    have e : ((m a + c a) + ∑ i ∈ s, (m i + c i)) * ((m a + c a) + ∑ i ∈ s, (m i + c i)) =
        (m a + c a) * (m a + c a) +
          ((m a + c a) * (∑ i ∈ s, (m i + c i)) + (∑ i ∈ s, (m i + c i)) * (m a + c a)) +
          (∑ i ∈ s, (m i + c i)) * (∑ i ∈ s, (m i + c i)) := by noncomm_ring
    rw [e, h.leg_sq, cross, ih]
    push_cast
    abel

/-- `d = Σ m i` squares to zero. -/
theorem add_sq_zero (h : CAR m c) (s : Finset ι) :
    (∑ i ∈ s, m i) * (∑ i ∈ s, m i) = 0 := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [sum_insert ha]
    have cross : m a * (∑ i ∈ s, m i) + (∑ i ∈ s, m i) * m a = 0 := by
      rw [mul_sum, sum_mul, ← sum_add_distrib]
      refine sum_eq_zero fun i _ => ?_
      rw [h.mm a i]; abel
    have e : (m a + ∑ i ∈ s, m i) * (m a + ∑ i ∈ s, m i) =
        m a * m a + (m a * (∑ i ∈ s, m i) + (∑ i ∈ s, m i) * m a) +
          (∑ i ∈ s, m i) * (∑ i ∈ s, m i) := by noncomm_ring
    rw [e, h.mm_self, cross, ih]; abel

/-- `∂ = Σ c i` squares to zero. -/
theorem remove_sq_zero (h : CAR m c) (s : Finset ι) :
    (∑ i ∈ s, c i) * (∑ i ∈ s, c i) = 0 := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [sum_insert ha]
    have cross : c a * (∑ i ∈ s, c i) + (∑ i ∈ s, c i) * c a = 0 := by
      rw [mul_sum, sum_mul, ← sum_add_distrib]
      refine sum_eq_zero fun i _ => ?_
      rw [h.cc a i]; abel
    have e : (c a + ∑ i ∈ s, c i) * (c a + ∑ i ∈ s, c i) =
        c a * c a + (c a * (∑ i ∈ s, c i) + (∑ i ∈ s, c i) * c a) +
          (∑ i ∈ s, c i) * (∑ i ∈ s, c i) := by noncomm_ring
    rw [e, h.cc_self, cross, ih]; abel

/-- `d ∂ + ∂ d = |s|`. -/
theorem add_remove_anticomm (h : CAR m c) (s : Finset ι) :
    (∑ i ∈ s, m i) * (∑ j ∈ s, c j) + (∑ j ∈ s, c j) * (∑ i ∈ s, m i) = (s.card : A) := by
  rw [sum_mul_sum, sum_mul_sum, sum_comm (s := s) (t := s) (f := fun j i => c j * m i),
    ← sum_add_distrib]
  simp_rw [← sum_add_distrib]
  have : ∀ i ∈ s, ∑ j ∈ s, (m i * c j + c j * m i) = 1 := by
    intro i hi
    simp_rw [add_comm (m i * _), h.mc]
    rw [sum_ite_eq' s i (fun _ => (1 : A))]
    simp [hi]
  rw [sum_congr rfl this]
  simp

variable {R : Type*} [CommRing R] [Algebra R A]

/-- A charge is a grading weight on the letters. -/
theorem charge_comm (h : CAR m c) (w : ι → R) (s : Finset ι) {j : ι} (hj : j ∈ s) :
    (∑ i ∈ s, w i • (m i * c i)) * m j - m j * (∑ i ∈ s, w i • (m i * c i)) = w j • m j := by
  rw [sum_mul, mul_sum, ← sum_sub_distrib]
  have term : ∀ i ∈ s, w i • (m i * c i) * m j - m j * (w i • (m i * c i)) =
      if i = j then w j • m j else 0 := by
    intro i _
    have hcm : c i * m j = (if i = j then 1 else 0) - m j * c i := by
      rw [← h.mc i j]; abel
    have e : m i * c i * m j - m j * (m i * c i) = m i * (c i * m j) - m j * m i * c i := by
      noncomm_ring
    rw [smul_mul_assoc, mul_smul_comm, ← smul_sub, e, hcm, mul_sub]
    by_cases hij : i = j
    · subst hij; simp [← mul_assoc, h.mm_self]
    · simp only [hij, if_false, mul_zero, zero_sub]
      rw [← mul_assoc, h.mm i j]
      simp
  rw [sum_congr rfl term, sum_ite_eq' s j]
  simp [hj]

/-- A potential on the letters (units of the base ring) keeps the relations. -/
theorem CAR.twist (h : CAR m c) (u : ι → Rˣ) :
    CAR (fun i => (u i : R) • m i) (fun i => (((u i)⁻¹ : Rˣ) : R) • c i) where
  mm i j := by
    simp only [smul_mul_smul_comm, h.mm i j, smul_neg, mul_comm (u i : R)]
  mm_self i := by simp [h.mm_self]
  cc i j := by
    simp only [smul_mul_smul_comm, h.cc i j, smul_neg, mul_comm (((u i)⁻¹ : Rˣ) : R)]
  cc_self i := by simp [h.cc_self]
  mc i j := by
    simp only [smul_mul_smul_comm]
    rw [mul_comm (u j : R), ← smul_add, h.mc i j]
    by_cases hij : i = j
    · subst hij; simp
    · simp [hij]

end Abstract

section Exterior

variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M] {ι : Type*}
  [DecidableEq ι]

/-- The legs on the exterior algebra: left multiplication by `ι (e i)` and contraction by `d i`. -/
theorem exteriorCAR (e : ι → M) (d : ι → Module.Dual R M)
    (hd : ∀ i j, d i (e j) = if i = j then 1 else 0) :
    CAR (A := Module.End R (ExteriorAlgebra R M))
      (fun i => LinearMap.mulLeft R (ExteriorAlgebra.ι R (e i)))
      (fun i => CliffordAlgebra.contractLeft (Q := (0 : QuadraticForm R M)) (d i)) where
  mm i j := by
    ext x
    simp only [Module.End.mul_apply, LinearMap.mulLeft_apply, LinearMap.neg_apply, ← mul_assoc]
    rw [show ExteriorAlgebra.ι R (e i) * ExteriorAlgebra.ι R (e j) =
        -(ExteriorAlgebra.ι R (e j) * ExteriorAlgebra.ι R (e i)) from by
      exact eq_neg_of_add_eq_zero_left (ExteriorAlgebra.ι_add_mul_swap (e i) (e j))]
    rw [neg_mul]
  mm_self i := by
    ext x
    simp [Module.End.mul_apply, ← mul_assoc]
  cc i j := by
    ext x
    simp only [Module.End.mul_apply, LinearMap.neg_apply]
    exact CliffordAlgebra.contractLeft_comm _ _ x
  cc_self i := by
    ext x
    simp only [Module.End.mul_apply, LinearMap.zero_apply]
    exact CliffordAlgebra.contractLeft_contractLeft _ x
  mc i j := by
    ext x
    simp only [LinearMap.add_apply, Module.End.mul_apply, LinearMap.mulLeft_apply]
    rw [show ExteriorAlgebra.ι R (e j) = CliffordAlgebra.ι (0 : QuadraticForm R M) (e j) from rfl,
      CliffordAlgebra.contractLeft_ι_mul, hd i j]
    by_cases hij : i = j
    · simp [hij]
    · simp [hij]

end Exterior

section Stokes

variable {G : Type*} [AddCommGroup G]

/-- Face turn from edge transports, written additively (abelian phases). -/
def turn (u : ℕ → ℕ → G) (a b c : ℕ) : G := u a b + u b c + u c a

variable (u : ℕ → ℕ → G) (hu : ∀ a b, u b a = -u a b)
include hu

/-- Bianchi identity of a tetrahedron, abelian: the oriented boundary turns sum to zero. -/
theorem bianchi (a b c d : ℕ) :
    turn u b c d - turn u a c d + turn u a b d - turn u a b c = 0 := by
  simp only [turn, hu c a, hu d b, hu c b, hu d c, hu b a]
  abel

/-- After the 2-3 move, turns around the new edge `34` differ by boundary turns. -/
theorem turns_around_new_edge :
    turn u 1 3 4 - turn u 0 3 4 = turn u 0 1 3 - turn u 0 1 4 ∧
    turn u 2 3 4 - turn u 0 3 4 = turn u 0 2 3 - turn u 0 2 4 := by
  have h1 := bianchi u hu 0 1 3 4
  have h2 := bianchi u hu 0 2 3 4
  constructor
  · rw [← sub_eq_zero]; rw [← h1]; abel
  · rw [← sub_eq_zero]; rw [← h2]; abel

/-- If the boundary faces have turn `0`, the three faces around the new edge share one turn. -/
theorem turns_equal_of_boundary_flat (h013 : turn u 0 1 3 = 0) (h014 : turn u 0 1 4 = 0)
    (h023 : turn u 0 2 3 = 0) (h024 : turn u 0 2 4 = 0) :
    turn u 1 3 4 = turn u 0 3 4 ∧ turn u 2 3 4 = turn u 0 3 4 := by
  obtain ⟨h1, h2⟩ := turns_around_new_edge u hu
  rw [h013, h014, sub_zero, sub_eq_zero] at h1
  rw [h023, h024, sub_zero, sub_eq_zero] at h2
  exact ⟨h1, h2⟩

end Stokes

end QOU.BraidsAndKnots.LegsKoszulSimplex
