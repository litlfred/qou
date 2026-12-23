/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.PL.IsSimpleOfLinear
import Mathlib.Analysis.Normed.Module.Basic

/-!
# Fine inscribed polygons of a closed curve are simple

Let `γ : ℝ → E` have period `1`. Suppose that, for some `δ, η > 0` and `M ≥ 0`,

* near every time `a`, a linear functional increases strictly along `γ` on `[a, a + δ]`;
* points of `γ` at times between `δ/4` and `1 - δ/4` apart are at distance at least `η`;
* `γ` is `M`-Lipschitz.

These are `FineBounds γ δ η M`. A *fine sample* is a strictly increasing list of times within one
period whose consecutive gaps, the closing one included, are at most `h`. When `h ≤ δ/8` and
`2Mh < η`, the polygon inscribed in `γ` at a fine sample is simple (`isSimple_inscribed`).

The proof sorts pairs of edges by how far apart their start times are. Far apart, the edges lie in
disjoint balls. Close together, the functional at the earlier time separates them.

Ring arithmetic and the order of `ℝ`, with the triangle inequality. No compactness argument here:
the constants come in as hypotheses. No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **Bounds on a closed curve** that make its fine inscribed polygons simple. -/
structure FineBounds (γ : ℝ → E) (δ η M : ℝ) : Prop where
  periodic : Function.Periodic γ 1
  delta_pos : 0 < δ
  eta_pos : 0 < η
  M_nonneg : 0 ≤ M
  mono : ∀ a, ∃ f : E →ₗ[ℝ] ℝ, StrictMonoOn (fun s => f (γ s)) (Icc a (a + δ))
  far : ∀ s t, δ / 4 ≤ t - s → t - s ≤ 1 - δ / 4 → η ≤ ‖γ t - γ s‖
  lip : ∀ s t, ‖γ t - γ s‖ ≤ M * |t - s|

/-- **A fine sample** of times: strictly increasing, within one period, with every gap (the
closing gap from the last time to the first time plus one included) at most `h`. -/
structure IsFineSample {n : ℕ} (σ : Fin (n + 1) → ℝ) (h : ℝ) : Prop where
  mono : StrictMono σ
  gap : ∀ i : Fin (n + 1), i ≠ Fin.last n → σ (i + 1) - σ i ≤ h
  wrap_lt : σ (Fin.last n) < σ 0 + 1
  wrap : σ 0 + 1 - σ (Fin.last n) ≤ h

/-- The polygon inscribed in `γ` at the times `σ`. -/
def inscribed (γ : ℝ → E) {n : ℕ} (hn : 2 ≤ n) (σ : Fin (n + 1) → ℝ) : Polygon ℝ E :=
  ⟨n, hn, fun i => γ (σ i)⟩

/-- The time of the end of edge `i`, lifted past the start time. -/
def endTime {n : ℕ} (σ : Fin (n + 1) → ℝ) (i : Fin (n + 1)) : ℝ :=
  σ (i + 1) + if i = Fin.last n then 1 else 0

lemma norm_sub_le_of_mem_segment {a b x : E} (hx : x ∈ segment ℝ a b) : ‖x - a‖ ≤ ‖b - a‖ := by
  obtain ⟨s, t, hs, ht, hst, rfl⟩ := hx
  obtain rfl : s = 1 - t := by linarith
  rw [show (1 - t) • a + t • b - a = t • (b - a) by module, norm_smul, Real.norm_of_nonneg ht]
  exact mul_le_of_le_one_left (norm_nonneg _) (by linarith)

