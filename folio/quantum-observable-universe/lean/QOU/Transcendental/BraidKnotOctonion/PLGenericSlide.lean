/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLVertexSlide
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Analysis.Normed.Module.Basic
import QOU.Core.PL.LinkPositions

/-!
# Small generic vertex slides are Δ-equivalences (issue #8902, stage 3, part 1)

Stage 3 of #8902 puts a polygonal link in general position with respect to a projection by
moving its vertices one at a time. This file proves the step: **moving one vertex `b` to a point
`c` close to `b`, and off three planes through `b`, is a Δ-equivalence.**

## Vertex positions

To move vertices one at a time without re-indexing, a link is described by its *shape* (the
number of components and the number of vertices of each) and a *position* map from vertex slots
to `E`:

* `Shape` — `k` components, component `i` with `n i + 1 ≥ 3` vertices.
* `Shape.Slot` — a vertex slot `⟨i, j⟩`; `nx` and `pv` are the next and previous slot of the
  same component. Slot `e` also names the edge from vertex `e` to vertex `nx e`.
* `Shape.edgeW W e` — that edge, for positions `W : σ.Slot → E`.
* `Shape.Simple W` — the positions are injective; an edge meets the next edge in their shared
  vertex and is disjoint from every edge that is not adjacent to it. This is the condition that
  all components are simple and pairwise disjoint (`Shape.Simple.isSimple`,
  `Shape.Simple.disjoint`), stated once for the whole link.
* `Shape.link W h` — the polygonal link with these positions; `PolygonalLink.posOf L` recovers
  positions from a link, and `link (posOf L) _ = L` (`link_posOf`).

## What is a THEOREM here

* `Shape.link_carrier` — the point set of `link W h` is the union of the edges `edgeW W e`.
* `Shape.deltaEquiv_update` — moving the vertex in slot `s` to `c` is a Δ-equivalence whenever
  the triangle conditions of `PolygonalLink.deltaEquiv_setLast` hold; this re-indexes the
  component so that `s` is its last vertex and applies that lemma.
* `Shape.Simple.exists_slide` — **the small generic slide.** For simple positions `W` and a slot
  `s` with vertex `b`, neighbours `a = W (pv s)`, `d = W (nx s)` and second neighbours
  `a' = W (pv (pv s))`, `e = W (nx (nx s))`, there is `ε > 0` such that for every `c` with
  `dist c b < ε` and `c - b` outside the three spans `⟨a - b, d - b⟩`, `⟨d - b, e - b⟩`,
  `⟨a - b, a' - b⟩`, the moved positions are simple and the two links are Δ-equivalent.

The distance bound keeps the two swept triangles away from the edges that are not adjacent to
the moved ones (compactness, `IsCompact.exists_thickening_subset_open`); the three span conditions
keep them off the adjacent edges (a linear-algebra argument). Nothing here is specific to `ℝ³`:
`E` is any real normed space. In `ℝ³` each span is a proper subspace, so generic `c` satisfy
the three conditions; that is used in `PLRegularProjection.lean`.

## Moved to Core

`Shape`, `Shape.Slot`, `nx`, `pv` and their finite combinatorics, together with the
cyclic-shift arithmetic (`sh_last`, `sh_zero`, …), now live in `QOU.Core.PL.LinkShape`.
Positions, `edgeW`, `Simple`, `poly`, `link`, `deltaEquiv_update`, `simple_of` and
`posOf` hold over any ordered commutative ring and now live in `QOU.Core.PL.LinkPositions`
(the scalar is explicit there: `edgeW ℝ W`). Same names; strangler bean `qou-tnz4`.

The archimedean step of `Shape.Simple.exists_slide` (the ε-neighbourhood from compactness,
`IsCompact.exists_thickening_subset_open`; the rest is linear algebra) is in the chain module
`PLGenericSlide/SimpleExistsSlide`.

## What is NOT proved here

* Regular projections themselves: `PLRegularProjection.lean`.

