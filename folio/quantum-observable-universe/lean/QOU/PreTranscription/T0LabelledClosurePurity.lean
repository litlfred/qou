import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Algebra.Group.Nat.Even
import Mathlib.Algebra.Ring.Parity
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fintype.Basic

/-!
# Stage `T0`: closing a labelled braid forces purity on unlike strands

A braid `β ∈ B_n` on strands labelled by objects `X₁, …, Xₙ` is a morphism
`X₁ ⊗ ⋯ ⊗ Xₙ ⟶ X_{π(1)} ⊗ ⋯ ⊗ X_{π(n)}`, where `π` is its permutation. Its closure (the categorical
trace, `T0BraidClosureMarkov`) needs an endomorphism, so the labels must be carried to themselves:
`ℓ ∘ π = ℓ`. Each closure component is one cycle of `π`, and the label is constant along it. For
simple labels, Schur's lemma makes every morphism between non-isomorphic labels zero, so no
isomorphism can repair a label mismatch.

This file records the combinatorial core, on the permutation alone.

* `perm_eq_one_of_injective_labels`: if the labels are pairwise distinct and carried to themselves,
  the permutation is the identity, so the braid is pure.
* `label_const_on_orbit`: a label-preserving permutation keeps the label constant along each cycle
  (each closure component carries one label).
* `pure_iff_one_strand_per_component`: the permutation is the identity exactly when every cycle has
  one strand, so "pure" and "one closure component per strand" are the same condition.
* `swap_pow_eq_one_iff`, `two_strand_label_preserving_iff`: on two strands with unlike labels, the
  word `σ₀^m` (permutation `swap 0 1 ^ m`) can be closed exactly when `m` is even.
* `const_labels_preserved`: when all labels are equal, every permutation preserves them, so the
  condition says nothing about words on one repeated object.

No ring, no `q`, no category, no `classical` tactic, no `sorry`; axioms: `propext`, `Classical.choice`, `Quot.sound`.

## References

* [kassel-turaev2008] C. Kassel, V. Turaev, *Braid Groups*, GTM 247, Springer 2008, §1.3 (the
  permutation of a braid; pure braids as its kernel).
* [etingof2015] P. Etingof et al., *Tensor Categories*, AMS 2015, Lemma 1.5.2 (Schur's lemma).
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0LabelledClosurePurity

open Equiv

variable {n : ℕ} {L : Type*}

/-- **Unlike labels force purity.** If the strand labels are pairwise distinct and the permutation
carries every label to itself, the permutation is the identity. -/
theorem perm_eq_one_of_injective_labels (ℓ : Fin n → L) (hℓ : Function.Injective ℓ)
    (π : Perm (Fin n)) (h : ∀ i, ℓ (π i) = ℓ i) : π = 1 := by
  ext i
  exact congrArg Fin.val (hℓ (h i))

/-- A label-preserving permutation keeps the label constant along each of its cycles: every strand
`(π ^ k) i` of the closure component through `i` carries the label of `i`. -/
theorem label_const_on_orbit (ℓ : Fin n → L) (π : Perm (Fin n)) (h : ∀ i, ℓ (π i) = ℓ i)
    (i : Fin n) : ∀ k : ℕ, ℓ ((π ^ k) i) = ℓ i := by
  intro k
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ', Perm.mul_apply, h, ih]

/-- **Pure means one strand per closure component.** The permutation is the identity exactly when
no strand reaches a different strand along its cycle. -/
theorem pure_iff_one_strand_per_component (π : Perm (Fin n)) :
    π = 1 ↔ ∀ i j : Fin n, (∃ k : ℕ, (π ^ k) i = j) → j = i := by
  constructor
  · rintro rfl i j ⟨k, hk⟩
    simpa using hk.symm
  · intro h
    ext i
    exact congrArg Fin.val (h i (π i) ⟨1, by simp⟩)

/-- The two-strand crossing permutation has order two: `swap 0 1 ^ m = 1` exactly when `m` is
even. -/
theorem swap_pow_eq_one_iff (m : ℕ) : (swap (0 : Fin 2) 1) ^ m = 1 ↔ Even m := by
  have h2 : (swap (0 : Fin 2) 1) ^ 2 = 1 := by rw [sq, swap_mul_self]
  constructor
  · intro h
    rcases Nat.even_or_odd m with he | ⟨k, rfl⟩
    · exact he
    · exfalso
      rw [pow_succ, pow_mul, h2, one_pow, one_mul] at h
      have := congrArg (fun p : Perm (Fin 2) => p 0) h
      simp at this
  · rintro ⟨k, rfl⟩
    rw [← two_mul, pow_mul, h2, one_pow]

/-- **Two unlike strands close only under an even power.** If the two strands carry different
labels, the word `σ₀^m` carries the labels to themselves exactly when `m` is even; its closure is
then the two-component torus link `T(2, m)`. -/
theorem two_strand_label_preserving_iff (ℓ : Fin 2 → L) (hne : ℓ 0 ≠ ℓ 1) (m : ℕ) :
    (∀ i, ℓ (((swap (0 : Fin 2) 1) ^ m) i) = ℓ i) ↔ Even m := by
  have hinj : Function.Injective ℓ := by
    intro a b hab
    fin_cases a <;> fin_cases b
    · rfl
    · exact absurd hab hne
    · exact absurd hab.symm hne
    · rfl
  constructor
  · intro h
    exact (swap_pow_eq_one_iff m).1 (perm_eq_one_of_injective_labels ℓ hinj _ h)
  · intro he i
    rw [(swap_pow_eq_one_iff m).2 he]
    rfl

/-- **Non-vacuity of the other case.** When every strand carries the same label, every permutation
preserves the labels, so closability puts no condition on words on one repeated object. -/
theorem const_labels_preserved (x : L) (π : Perm (Fin n)) :
    ∀ i, (fun _ : Fin n => x) (π i) = (fun _ : Fin n => x) i :=
  fun _ => rfl

end QOU.PreTranscription.T0LabelledClosurePurity