/-- Segments with short steps from far-apart starts are disjoint. -/
lemma disjoint_segment_of_far {a b c d : E} {r : ℝ} (hab : ‖b - a‖ ≤ r) (hcd : ‖d - c‖ ≤ r)
    (hac : 2 * r < ‖c - a‖) : Disjoint (segment ℝ a b) (segment ℝ c d) := by
  rw [Set.disjoint_left]
  intro x hx hx'
  have h1 := (norm_sub_le_of_mem_segment hx).trans hab
  have h2 := (norm_sub_le_of_mem_segment hx').trans hcd
  have : ‖c - a‖ ≤ ‖x - a‖ + ‖x - c‖ := by
    calc ‖c - a‖ = ‖(x - a) - (x - c)‖ := by congr 1; abel
      _ ≤ _ := norm_sub_le _ _
  linarith

namespace IsFineSample

variable {n : ℕ} {σ : Fin (n + 1) → ℝ} {h : ℝ} (hS : IsFineSample σ h)
include hS

lemma sub_lt_one (i j : Fin (n + 1)) : σ j - σ i < 1 := by
  have := hS.mono.monotone (Fin.le_last j)
  have := hS.mono.monotone (Fin.zero_le i)
  linarith [hS.wrap_lt]

lemma lt_endTime (i : Fin (n + 1)) : σ i < endTime σ i := by
  unfold endTime
  split_ifs with hi
  · subst hi; rw [Fin.last_add_one]; linarith [hS.wrap_lt]
  · have : i < i + 1 := by
      rw [Fin.lt_def, Fin.val_add_one_of_lt (lt_of_le_of_ne (Fin.le_last i) hi)]; omega
    linarith [hS.mono this]

lemma endTime_le (i : Fin (n + 1)) : endTime σ i ≤ σ i + h := by
  unfold endTime
  split_ifs with hi
  · subst hi; rw [Fin.last_add_one]; linarith [hS.wrap]
  · linarith [hS.gap i hi]

/-- For `i < j`, edge `i` ends no later than edge `j` starts, and only when `j = i + 1`. -/
lemma endTime_le_of_lt {i j : Fin (n + 1)} (hij : i < j) :
    endTime σ i ≤ σ j ∧ (j ≠ i + 1 → endTime σ i < σ j) := by
  have hi : i ≠ Fin.last n := ne_of_lt (lt_of_lt_of_le hij (Fin.le_last j))
  have hv := Fin.val_add_one_of_lt (lt_of_le_of_ne (Fin.le_last i) hi)
  have hle : i + 1 ≤ j := by rw [Fin.le_def, hv]; exact hij
  unfold endTime
  rw [if_neg hi, add_zero]
  exact ⟨hS.mono.monotone hle, fun hne => hS.mono (lt_of_le_of_ne hle (Ne.symm hne))⟩

/-- For `i < j`, edge `j` ends no later than edge `i` starts, one period on, and only when
`i = j + 1`. -/
lemma endTime_le_add_one_of_lt {i j : Fin (n + 1)} (hij : i < j) :
    endTime σ j ≤ σ i + 1 ∧ (i ≠ j + 1 → endTime σ j < σ i + 1) := by
  unfold endTime
  split_ifs with hj
  · subst hj; rw [Fin.last_add_one]
    refine ⟨by linarith [hS.mono.monotone (Fin.zero_le i)], fun hne => ?_⟩
    have : (0 : Fin (n + 1)) < i := lt_of_le_of_ne (Fin.zero_le i) (Ne.symm hne)
    linarith [hS.mono this]
  · have := hS.mono.monotone (Fin.le_last (j + 1))
    have := hS.mono.monotone (Fin.zero_le i)
    have := hS.wrap_lt
    constructor <;> intros <;> linarith

end IsFineSample

namespace FineBounds

variable {γ : ℝ → E} {δ η M : ℝ} (hB : FineBounds γ δ η M)
include hB

lemma apply_endTime {n : ℕ} (σ : Fin (n + 1) → ℝ) (i : Fin (n + 1)) :
    γ (endTime σ i) = γ (σ (i + 1)) := by
  unfold endTime; split_ifs
  · exact hB.periodic _
  · rw [add_zero]

lemma norm_sub_le {s t h : ℝ} (hst : s ≤ t) (hth : t ≤ s + h) : ‖γ t - γ s‖ ≤ M * h := by
  refine (hB.lip s t).trans (mul_le_mul_of_nonneg_left ?_ hB.M_nonneg)
  rw [abs_of_nonneg (by linarith)]; linarith

/-- A functional increasing along `γ` on a window gives strict inequalities there. -/
lemma lt_of_window (a : ℝ) : ∃ f : E →ₗ[ℝ] ℝ, ∀ s t, a ≤ s → s < t → t ≤ a + δ →
    f (γ s) < f (γ t) := by
  obtain ⟨f, hf⟩ := hB.mono a
  exact ⟨f, fun s t has hst hta => hf ⟨has, by linarith⟩ ⟨by linarith, hta⟩ hst⟩

variable {n : ℕ} (hn : 2 ≤ n) {σ : Fin (n + 1) → ℝ}

lemma edge_eq (i : Fin (n + 1)) :
    (inscribed γ hn σ).edge i = segment ℝ (γ (σ i)) (γ (endTime σ i)) := by
  rw [hB.apply_endTime]
  show segment ℝ (γ (σ i)) (γ (σ (finRotate _ i))) = _
  rw [finRotate_succ_apply]

variable {h : ℝ} (hS : IsFineSample σ h) (hh : h ≤ δ / 8) (hMh : 2 * (M * h) < η)
include hS hh hMh

/-- Two edges with `i < j` that share no vertex are disjoint. -/
lemma disjoint_edge_of_lt {i j : Fin (n + 1)} (hij : i < j) (h1 : j ≠ i + 1) (h2 : i ≠ j + 1) :
    Disjoint ((inscribed γ hn σ).edge i) ((inscribed γ hn σ).edge j) := by
  rw [hB.edge_eq hn, hB.edge_eq hn]
  have hδ := hB.delta_pos
  have hsl := hS.sub_lt_one i j
  have hlt : σ i < σ j := hS.mono hij
  have ti := hS.lt_endTime i; have ti' := hS.endTime_le i
  have tj := hS.lt_endTime j; have tj' := hS.endTime_le j
  obtain ⟨-, hA⟩ := hS.endTime_le_of_lt hij
  obtain ⟨-, hC⟩ := hS.endTime_le_add_one_of_lt hij
  have hA := hA h1; have hC := hC h2
  by_cases hnear : σ j - σ i < δ / 4
  · obtain ⟨f, hf⟩ := hB.lt_of_window (σ i)
    have w : endTime σ j ≤ σ i + δ := by linarith
    exact disjoint_segment_of_lt f (hf _ _ le_rfl hlt (by linarith))
      (hf _ _ le_rfl (hlt.trans tj) w) (hf _ _ ti.le hA (by linarith))
      (hf _ _ ti.le (hA.trans tj) w)
  by_cases hfar : σ j - σ i ≤ 1 - δ / 4
  · exact disjoint_segment_of_far (hB.norm_sub_le ti.le ti') (hB.norm_sub_le tj.le tj')
      (hMh.trans_le (hB.far _ _ (not_lt.mp hnear) hfar))
  · -- edge `i`, one period on, follows edge `j` in a window from `σ j`
    obtain ⟨f, hf⟩ := hB.lt_of_window (σ j)
    have w : endTime σ i + 1 ≤ σ j + δ := by linarith
    rw [← hB.periodic (σ i), ← hB.periodic (endTime σ i)]
    refine Disjoint.symm (disjoint_segment_of_lt f (hf _ _ le_rfl (by linarith) (by linarith))
      (hf _ _ le_rfl (by linarith) w) (hf _ _ tj.le hC (by linarith))
      (hf _ _ tj.le (by linarith) w))

/-- **A fine inscribed polygon is simple.** -/
theorem isSimple_inscribed : (inscribed γ hn σ).IsSimple := by
  have hδ := hB.delta_pos
  refine Polygon.isSimple_of_linear _ ?_ ?_ ?_
  · -- distinct vertices
    have key : ∀ i j : Fin (n + 1), i < j → γ (σ i) ≠ γ (σ j) := fun i j hij => by
      have hsl := hS.sub_lt_one i j
      have hlt : σ i < σ j := hS.mono hij
      by_cases hnear : σ j - σ i < δ / 4
      · obtain ⟨f, hf⟩ := hB.lt_of_window (σ i)
        exact fun e => (hf _ _ le_rfl hlt (by linarith)).ne (congrArg f e)
      by_cases hfar : σ j - σ i ≤ 1 - δ / 4
      · intro e
        have := hB.far _ _ (not_lt.mp hnear) hfar
        rw [e, sub_self, norm_zero] at this
        exact absurd this (not_le.mpr hB.eta_pos)
      · obtain ⟨f, hf⟩ := hB.lt_of_window (σ j)
        rw [← hB.periodic (σ i)]
        exact fun e => (hf _ _ le_rfl (by linarith) (by linarith)).ne (congrArg f e).symm
    intro i j e
    rcases lt_trichotomy i j with hij | rfl | hij
    · exact absurd e (key i j hij)
    · rfl
    · exact absurd e.symm (key j i hij)
  · -- consecutive edges
    intro (i : Fin (n + 1))
    obtain ⟨f, hf⟩ := hB.lt_of_window (σ i)
    refine ⟨f, ?_, ?_⟩
    · show f (γ (σ i)) < f (γ (σ (finRotate _ i)))
      rw [finRotate_succ_apply, ← hB.apply_endTime]
      exact hf _ _ le_rfl (hS.lt_endTime i) (by linarith [hS.endTime_le i])
    · show f (γ (σ (finRotate _ i))) < f (γ (σ (finRotate _ (finRotate _ i))))
      rw [finRotate_succ_apply, finRotate_succ_apply, ← hB.apply_endTime, ← hB.apply_endTime]
      -- the end of edge `i + 1`, lifted past the end of edge `i`
      have e : endTime σ i = σ (i + 1) + (if i = Fin.last n then 1 else 0) := rfl
      have t1 := hS.lt_endTime (i + 1); have t2 := hS.endTime_le (i + 1)
      have ti := hS.lt_endTime i; have ti' := hS.endTime_le i
      split_ifs at e with hi
      · rw [← hB.periodic (endTime σ (i + 1))]
        exact hf _ _ ti.le (by linarith) (by linarith)
      · rw [add_zero] at e
        exact hf _ _ ti.le (by linarith) (by linarith)
  · intro i j hij h1 h2
    have h1' : j ≠ i + 1 := by rwa [← finRotate_succ_apply]
    have h2' : i ≠ j + 1 := by rwa [← finRotate_succ_apply]
    rcases lt_or_gt_of_ne hij with hlt | hlt
    · exact hB.disjoint_edge_of_lt hn hS hh hMh hlt h1' h2'
    · exact (hB.disjoint_edge_of_lt hn hS hh hMh hlt h2' h1').symm

end FineBounds

end QOU.MathlibExt.PL