This file is split into a chain under `PLGenericSlide/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

Archimedean step: T3 isCompact_segment''
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

namespace Shape

variable {σ : Shape}

/-! ## Convex geometry of the two swept triangles -/

section Geometry

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma isCompact_segment'' (x y : E) : IsCompact (segment ℝ x y) := by
  rw [segment_eq_image]
  exact isCompact_Icc.image (((continuous_const.sub continuous_id).smul continuous_const).add
    (continuous_id.smul continuous_const))

lemma mem_convexHull_triple {p q r x : E} (hx : x ∈ convexHull ℝ {p, q, r}) :
    ∃ α β γ : ℝ, 0 ≤ α ∧ 0 ≤ β ∧ 0 ≤ γ ∧ α + β + γ = 1 ∧ x = α • p + β • q + γ • r := by
  let C : Set E := {x | ∃ α β γ : ℝ, 0 ≤ α ∧ 0 ≤ β ∧ 0 ≤ γ ∧ α + β + γ = 1 ∧
    x = α • p + β • q + γ • r}
  have hC : Convex ℝ C := by
    rintro _ ⟨α, β, γ, hα, hβ, hγ, hs, rfl⟩ _ ⟨α', β', γ', hα', hβ', hγ', hs', rfl⟩ a b ha hb hab
    refine ⟨a * α + b * α', a * β + b * β', a * γ + b * γ', by positivity, by positivity,
      by positivity, by linear_combination a * hs + b * hs' + hab, ?_⟩
    simp only [smul_add, smul_smul, add_smul]; abel
  have hsub : ({p, q, r} : Set E) ⊆ C := by
    intro y hy
    simp only [mem_insert_iff, mem_singleton_iff] at hy
    rcases hy with rfl | rfl | rfl
    · exact ⟨1, 0, 0, by norm_num, le_rfl, le_rfl, by norm_num, by simp⟩
    · exact ⟨0, 1, 0, le_rfl, by norm_num, le_rfl, by norm_num, by simp⟩
    · exact ⟨0, 0, 1, le_rfl, le_rfl, by norm_num, by norm_num, by simp⟩
  exact convexHull_min hsub hC hx

/-- If `γ • C` lies in a submodule `S` and `C ∉ S`, then `γ = 0`. -/
lemma eq_zero_of_smul_mem {S : Submodule ℝ E} {C : E} (hC : C ∉ S) {γ : ℝ}
    (h : γ • C ∈ S) : γ = 0 := by
  by_contra hγ
  apply hC
  have : C = γ⁻¹ • (γ • C) := by rw [smul_smul, inv_mul_cancel₀ hγ, one_smul]
  rw [this]
  exact S.smul_mem _ h

lemma mem_span_left (u w : E) : u ∈ Submodule.span ℝ {u, w} :=
  Submodule.subset_span (by simp)

lemma mem_span_right (u w : E) : w ∈ Submodule.span ℝ {u, w} :=
  Submodule.subset_span (by simp)

end Geometry

/-! ## The small generic slide -/

section Slide

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {σ : Shape} {W : σ.Slot → E}

/-- **No spike at a vertex**: in simple positions, `d - b` is not a non-negative multiple of
`a - b`, where `a, b, d` are consecutive vertices. -/
lemma Simple.no_spike (hW : Simple ℝ W) (s : σ.Slot) {μ : ℝ} (hμ : 0 ≤ μ) :
    W (nx s) - W s ≠ μ • (W (pv s) - W s) := by
  intro h
  have hadj := hW.adj (pv s)
  rw [nx_pv, edgeW_pv] at hadj
  rcases le_or_gt μ 1 with h1 | h1
  · have hd : W (nx s) ∈ segment ℝ (W (pv s)) (W s) := by
      refine ⟨μ, 1 - μ, hμ, by linarith, by ring, ?_⟩
      rw [sub_eq_iff_eq_add] at h
      rw [h]
      simp only [smul_sub, sub_smul, one_smul]; abel
    have : W (nx s) ∈ ({W s} : Set E) := hadj ▸ ⟨hd, right_mem_edgeW s⟩
    exact nx_ne s (hW.1 this)
  · have hμ0 : μ ≠ 0 := by positivity
    have ha : W (pv s) ∈ segment ℝ (W s) (W (nx s)) := by
      refine ⟨1 - μ⁻¹, μ⁻¹, by
        have : μ⁻¹ < 1 := inv_lt_one_of_one_lt₀ h1
        linarith, by positivity, by ring, ?_⟩
      have : W (pv s) = W s + μ⁻¹ • (W (nx s) - W s) := by
        rw [h, smul_smul, inv_mul_cancel₀ hμ0, one_smul]; abel
      rw [this]
      simp only [smul_sub, sub_smul, one_smul]; abel
    have : W (pv s) ∈ ({W s} : Set E) := hadj ▸ ⟨left_mem_segment ℝ _ _, ha⟩
    exact pv_ne s (hW.1 this)
end Slide
end Shape
end QOU.MathlibExt.PL
