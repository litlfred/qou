/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.LinearAlgebra.Ray
import BraidKnotOctonion.Topology.PL.TriangleParam

/-!
# The two edges at a corner, over an ordered ring

`v` is a vertex with neighbours `a` and `b`, in a torsion-free module over an ordered commutative
ring `𝕜`. The point `ratioPt r x y = x + r • (y - x)` is the point at ratio `r` from `x` to `y`.

* `eq_zero_of_smul_eq_smul_of_not_sameRay`: two non-negative multiples of non-parallel vectors
  agree only when both are zero.
* `ratioPt_mem_openSegment`, `ratioPt_mem_segment`, `ratioPt_ne_left`, `ratioPt_ne_right`,
  `left_notMem_segment_ratioPt`, `right_notMem_segment_ratioPt`, `segment_ratioPt_subset`,
  `segment_ratioPt_subset'`: where `ratioPt r x y` sits on `[x, y]`.
* `segment_inter_cornerTriangle`: the small corner triangle at `v` meets the edge `[q, a]` only
  at `q`.
* `ratioPt_notMem_segment`: the buffer `q` is not on `[p, v]`.

No division, norm or topology. Extracted from
`QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear` and generalised from `ℝ` by the
per-theorem transcendental strangler (bean `qou-tnz4`). Names and namespace are unchanged.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

/-- The point at ratio `r` from `x` towards `y`. -/
def ratioPt (r : 𝕜) (x y : E) : E := x + r • (y - x)

lemma ratioPt_mem_openSegment {r : 𝕜} (hr0 : 0 < r) (hr1 : r < 1) (x y : E) :
    ratioPt r x y ∈ openSegment 𝕜 x y :=
  ⟨1 - r, r, by linarith, hr0, by ring, by simp only [ratioPt]; module⟩

