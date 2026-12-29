import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# QOU.LeastAction.MaxPlusComposition — `prop:max-plus-composition`

On matrices whose entries are zero or polynomials with positive leading coefficient,
the degree turns matrix composition into max-plus composition (best path through the
intermediate index) and the trace into the best diagonal (closed loop). This is the
change of base of `def:dequantised-action`, as a functor on the positive part.
Mathlib-only, standalone. LaTeX label: `prop:max-plus-composition`.
-/


namespace QOU.LeastAction.MaxPlusComposition

open Polynomial

set_option linter.unusedSectionVars false

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- A polynomial that is zero or has positive leading coefficient. -/
def PosOrZero (p : R[X]) : Prop := p = 0 ∨ 0 < p.leadingCoeff

theorem posOrZero_mul {p r : R[X]} (hp : PosOrZero p) (hr : PosOrZero r) :
    PosOrZero (p * r) := by
  rcases hp with rfl | hp
  · left; simp
  rcases hr with rfl | hr
  · left; simp
  right
  have h : p.leadingCoeff * r.leadingCoeff ≠ 0 := (mul_pos hp hr).ne'
  rw [leadingCoeff_mul' h]; exact mul_pos hp hr

theorem pos_of_posOrZero_ne {p : R[X]} (hp : PosOrZero p) (h0 : p ≠ 0) :
    0 < p.leadingCoeff := hp.resolve_left h0

theorem natDegree_sum_of_pos {ι : Type*} (s : Finset ι) (hs : s.Nonempty) (f : ι → R[X])
    (hf : ∀ i ∈ s, 0 < (f i).leadingCoeff) :
    (∑ i ∈ s, f i).natDegree = s.sup' hs (fun i => (f i).natDegree) ∧
      0 < (∑ i ∈ s, f i).leadingCoeff := by
  induction hs using Finset.Nonempty.cons_induction with
  | singleton a => simpa using hf a (by simp)
  | cons a t ha ht ih =>
    have ih' := ih (fun i hi => hf i (Finset.mem_cons_of_mem hi))
    have hfa := hf a (Finset.mem_cons_self a t)
    rw [Finset.sum_cons, Finset.sup'_cons ht]
    set S := ∑ i ∈ t, f i
    have hS := ih'.2
    rcases lt_trichotomy (f a).natDegree S.natDegree with h | h | h
    · rw [natDegree_add_eq_right_of_natDegree_lt h,
        leadingCoeff_add_of_degree_lt (degree_lt_degree h)]
      exact ⟨by rw [ih'.1]; exact (max_eq_right (by rw [← ih'.1]; exact h.le)).symm, hS⟩
    · have hc : (f a).leadingCoeff + S.leadingCoeff ≠ 0 := (add_pos hfa hS).ne'
      have hdeg : (f a).degree = S.degree := by
        rw [degree_eq_natDegree (leadingCoeff_ne_zero.mp hfa.ne'),
          degree_eq_natDegree (leadingCoeff_ne_zero.mp hS.ne'), h]
      refine ⟨?_, ?_⟩
      · have := degree_add_eq_of_leadingCoeff_add_ne_zero hc
        rw [hdeg, max_self] at this
        rw [natDegree_eq_of_degree_eq this, ← ih'.1, h, max_self]
      · rw [leadingCoeff_add_of_degree_eq hdeg hc]; exact add_pos hfa hS
    · rw [natDegree_add_eq_left_of_natDegree_lt h,
        leadingCoeff_add_of_degree_lt' (degree_lt_degree h)]
      exact ⟨by rw [← ih'.1]; exact (max_eq_left h.le).symm, hfa⟩

variable {n : Type*} [Fintype n]

/-- Composition of index families: `(A ⋆ B) i j = ∑ k, A i k * B k j`. -/
noncomputable def comp (A B : n → n → R[X]) (i j : n) : R[X] := ∑ k, A i k * B k j

/-- The trace of an index family: `∑ i, A i i`. -/
noncomputable def trace (A : n → n → R[X]) : R[X] := ∑ i, A i i

/-- The support of the `(i, j)` path sum: intermediate indices with both factors nonzero. -/
noncomputable def pathSupport (A B : n → n → R[X]) (i j : n) : Finset n :=
  Finset.univ.filter (fun k => A i k ≠ 0 ∧ B k j ≠ 0)

/-- **Composition becomes max-plus.** If every entry of `A` and `B` is zero or has positive
leading coefficient, so does every entry of `A * B`; the entry is zero when no path
`i → k → j` has both steps nonzero, and otherwise its degree is the best path:
`max_k (deg A i k + deg B k j)`. -/
theorem mul_entry_maxPlus (A B : n → n → R[X]) (hA : ∀ i k, PosOrZero (A i k))
    (hB : ∀ k j, PosOrZero (B k j)) (i j : n) :
    PosOrZero (comp A B i j) ∧
      (pathSupport A B i j = ∅ → comp A B i j = 0) ∧
      (∀ hs : (pathSupport A B i j).Nonempty,
        (comp A B i j).natDegree =
          (pathSupport A B i j).sup' hs (fun k => (A i k).natDegree + (B k j).natDegree)) := by
  have hsum : comp A B i j = ∑ k ∈ pathSupport A B i j, A i k * B k j := by
    rw [comp, pathSupport, Finset.sum_filter]
    refine Finset.sum_congr rfl (fun k _ => ?_)
    by_cases h : A i k ≠ 0 ∧ B k j ≠ 0
    · rw [if_pos h]
    · rw [if_neg h]
      rcases not_and_or.mp h with h | h <;> (push_neg at h; simp [h])
  have hpos : ∀ k ∈ pathSupport A B i j, 0 < (A i k * B k j).leadingCoeff := by
    intro k hk
    simp only [pathSupport, Finset.mem_filter, Finset.mem_univ, true_and] at hk
    have h1 := pos_of_posOrZero_ne (hA i k) hk.1
    have h2 := pos_of_posOrZero_ne (hB k j) hk.2
    have h : (A i k).leadingCoeff * (B k j).leadingCoeff ≠ 0 := (mul_pos h1 h2).ne'
    rw [leadingCoeff_mul' h]; exact mul_pos h1 h2
  refine ⟨?_, ?_, ?_⟩
  · rcases (pathSupport A B i j).eq_empty_or_nonempty with he | hs
    · left; rw [hsum, he, Finset.sum_empty]
    · right; rw [hsum]; exact (natDegree_sum_of_pos _ hs _ hpos).2
  · intro he; rw [hsum, he, Finset.sum_empty]
  · intro hs
    rw [hsum, (natDegree_sum_of_pos _ hs _ hpos).1]
    refine Finset.sup'_congr hs rfl (fun k hk => ?_)
    simp only [pathSupport, Finset.mem_filter, Finset.mem_univ, true_and] at hk
    have h1 := pos_of_posOrZero_ne (hA i k) hk.1
    have h2 := pos_of_posOrZero_ne (hB k j) hk.2
    exact natDegree_mul' (mul_pos h1 h2).ne'

/-- **The trace becomes the best closed loop.** If every diagonal entry is zero or has
positive leading coefficient and some is nonzero, the degree of the trace is the largest
degree of a diagonal entry. -/
theorem trace_maxPlus (A : n → n → R[X]) (hA : ∀ i, PosOrZero (A i i))
    (hs : (Finset.univ.filter (fun i => A i i ≠ 0)).Nonempty) :
    (trace A).natDegree =
      (Finset.univ.filter (fun i => A i i ≠ 0)).sup' hs (fun i => (A i i).natDegree) := by
  have hsum : trace A = ∑ i ∈ Finset.univ.filter (fun i => A i i ≠ 0), A i i := by
    rw [trace, Finset.sum_filter]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    by_cases h : A i i ≠ 0
    · rw [if_pos h]
    · push_neg at h; rw [if_neg (not_not.mpr h)]; exact h
  rw [hsum]
  refine (natDegree_sum_of_pos _ hs _ (fun i hi => ?_)).1
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi
  exact pos_of_posOrZero_ne (hA i) hi

/-- **The degree sends composition to max-plus composition and the trace to the best loop**, for
arrays whose entries are `0` or have positive leading coefficient. -/
theorem max_plus_composition (A B : n → n → R[X]) (hA : ∀ i k, PosOrZero (A i k))
    (hB : ∀ k j, PosOrZero (B k j)) :
    (∀ i j, PosOrZero (∑ k, A i k * B k j)) ∧
    (∀ i j, (∀ k, ¬ (A i k ≠ 0 ∧ B k j ≠ 0)) → ∑ k, A i k * B k j = 0) ∧
    (∀ i j, ∀ hs : (pathSupport A B i j).Nonempty,
      (∀ k, k ∈ pathSupport A B i j ↔ A i k ≠ 0 ∧ B k j ≠ 0) ∧
      (∑ k, A i k * B k j).natDegree =
        (pathSupport A B i j).sup' hs fun k => (A i k).natDegree + (B k j).natDegree) ∧
    ∀ C : n → n → R[X], (∀ i, PosOrZero (C i i)) →
      ∀ hs : (Finset.univ.filter fun i => C i i ≠ 0).Nonempty,
        (∑ i, C i i).natDegree =
          (Finset.univ.filter fun i => C i i ≠ 0).sup' hs fun i => (C i i).natDegree := by
  have hm : ∀ i j k, k ∈ pathSupport A B i j ↔ A i k ≠ 0 ∧ B k j ≠ 0 := fun i j k => by
    simp [pathSupport]
  refine ⟨fun i j => (mul_entry_maxPlus A B hA hB i j).1, fun i j h =>
    (mul_entry_maxPlus A B hA hB i j).2.1 (Finset.eq_empty_iff_forall_notMem.2 fun k hk =>
      h k ((hm i j k).1 hk)), fun i j hs => ⟨hm i j, (mul_entry_maxPlus A B hA hB i j).2.2 hs⟩,
    fun C hC hs => trace_maxPlus C hC hs⟩

end QOU.LeastAction.MaxPlusComposition
