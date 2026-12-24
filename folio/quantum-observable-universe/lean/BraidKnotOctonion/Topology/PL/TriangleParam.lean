/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Convex.Hull
import Mathlib.Tactic

/-!
# A triangle and its two parameters, over an ordered ring

For three points `a, b, c` of a module over an ordered commutative ring `𝕜`:

* `triParams`: the parameters `(s, t)` with `0 ≤ s`, `0 ≤ t`, `s + t ≤ 1`;
* `triPt a b c (s, t) = a + s • (b - a) + t • (c - a)`;
* `convexHull_triple_subset_image`: every point of `convexHull {a, b, c}` is a `triPt`;
* `convexHull_triple_eq_image_of_inv`: equality, when every positive scalar is invertible;
* `convexHull_pair_dup`: a triangle with a repeated vertex is a segment.

No norm, topology or limit. Extracted from `QOU.Transcendental.BraidKnotOctonion.PLStability`,
where the scalars were `ℝ`, by the per-theorem transcendental strangler (bean `qou-tnz4`). Names
and namespace are unchanged.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

/-- The closed triangle of parameters `s, t ≥ 0`, `s + t ≤ 1`. -/
def triParams : Set (𝕜 × 𝕜) := {p | 0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1 + p.2 ≤ 1}

/-- The triangle with vertices `a, b, c`, parametrized. -/
def triPt (a b c : E) (p : 𝕜 × 𝕜) : E := a + p.1 • (b - a) + p.2 • (c - a)

/-- **The triangle lies in its parametrized image**, over any ordered commutative ring. -/
lemma convexHull_triple_subset_image (a b c : E) :
    convexHull 𝕜 {a, b, c} ⊆ triPt a b c '' (triParams : Set (𝕜 × 𝕜)) := by
  refine convexHull_min ?_ ?_
  · intro x hx
    rcases hx with rfl | rfl | rfl
    · exact ⟨(0, 0), ⟨le_rfl, le_rfl, by norm_num⟩, by simp [triPt]⟩
    · exact ⟨(1, 0), ⟨by norm_num, le_rfl, by norm_num⟩, by simp [triPt]⟩
    · exact ⟨(0, 1), ⟨le_rfl, by norm_num, by norm_num⟩, by simp [triPt]⟩
  · intro x hx y hy α β hα hβ hαβ
    obtain ⟨⟨s, t⟩, ⟨hs, ht, hst⟩, rfl⟩ := hx
    obtain ⟨⟨s', t'⟩, ⟨hs', ht', hst'⟩, rfl⟩ := hy
    refine ⟨(α * s + β * s', α * t + β * t'), ⟨by positivity, by positivity, ?_⟩, ?_⟩
    · nlinarith
    · simp only [triPt, smul_add, add_smul, smul_smul]
      rw [show (α : 𝕜) = 1 - β by linarith]
      simp only [sub_smul, one_smul]; abel

lemma convexHull_pair_dup (a b : E) : convexHull 𝕜 {a, b, b} = segment 𝕜 a b := by
  rw [Set.insert_eq_of_mem (Set.mem_singleton b), convexHull_pair]

/-- **The triangle is its parametrized image**, when positive scalars are invertible: the point
with parameters `(s, t)` is a convex combination of `a` and a point of `[b, c]` whose weights are
`s` and `t` divided by `s + t`. -/
lemma convexHull_triple_eq_image_of_inv (hinv : ∀ t : 𝕜, 0 < t → ∃ u, t * u = 1) (a b c : E) :
    convexHull 𝕜 {a, b, c} = triPt a b c '' (triParams : Set (𝕜 × 𝕜)) := by
  apply Subset.antisymm (convexHull_triple_subset_image a b c)
  rintro _ ⟨⟨s, t⟩, ⟨hs, ht, hst⟩, rfl⟩
  have hconv := convex_convexHull 𝕜 ({a, b, c} : Set E)
  have ha : a ∈ convexHull 𝕜 ({a, b, c} : Set E) := subset_convexHull 𝕜 _ (by simp)
  have hb : b ∈ convexHull 𝕜 ({a, b, c} : Set E) := subset_convexHull 𝕜 _ (by simp)
  have hc : c ∈ convexHull 𝕜 ({a, b, c} : Set E) := subset_convexHull 𝕜 _ (by simp)
  simp only at hs ht hst
  rcases (add_nonneg hs ht).eq_or_lt with h0 | hpos
  · obtain rfl : s = 0 := by linarith
    obtain rfl : t = 0 := by linarith
    simpa [triPt] using ha
  · obtain ⟨u, hu⟩ := hinv _ hpos
    have hu0 : 0 ≤ u := by
      by_contra h
      push_neg at h
      have := mul_neg_of_pos_of_neg hpos h
      rw [hu] at this
      linarith
    have hy : (s * u) • b + (t * u) • c ∈ convexHull 𝕜 ({a, b, c} : Set E) :=
      hconv hb hc (mul_nonneg hs hu0) (mul_nonneg ht hu0) (by rw [← add_mul, hu])
    have := hconv ha hy (by linarith : 0 ≤ 1 - (s + t)) hpos.le (by ring)
    convert this using 1
    have e1 : (s + t) * (s * u) = s := by linear_combination s * hu
    have e2 : (s + t) * (t * u) = t := by linear_combination t * hu
    rw [smul_add, smul_smul, smul_smul, e1, e2]
    simp only [triPt]
    module

end QOU.MathlibExt.PL
