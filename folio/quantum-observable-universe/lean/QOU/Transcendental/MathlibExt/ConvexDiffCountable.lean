/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.Complex.Convex
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# The identity theorem on a convex open set with countably many points removed

*Why.* Two points `a, b` of a convex open set are joined by the broken lines `a, c, b` with `c` on the
perpendicular bisector near the midpoint. There are uncountably many, and a removed point lies on
at most two of them.

Archimedean step: T1 `eqOn_convex_diff_countable`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex

/-- **A convex open set minus a countable set is preconnected.** -/
theorem isPreconnected_convex_diff_countable {C E : Set ℂ} (hc : Convex ℝ C) (ho : IsOpen C) (hE : E.Countable) :
    IsPreconnected (C \ E) := by
  refine isPreconnected_of_forall_pair fun a ha b hb => ?_
  rcases eq_or_ne a b with rfl | hab
  · exact ⟨{a}, by simpa using ha, rfl, rfl, isPreconnected_singleton⟩
  have hd : b - a ≠ 0 := sub_ne_zero.2 hab.symm
  let c : ℝ → ℂ := fun t => (a + b) / 2 + t * (I * (b - a))
  have hcc : Continuous c := by fun_prop
  have h0 : c 0 ∈ C := by
    have := hc.midpoint_mem ha.1 hb.1
    rw [midpoint_eq_smul_add] at this
    simpa [c, div_eq_inv_mul, mul_add] using this
  obtain ⟨δ, hδ, hδC⟩ := Metric.mem_nhds_iff.1 (hcc.continuousAt.preimage_mem_nhds (ho.mem_nhds h0))
  let g : ℂ → ℝ := fun e => ((e - a) / (b - a)).im / (2 * ((e - a) / (b - a)).re)
  let g' : ℂ → ℝ := fun e => -(((e - b) / (a - b)).im / (2 * ((e - b) / (a - b)).re))
  have hcount : (g '' E ∪ g' '' E).Countable := (hE.image _).union (hE.image _)
  obtain ⟨t, ht, htE⟩ : ∃ t ∈ Ioo 0 δ, t ∉ g '' E ∪ g' '' E := by
    by_contra hcon
    push_neg at hcon
    exact (Cardinal.Real.Ioo_countable_iff.1 (hcount.mono hcon)).not_gt hδ
  have htC : c t ∈ C := hδC (by simpa [abs_of_pos ht.1] using ht.2)
  have key : ∀ x y : ℂ, y - x ≠ 0 → ∀ u s : ℝ, 0 ≤ s → x + s * ((x + y) / 2 + u * (I * (y - x)) - x) ≠ x →
      ((x + s * ((x + y) / 2 + u * (I * (y - x)) - x) - x) / (y - x)).im /
        (2 * ((x + s * ((x + y) / 2 + u * (I * (y - x)) - x) - x) / (y - x)).re) = u := by
    intro x y hxy u s hs hne
    have hs0 : s ≠ 0 := by rintro rfl; simp at hne
    have e1 : (x + s * ((x + y) / 2 + u * (I * (y - x)) - x) - x) / (y - x) = ((s / 2 : ℝ) : ℂ) + (s * u : ℝ) * I := by
      field_simp; push_cast; ring
    rw [e1]
    simp only [add_re, add_im, ofReal_re, ofReal_im, mul_re, mul_im, I_re, I_im]
    simp only [mul_zero, mul_one, sub_zero, add_zero, zero_add]
    rw [show 2 * (s / 2) = s by ring, mul_div_cancel_left₀ _ hs0]
  have sub1 : segment ℝ a (c t) ⊆ C \ E := by
    intro e he
    refine ⟨hc.segment_subset ha.1 htC he, fun heE => htE (Or.inl ⟨e, heE, ?_⟩)⟩
    rw [segment_eq_image'] at he
    obtain ⟨s, hs, rfl⟩ := he
    simp only [real_smul] at heE ⊢
    exact key a b hd t s hs.1 fun h => ha.2 (h ▸ heE)
  have sub2 : segment ℝ b (c t) ⊆ C \ E := by
    intro e he
    refine ⟨hc.segment_subset hb.1 htC he, fun heE => htE (Or.inr ⟨e, heE, ?_⟩)⟩
    rw [segment_eq_image'] at he
    obtain ⟨s, hs, rfl⟩ := he
    simp only [real_smul] at heE ⊢
    have e2 : c t = (b + a) / 2 + ((-t : ℝ) : ℂ) * (I * (a - b)) := by simp only [c]; push_cast; ring
    rw [e2] at heE ⊢
    have := key b a (sub_ne_zero.2 hab) (-t) s hs.1 fun h => hb.2 (h ▸ heE)
    simp only [g']
    rw [this, neg_neg]
  exact ⟨segment ℝ a (c t) ∪ segment ℝ b (c t), union_subset sub1 sub2, Or.inl (left_mem_segment _ _ _),
    Or.inr (left_mem_segment _ _ _), (convex_segment _ _).isPreconnected.union (c t) (right_mem_segment _ _ _)
      (right_mem_segment _ _ _) (convex_segment _ _).isPreconnected⟩

/-- **Identity theorem** on such a set. -/
theorem eqOn_convex_diff_countable {C E : Set ℂ} (hc : Convex ℝ C) (ho : IsOpen C) (hE : E.Countable) {f g : ℂ → ℂ}
    (hf : ∀ x ∈ C, x ∉ E → AnalyticAt ℂ f x) (hg : ∀ x ∈ C, x ∉ E → AnalyticAt ℂ g x) {x₀ : ℂ} (h₀ : x₀ ∈ C)
    (h₀' : x₀ ∉ E) (h : ∃ᶠ x in 𝓝[≠] x₀, f x = g x) : ∀ x ∈ C, x ∉ E → f x = g x := fun x hx hx' =>
  AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq (fun y hy => hf y hy.1 hy.2) (fun y hy => hg y hy.1 hy.2)
    (isPreconnected_convex_diff_countable hc ho hE) ⟨h₀, h₀'⟩ h ⟨hx, hx'⟩

/-- The same when `f = g` on a nonempty open part. -/
theorem eqOn_convex_diff_countable_of_isOpen {C E U : Set ℂ} (hc : Convex ℝ C) (ho : IsOpen C) (hE : E.Countable)
    {f g : ℂ → ℂ} (hf : ∀ x ∈ C, x ∉ E → AnalyticAt ℂ f x) (hg : ∀ x ∈ C, x ∉ E → AnalyticAt ℂ g x) (hU : IsOpen U)
    (hne : (U ∩ C).Nonempty) (h : ∀ x ∈ U, x ∈ C → x ∉ E → f x = g x) : ∀ x ∈ C, x ∉ E → f x = g x := by
  obtain ⟨x₀, h1, h2⟩ := (Set.Countable.dense_compl ℝ hE).inter_open_nonempty _ (hU.inter ho) hne
  have hev : ∀ᶠ x in 𝓝 x₀, AnalyticAt ℂ f x ∧ AnalyticAt ℂ g x :=
    (hf x₀ h1.2 h2).eventually_analyticAt.and (hg x₀ h1.2 h2).eventually_analyticAt
  refine eqOn_convex_diff_countable hc ho hE hf hg h1.2 h2 ?_
  rw [frequently_iff]
  intro s hs
  obtain ⟨V, hV, hVo, hxV⟩ := mem_nhds_iff.1 (mem_nhdsWithin_iff_exists_mem_nhds_inter.1 hs).choose_spec.1
  obtain ⟨y, hy1, hy2⟩ := ((hE.union (countable_singleton x₀)).dense_compl ℝ).inter_open_nonempty _
    ((hU.inter ho).inter hVo) ⟨x₀, h1, hxV⟩
  rw [mem_compl_iff, mem_union, not_or] at hy2
  exact ⟨y, (mem_nhdsWithin_iff_exists_mem_nhds_inter.1 hs).choose_spec.2 ⟨hV hy1.2, hy2.2⟩, h y hy1.1.1 hy1.1.2 hy2.1⟩

end Complex
