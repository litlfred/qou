import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.Regular
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Fintype.BigOperators

/-!
# A sum over the links of the vertices that vanishes

The flags of a triangulation carry signs and involutions `r₁, r₂, r₃` that change the edge, the face, and the tetrahedron. Let `M` be a function of the faces
at a vertex that has a potential `ρ` around every edge. Then the sum of `M (g - g')` over the glued pairs of flags is `0` for all functions `g` of the
edges and `g'` of the faces at the vertices.
-/

set_option autoImplicit false

namespace MathlibExt.FlagLinkSum

open Finset

/-- **The sum over the links vanishes.** -/
theorem sum_eq_zero {R F : Type*} [CommRing R] (h2 : IsLeftRegular (2 : R)) [Fintype F] {ε : F → ℤ} (hε : ∀ x, ε x = 1 ∨ ε x = -1) {r₁ r₂ r₃ : F → F}
    (i1 : Function.Involutive r₁) (i2 : Function.Involutive r₂) (i3 : Function.Involutive r₃) (s1 : ∀ x, ε (r₁ x) = -ε x) (s2 : ∀ x, ε (r₂ x) = -ε x)
    (s3 : ∀ x, ε (r₃ x) = -ε x) {M ρ g g' : F → R} (hM : ∀ x, M x = ρ (r₃ x) - ρ x) (hM1 : ∀ x, M (r₁ x) = M x) (hρ : ∀ x, ρ (r₂ x) = ρ x)
    (g2 : ∀ x, g (r₂ x) = g x) (g3 : ∀ x, g (r₃ x) = g x) (g1' : ∀ x, g' (r₁ x) = g' x) (g3' : ∀ x, g' (r₃ x) = g' x) :
    ∑ x ∈ univ.filter (ε · = 1), M x * (g x - g' x) = 0 := by
  -- a function that an involution with sign preserves
  have key : ∀ {r : F → F}, Function.Involutive r → (∀ x, ε (r x) = -ε x) → ∀ {f : F → R}, (∀ x, f (r x) = f x) → 2 * ∑ x, (ε x : R) * f x = 0 :=
    fun {r} hr hs {f} hf => by
      have h1 : ∑ x, (ε x : R) * f x = ∑ x, (ε (r x) : R) * f (r x) := (hr.bijective.sum_comp fun x => (ε x : R) * f x).symm
      simp only [hs, hf, Int.cast_neg, neg_mul, sum_neg_distrib] at h1
      linear_combination h1
  have M3 : ∀ x, M (r₃ x) = -M x := fun x => by rw [hM, hM, i3]; ring
  have a1 := h2 ((key i1 s1 (f := fun x => M x * g' x) fun x => by beta_reduce; rw [hM1, g1']).trans (mul_zero _).symm)
  have a2 := h2 ((key i2 s2 (f := fun x => ρ x * g x) fun x => by beta_reduce; rw [hρ, g2]).trans (mul_zero _).symm)
  have a3 : ∑ x, (ε x : R) * (ρ (r₃ x) * g x) = -∑ x, (ε x : R) * (ρ x * g x) := by
    rw [← i3.bijective.sum_comp fun x => (ε x : R) * (ρ (r₃ x) * g x), ← sum_neg_distrib]
    refine sum_congr rfl fun x _ => ?_
    rw [s3, i3, g3]
    push_cast
    ring
  have h4 : ∑ x, (ε x : R) * (M x * (g x - g' x)) = 0 := by
    calc ∑ x, (ε x : R) * (M x * (g x - g' x)) =
        ∑ x, (ε x : R) * (ρ (r₃ x) * g x) - ∑ x, (ε x : R) * (ρ x * g x) - ∑ x, (ε x : R) * (M x * g' x) := by
          rw [← sum_sub_distrib, ← sum_sub_distrib]
          exact sum_congr rfl fun x _ => by rw [hM]; ring
      _ = 0 := by rw [a3, a1, a2]; ring
  have h5 : ∑ x, (ε x : R) * (M x * (g x - g' x)) = 2 * ∑ x ∈ univ.filter (ε · = 1), M x * (g x - g' x) := by
    rw [two_mul, ← sum_filter_add_sum_filter_not univ (ε · = 1)]
    refine congrArg₂ (· + ·) (sum_congr rfl fun x hx => by rw [(mem_filter.1 hx).2]; simp) ?_
    refine sum_bij (fun x _ => r₃ x) (fun x hx => ?_) (fun _ _ _ _ e => i3.injective e) (fun x hx => ⟨r₃ x, ?_, i3 x⟩) fun x hx => ?_
    · have := (hε x).resolve_left (mem_filter.1 hx).2
      simp [s3, this]
    · have := (mem_filter.1 hx).2
      simp [s3, this]
    · have := (hε x).resolve_left (mem_filter.1 hx).2
      rw [this, M3, g3, g3']
      push_cast
      ring
  exact h2 ((h5.symm.trans h4).trans (mul_zero _).symm)

end MathlibExt.FlagLinkSum