lemma ratioPt_mem_segment {r : 𝕜} (hr0 : 0 ≤ r) (hr1 : r ≤ 1) (x y : E) :
    ratioPt r x y ∈ segment 𝕜 x y := by
  rw [segment_eq_image']; exact ⟨r, ⟨hr0, hr1⟩, rfl⟩

lemma segment_ratioPt_subset {r : 𝕜} (hr0 : 0 ≤ r) (hr1 : r ≤ 1) (x y : E) :
    segment 𝕜 x (ratioPt r x y) ⊆ segment 𝕜 x y :=
  (convex_segment x y).segment_subset (left_mem_segment 𝕜 x y) (ratioPt_mem_segment hr0 hr1 x y)

lemma segment_ratioPt_subset' {r : 𝕜} (hr0 : 0 ≤ r) (hr1 : r ≤ 1) (x y : E) :
    segment 𝕜 (ratioPt r x y) y ⊆ segment 𝕜 x y :=
  (convex_segment x y).segment_subset (ratioPt_mem_segment hr0 hr1 x y) (right_mem_segment 𝕜 x y)

/-! ## Statements that need a torsion-free module -/

variable [NoZeroSMulDivisors 𝕜 E]

/-- **Non-parallel vectors.** If `c • u = d • w` with `c, d ≥ 0`, `u, w ≠ 0` and `u, w` not on a
common ray, then `c = d = 0`. -/
theorem eq_zero_of_smul_eq_smul_of_not_sameRay {u w : E} (hu : u ≠ 0) (hw : w ≠ 0)
    (hns : ¬ SameRay 𝕜 u w) {c d : 𝕜} (hc : 0 ≤ c) (hd : 0 ≤ d) (h : c • u = d • w) :
    c = 0 ∧ d = 0 := by
  rcases hc.eq_or_lt with rfl | hc
  · rw [zero_smul, eq_comm, smul_eq_zero] at h
    exact ⟨rfl, h.resolve_right hw⟩
  · rcases hd.eq_or_lt with rfl | hd
    · rw [zero_smul] at h; replace h := eq_zero_or_eq_zero_of_smul_eq_zero h
      exact absurd (h.resolve_right hu) hc.ne'
    · exact absurd (Or.inr (Or.inr ⟨c, d, hc, hd, h⟩)) hns

omit [IsStrictOrderedRing 𝕜] in
lemma ratioPt_ne_left {r : 𝕜} (hr0 : 0 < r) {x y : E} (hxy : x ≠ y) : ratioPt r x y ≠ x := by
  intro h
  have : r • (y - x) = 0 := by simpa [ratioPt] using h
  replace this := eq_zero_or_eq_zero_of_smul_eq_zero this
  rcases this with h | h
  · exact hr0.ne' h
  · exact hxy (sub_eq_zero.mp h).symm

/-- `x` is not on `[ratioPt r x y, y]` for `r > 0`. -/
lemma left_notMem_segment_ratioPt {r : 𝕜} (hr0 : 0 < r) (hr1 : r ≤ 1) {x y : E}
    (hxy : x ≠ y) : x ∉ segment 𝕜 (ratioPt r x y) y := by
  rw [segment_eq_image']
  rintro ⟨θ, ⟨h0, h1⟩, h⟩
  simp only at h
  have e : (r + θ * (1 - r)) • (y - x) = 0 := by
    have : ratioPt r x y + θ • (y - ratioPt r x y) - x = 0 := by rw [h, sub_self]
    rw [← this]; simp only [ratioPt]; module
  replace e := eq_zero_or_eq_zero_of_smul_eq_zero e
  rcases e with e | e
  · nlinarith
  · exact hxy (sub_eq_zero.mp e).symm

/-- `y` is not on `[x, ratioPt r x y]` for `r < 1`. -/
lemma right_notMem_segment_ratioPt {r : 𝕜} (hr0 : 0 ≤ r) (hr1 : r < 1) {x y : E}
    (hxy : x ≠ y) : y ∉ segment 𝕜 x (ratioPt r x y) := by
  rw [segment_eq_image']
  rintro ⟨θ, ⟨h0, h1⟩, h⟩
  simp only at h
  have e : (1 - θ * r) • (y - x) = 0 := by
    have : y - (x + θ • (ratioPt r x y - x)) = 0 := by rw [h, sub_self]
    rw [← this]; simp only [ratioPt]; module
  replace e := eq_zero_or_eq_zero_of_smul_eq_zero e
  rcases e with e | e
  · nlinarith [mul_le_mul_of_nonneg_right h1 hr0]
  · exact hxy (sub_eq_zero.mp e).symm

/-- **The corner triangle meets the edge `[q, a]` only at `q`.** Here `q`, `p` are at ratio
`r` from `v` towards `a`, `b`. -/
theorem segment_inter_cornerTriangle {r : 𝕜} (hr0 : 0 < r) (hr1 : r < 1) {v a b : E}
    (ha : a - v ≠ 0) (hb : b - v ≠ 0) (hns : ¬ SameRay 𝕜 (a - v) (b - v)) :
    segment 𝕜 (ratioPt r v a) a ∩ convexHull 𝕜 {ratioPt r v a, ratioPt r v b, v} ⊆
      {ratioPt r v a} := by
  rintro z ⟨hz1, hz2⟩
  rw [segment_eq_image'] at hz1
  obtain ⟨θ, ⟨h0, h1⟩, rfl⟩ := hz1
  simp only at hz2 ⊢
  rw [show ({ratioPt r v a, ratioPt r v b, v} : Set E) = {v, ratioPt r v a, ratioPt r v b} by
    ext; simp only [mem_insert_iff, mem_singleton_iff]; tauto] at hz2
  obtain ⟨⟨α, β⟩, ⟨hα, hβ, hαβ⟩, he⟩ := convexHull_triple_subset_image _ _ _ hz2
  simp only [triPt, ratioPt] at he
  have key : (r + θ * (1 - r) - α * r) • (a - v) = (β * r) • (b - v) := by
    have : v + α • (v + r • (a - v) - v) + β • (v + r • (b - v) - v) -
        (v + r • (a - v) + θ • (a - (v + r • (a - v)))) = 0 := by rw [he, sub_self]
    rw [← sub_eq_zero, ← neg_eq_zero, ← this]; module
  obtain ⟨e1, e2⟩ := eq_zero_of_smul_eq_smul_of_not_sameRay ha hb hns
    (by nlinarith) (by positivity) key
  have hθ : θ = 0 := by nlinarith
  subst hθ
  simp [ratioPt]

/-- **The buffer `q` is not on `[p, v]`.** -/
theorem ratioPt_notMem_segment {r : 𝕜} (hr0 : 0 < r) {v a b : E}
    (ha : a - v ≠ 0) (hb : b - v ≠ 0) (hns : ¬ SameRay 𝕜 (a - v) (b - v)) :
    ratioPt r v a ∉ segment 𝕜 (ratioPt r v b) v := by
  rw [segment_eq_image']
  rintro ⟨θ, ⟨h0, h1⟩, h⟩
  simp only at h
  have key : r • (a - v) = ((1 - θ) * r) • (b - v) := by
    have : ratioPt r v b + θ • (v - ratioPt r v b) - ratioPt r v a = 0 := by rw [h, sub_self]
    rw [← sub_eq_zero, ← neg_eq_zero, ← this]; simp only [ratioPt]; module
  have := eq_zero_of_smul_eq_smul_of_not_sameRay ha hb hns hr0.le
    (mul_nonneg (by linarith) hr0.le) key
  exact hr0.ne' this.1

lemma ratioPt_ne_right {r : 𝕜} (hr1 : r < 1) {x y : E} (hxy : x ≠ y) : ratioPt r x y ≠ y := by
  intro h
  have : (1 - r) • (y - x) = 0 := by
    rw [← neg_eq_zero, ← sub_eq_zero.mpr h]; simp only [ratioPt]; module
  replace this := eq_zero_or_eq_zero_of_smul_eq_zero this
  rcases this with h | h
  · linarith
  · exact hxy (sub_eq_zero.mp h).symm

end QOU.MathlibExt.PL
