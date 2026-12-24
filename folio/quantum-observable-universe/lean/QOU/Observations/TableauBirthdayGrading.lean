import QOU.Observations.HoefsmitBridge
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# The birthday grading of a sum over two-row tableaux

The birthday of a two-row standard tableau `t` with `n` boxes is the length of its sign sequence
(by Gonshor's theorem, the birthday of the dyadic surreal that the sequence names). A sum
`∑ t, w t` over tableaux, such as the character expansion of the Jones polynomial, can be graded by
birthday: `birthdayPart S w α` is the sum over the tableaux with birthday `α`.

This file defines that grading and shows that it carries no information beyond `n`. Every tableau
with `n` boxes has birthday `n - 1` (`birthday_eq`), so the graded sum is the whole sum in degree
`n - 1` and zero in every other degree (`birthdayPart_eq`). Two graded sums agree exactly when the
sums agree and either the strand numbers agree up to the convention `0 - 1 = 0`, or both sums vanish
(`birthdayPart_eq_iff`). In particular the grading changes when a braid is stabilised, although the
closure does not (`birthdayPart_ne_of_stabilise`).
-/

set_option autoImplicit false

namespace QOU.AppendixSurreals

variable {A : Type*} [AddCommMonoid A] {n m : ℕ}

/-- The birthday of a two-row standard tableau: the length of its sign sequence. -/
def tableauBirthday (t : StandardTwoRowTableau n) : ℕ := (hoefsmitSurrealSignSeq n t).length

/-- Every tableau with `n` boxes has birthday `n - 1`. -/
theorem birthday_eq (t : StandardTwoRowTableau n) : tableauBirthday t = n - 1 :=
  (hoefsmit_is_surreal_construction_full n).2.2.1 t

/-- The part of `∑ t ∈ S, w t` carried by the tableaux of birthday `α`. -/
def birthdayPart (S : Finset (StandardTwoRowTableau n)) (w : StandardTwoRowTableau n → A)
    (α : ℕ) : A :=
  ∑ t ∈ S with tableauBirthday t = α, w t

/-- The grading is concentrated in the single degree `n - 1`. -/
theorem birthdayPart_eq (S : Finset (StandardTwoRowTableau n)) (w : StandardTwoRowTableau n → A)
    (α : ℕ) : birthdayPart S w α = if α = n - 1 then ∑ t ∈ S, w t else 0 := by
  simp only [birthdayPart, birthday_eq]
  split_ifs with h
  · rw [Finset.filter_true_of_mem fun _ _ => h.symm]
  · rw [Finset.filter_false_of_mem fun _ _ e => h e.symm, Finset.sum_empty]

/-- Two graded sums agree exactly when the sums agree, in the same degree or with value zero. -/
theorem birthdayPart_eq_iff (S : Finset (StandardTwoRowTableau n))
    (w : StandardTwoRowTableau n → A) (S' : Finset (StandardTwoRowTableau m))
    (w' : StandardTwoRowTableau m → A) :
    birthdayPart S w = birthdayPart S' w' ↔
      ∑ t ∈ S, w t = ∑ t ∈ S', w' t ∧ (n - 1 = m - 1 ∨ ∑ t ∈ S, w t = 0) := by
  constructor
  · intro h
    have h1 := congrFun h (n - 1)
    have h2 := congrFun h (m - 1)
    rw [birthdayPart_eq, birthdayPart_eq, if_pos rfl] at h1
    rw [birthdayPart_eq, birthdayPart_eq, if_pos rfl] at h2
    by_cases e : n - 1 = m - 1
    · rw [if_pos e] at h1
      exact ⟨h1, .inl e⟩
    · rw [if_neg e] at h1
      rw [if_neg (Ne.symm e)] at h2
      exact ⟨h1.trans h2, .inr h1⟩
  · rintro ⟨h, h'⟩
    funext α
    rw [birthdayPart_eq, birthdayPart_eq]
    rcases h' with e | e
    · rw [e, h]
    · rw [← h, e, ite_self, ite_self]

/-- If the same nonzero sum is computed on `n + 1` and on `n + 2` strands, as for a braid and its
stabilisation, the two gradings differ. -/
theorem birthdayPart_ne_of_stabilise (S : Finset (StandardTwoRowTableau (n + 1)))
    (w : StandardTwoRowTableau (n + 1) → A) (S' : Finset (StandardTwoRowTableau (n + 2)))
    (w' : StandardTwoRowTableau (n + 2) → A) (h0 : ∑ t ∈ S, w t ≠ 0) :
    birthdayPart S w ≠ birthdayPart S' w' := by
  rw [Ne, birthdayPart_eq_iff]
  rintro ⟨-, h | h⟩
  · omega
  · exact h0 h

/-- **The birthday grading of a tableau sum** (`prop:tableau-birthday-grading`): it has the
single degree `n - 1`; two graded sums agree exactly when the sums agree and the degrees agree or
the sums vanish; and a nonzero sum on `k + 1` and on `k + 2` boxes gives different gradings. -/
theorem tableau_birthday_grading (S : Finset (StandardTwoRowTableau n))
    (w : StandardTwoRowTableau n → A) :
    (∀ α, birthdayPart S w α = if α = n - 1 then ∑ t ∈ S, w t else 0) ∧
    (∀ (S' : Finset (StandardTwoRowTableau m)) (w' : StandardTwoRowTableau m → A),
      birthdayPart S w = birthdayPart S' w' ↔
        ∑ t ∈ S, w t = ∑ t ∈ S', w' t ∧ (n - 1 = m - 1 ∨ ∑ t ∈ S, w t = 0)) ∧
    (∀ (k : ℕ) (T : Finset (StandardTwoRowTableau (k + 1))) (v : StandardTwoRowTableau (k + 1) → A)
      (T' : Finset (StandardTwoRowTableau (k + 2))) (v' : StandardTwoRowTableau (k + 2) → A),
      ∑ t ∈ T, v t ≠ 0 → birthdayPart T v ≠ birthdayPart T' v') :=
  ⟨birthdayPart_eq S w, birthdayPart_eq_iff S w, fun _ T v T' v' h =>
    birthdayPart_ne_of_stabilise T v T' v' h⟩

end QOU.AppendixSurreals
