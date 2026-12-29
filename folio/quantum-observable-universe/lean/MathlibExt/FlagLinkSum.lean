import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.Regular
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring

/-!
# A sum over the links of the vertices that vanishes

The flags of a triangulation carry signs and involutions `r₁, r₂, r₃` that change the edge, the face, and the tetrahedron. Let `A` be a function of the edges
and `B` a function of the faces in the links of the vertices, which both change by `M` across a side. Then the sum of `M (A - B)` over the glued pairs of flags
is `0`. This is the fact that the product of a class in the first cohomology of an oriented surface with itself is `0`.
-/

set_option autoImplicit false

namespace MathlibExt.FlagLinkSum

open Finset

/-- **The sum over the links vanishes.** -/
theorem sum_eq_zero {R F : Type*} [CommRing R] (h2 : IsLeftRegular (2 : R)) [Fintype F] {ε : F → ℤ} (hε : ∀ x, ε x = 1 ∨ ε x = -1) {r₁ r₂ r₃ : F → F}
    (i1 : Function.Involutive r₁) (i2 : Function.Involutive r₂) (i3 : Function.Involutive r₃) (s1 : ∀ x, ε (r₁ x) = -ε x) (s2 : ∀ x, ε (r₂ x) = -ε x)
    (s3 : ∀ x, ε (r₃ x) = -ε x) {M A B : F → R} (hA : ∀ x, A (r₃ x) = A x - M x) (hB : ∀ x, B (r₃ x) = B x - M x) (hM1 : ∀ x, M (r₁ x) = M x)
    (hA2 : ∀ x, A (r₂ x) = A x) (hB1 : ∀ x, B (r₁ x) = B x) :
    ∑ x ∈ univ.filter (ε · = 1), M x * (A x - B x) = 0 := by
  -- a function that an involution with sign preserves
  have key : ∀ {r : F → F}, Function.Involutive r → (∀ x, ε (r x) = -ε x) → ∀ {f : F → R}, (∀ x, f (r x) = f x) → ∑ x, (ε x : R) * f x = 0 :=
    fun {r} hr hs {f} hf => by
      have h1 : ∑ x, (ε x : R) * f x = ∑ x, (ε (r x) : R) * f (r x) := (hr.bijective.sum_comp fun x => (ε x : R) * f x).symm
      simp only [hs, hf, Int.cast_neg, neg_mul, sum_neg_distrib] at h1
      exact h2 (show 2 * _ = 2 * _ by linear_combination h1)
  have M3 : ∀ x, M (r₃ x) = -M x := fun x => by
    have := hA (r₃ x)
    rw [i3, hA] at this
    linear_combination this
  have a1 := key i1 s1 (f := fun x => M x * B x) fun x => by beta_reduce; rw [hM1, hB1]
  have a2 := key i2 s2 (f := fun x => A x * A x) fun x => by beta_reduce; rw [hA2]
  have a3 := key i3 s3 (f := fun x => A (r₃ x) * A x) fun x => by beta_reduce; rw [i3, mul_comm]
  have all : ∑ x, (ε x : R) * (M x * (A x - B x)) = 0 := by
    have : ∀ x, (ε x : R) * (M x * (A x - B x)) = (ε x : R) * (A x * A x) - (ε x : R) * (A (r₃ x) * A x) - (ε x : R) * (M x * B x) := fun x => by
      rw [hA]; ring
    simp only [this, sum_sub_distrib, a1, a2, a3, sub_zero]
  -- the negative flags
  have hs : ∑ x, (ε x : R) * (M x * (A x - B x)) = 2 * ∑ x ∈ univ.filter (ε · = 1), M x * (A x - B x) := by
    rw [← sum_filter_add_sum_filter_not univ (ε · = 1), two_mul]
    congr 1
    · refine sum_congr rfl fun x hx => ?_
      rw [(mem_filter.1 hx).2, Int.cast_one, one_mul]
    · refine sum_nbij' r₃ r₃ (fun x hx => ?_) (fun x hx => ?_) (fun x _ => i3 x) (fun x _ => i3 x) fun x hx => ?_
      · have h1 := (hε x).resolve_left (mem_filter.1 hx).2
        exact mem_filter.2 ⟨mem_univ _, by rw [s3, h1, neg_neg]⟩
      · have h1 := (mem_filter.1 hx).2
        exact mem_filter.2 ⟨mem_univ _, by rw [s3, h1]; decide⟩
      · rw [(hε x).resolve_left (mem_filter.1 hx).2, M3, hA, hB]
        push_cast
        ring
  exact h2 (show 2 * _ = 2 * _ by rw [← hs, all, mul_zero])

end MathlibExt.FlagLinkSum
