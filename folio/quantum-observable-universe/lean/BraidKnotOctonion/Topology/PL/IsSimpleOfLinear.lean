/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLPolygonalLink

/-!
# Simplicity of a polygon from linear functionals

Over an ordered commutative ring `𝕜`, a linear functional `f` separates segments:

* `segment_inter_segment_eq_of_lt`: if `f a < f b < f c` then `[a, b] ∩ [b, c] = {b}`.
* `disjoint_segment_of_lt`: if `f` is smaller at both ends of `[a, b]` than at both ends of
  `[c, d]` then the segments are disjoint.
* `eq_left_of_mem_segment_of_le`: a point of `[a, b]` where `f` is at most `f a < f b` is `a`.
* `Polygon.isSimple_of_linear`: a polygon with distinct vertices is simple when every two
  consecutive edges are separated in this way by some functional and any two non-adjacent edges
  are disjoint.

Ring arithmetic and the order only. No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

/-- On a segment a linear functional stays between its values at the ends. -/
lemma le_max_of_mem_segment (f : E →ₗ[𝕜] 𝕜) {a b x : E} (hx : x ∈ segment 𝕜 a b) :
    min (f a) (f b) ≤ f x ∧ f x ≤ max (f a) (f b) := by
  obtain ⟨s, t, hs, ht, hst, rfl⟩ := hx
  simp only [map_add, map_smul, smul_eq_mul]
  have h1 := min_le_left (f a) (f b); have h2 := min_le_right (f a) (f b)
  have h3 := le_max_left (f a) (f b); have h4 := le_max_right (f a) (f b)
  have e1 : min (f a) (f b) = s * min (f a) (f b) + t * min (f a) (f b) := by
    rw [← add_mul, hst, one_mul]
  have e2 : max (f a) (f b) = s * max (f a) (f b) + t * max (f a) (f b) := by
    rw [← add_mul, hst, one_mul]
  constructor <;> linarith [mul_le_mul_of_nonneg_left h1 hs, mul_le_mul_of_nonneg_left h2 ht,
    mul_le_mul_of_nonneg_left h3 hs, mul_le_mul_of_nonneg_left h4 ht]

/-- **Consecutive segments separated by a functional meet only in the common end.** -/
theorem segment_inter_segment_eq_of_lt (f : E →ₗ[𝕜] 𝕜) {a b c : E} (hab : f a < f b)
    (hbc : f b < f c) : segment 𝕜 a b ∩ segment 𝕜 b c = {b} := by
  ext x
  constructor
  · rintro ⟨⟨s, t, hs, ht, hst, rfl⟩, ⟨u, w, hu, hw, huw, h⟩⟩
    have hf := congrArg f h
    simp only [map_add, map_smul, smul_eq_mul] at hf
    have hs0 : s = 0 := by
      obtain rfl : t = 1 - s := by linarith
      obtain rfl : u = 1 - w := by linarith
      have h1 : 0 ≤ s * (f b - f a) := mul_nonneg hs (by linarith)
      have h2 : 0 ≤ w * (f c - f b) := mul_nonneg hw (by linarith)
      have h3 : s * (f b - f a) = 0 := by nlinarith
      rcases mul_eq_zero.mp h3 with h | h
      · exact h
      · exact absurd h (by linarith)
    subst hs0
    obtain rfl : t = 1 := by linarith
    simp
  · rintro rfl
    exact ⟨right_mem_segment 𝕜 a x, left_mem_segment 𝕜 x c⟩

/-- **Segments on two sides of a level of a functional are disjoint.** -/
theorem disjoint_segment_of_lt (f : E →ₗ[𝕜] 𝕜) {a b c d : E} (hac : f a < f c) (had : f a < f d)
    (hbc : f b < f c) (hbd : f b < f d) : Disjoint (segment 𝕜 a b) (segment 𝕜 c d) := by
  rw [Set.disjoint_left]
  intro x hx hx'
  have h1 := (le_max_of_mem_segment f hx).2
  have h2 := (le_max_of_mem_segment f hx').1
  have : max (f a) (f b) < min (f c) (f d) := max_lt (lt_min hac had) (lt_min hbc hbd)
  exact absurd (h2.trans h1) (not_le.mpr this)

/-- A point of `[a, b]` where a functional is at most its value at `a`, with `f a < f b`, is `a`. -/
theorem eq_left_of_mem_segment_of_le (f : E →ₗ[𝕜] 𝕜) {a b y : E} (hab : f a < f b)
    (hy : y ∈ segment 𝕜 a b) (hfy : f y ≤ f a) : y = a := by
  obtain ⟨s, t, hs, ht, hst, rfl⟩ := hy
  simp only [map_add, map_smul, smul_eq_mul] at hfy
  obtain rfl : s = 1 - t := by linarith
  have : t * (f b - f a) ≤ 0 := by nlinarith
  have ht0 : t = 0 := by
    by_contra h0
    exact absurd this (not_le.mpr (mul_pos (lt_of_le_of_ne ht (Ne.symm h0)) (by linarith)))
  subst ht0; simp

namespace Polygon

/-- **Simplicity from functionals.** A polygon with distinct vertices is simple when, for every
vertex `i`, some functional increases strictly along `v i, v (next i), v (next (next i))`, and
any two edges that share no vertex index are disjoint. -/
theorem isSimple_of_linear (P : Polygon 𝕜 E) (hinj : Function.Injective P.v)
    (hadj : ∀ i, ∃ f : E →ₗ[𝕜] 𝕜, f (P.v i) < f (P.v (P.next i)) ∧
      f (P.v (P.next i)) < f (P.v (P.next (P.next i))))
    (hdisj : ∀ i j, i ≠ j → j ≠ P.next i → i ≠ P.next j → Disjoint (P.edge i) (P.edge j)) :
    P.IsSimple := by
  refine ⟨hinj, fun i j hij => ?_⟩
  split_ifs with h1 h2
  · subst h1
    obtain ⟨f, ha, hb⟩ := hadj i
    exact segment_inter_segment_eq_of_lt f ha hb
  · subst h2
    obtain ⟨f, ha, hb⟩ := hadj j
    rw [inter_comm]
    exact segment_inter_segment_eq_of_lt f ha hb
  · exact (hdisj i j hij h1 h2).inter_eq

end Polygon

end QOU.MathlibExt.PL
