/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Convex.Segment
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.FieldSimp

/-!
# The image of a sub-segment that stays straight (issue #8902, step 3d)

Step 3d of `docs/audits/2026-12-27-pl-isotopy-to-delta-plan.md`. Step 3a gives, on a bend-free slice
segment `[s₁, s₂]` of an edge `[a, b]`, the formula
`g (lineMap a b s) = lineMap (g (lineMap a b s₁)) (g (lineMap a b s₂)) ((s - s₁) / (s₂ - s₁))`.
This file turns it into the **edge condition** that `PolygonalLink.imageStraight` asks for: `g` maps
the sub-segment `[lineMap a b s₁, lineMap a b s₂]` onto the segment between the images of its ends.

## What is a THEOREM here

* `lineMap_lineMap_rescale` — re-parametrising a line through two of its points;
* `segment_lineMap_eq_image` — the sub-segment is the image of `[s₁, s₂]` under `lineMap a b`;
* `image_segment_lineMap_of_straight` — the edge condition.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The image of `[s₁, s₂]` under `s ↦ lineMap p q ((s - s₁) / (s₂ - s₁))` is the segment `[p, q]`. -/
theorem image_Icc_lineMap_rescale (p q : F) {s₁ s₂ : ℝ} (h12 : s₁ < s₂) :
    (fun s => AffineMap.lineMap p q ((s - s₁) / (s₂ - s₁))) '' Icc s₁ s₂ = segment ℝ p q := by
  have hd : 0 < s₂ - s₁ := sub_pos.2 h12
  rw [segment_eq_image_lineMap]
  ext x
  constructor
  · rintro ⟨s, ⟨hs1, hs2⟩, rfl⟩
    exact ⟨(s - s₁) / (s₂ - s₁), ⟨div_nonneg (by linarith) hd.le,
      (div_le_one hd).2 (by linarith)⟩, rfl⟩
  · rintro ⟨r, ⟨hr0, hr1⟩, rfl⟩
    refine ⟨s₁ + r * (s₂ - s₁), ⟨by nlinarith, by nlinarith⟩, ?_⟩
    simp only
    congr 1
    field_simp
    ring

/-- Rescaling the parameter of a line through two of its points. -/
theorem lineMap_lineMap_rescale (a b : E) {s₁ s₂ : ℝ} (h12 : s₁ < s₂) (s : ℝ) :
    AffineMap.lineMap (AffineMap.lineMap a b s₁) (AffineMap.lineMap a b s₂)
      ((s - s₁) / (s₂ - s₁)) = AffineMap.lineMap a b s := by
  have hd : s₂ - s₁ ≠ 0 := sub_ne_zero.2 h12.ne'
  set r := (s - s₁) / (s₂ - s₁) with hr
  have hs : s = s₁ + r * (s₂ - s₁) := by rw [hr]; field_simp; ring
  rw [hs]
  simp only [AffineMap.lineMap_apply_module]
  module

/-- The sub-segment `[lineMap a b s₁, lineMap a b s₂]` is the image of `[s₁, s₂]`. -/
theorem segment_lineMap_eq_image (a b : E) {s₁ s₂ : ℝ} (h12 : s₁ < s₂) :
    segment ℝ (AffineMap.lineMap a b s₁) (AffineMap.lineMap a b s₂) =
      AffineMap.lineMap a b '' Icc s₁ s₂ := by
  rw [← image_Icc_lineMap_rescale _ _ h12]
  exact image_congr fun s _ => lineMap_lineMap_rescale a b h12 s

/-- **The edge condition.** If `g` is straight on the sub-segment `[s₁, s₂]` of `[a, b]` (the formula
of step 3a), it maps the sub-segment onto the segment between the images of its ends. -/
theorem image_segment_lineMap_of_straight (g : E → F) (a b : E) {s₁ s₂ : ℝ} (h12 : s₁ < s₂)
    (hg : ∀ s ∈ Icc s₁ s₂, g (AffineMap.lineMap a b s) =
      AffineMap.lineMap (g (AffineMap.lineMap a b s₁)) (g (AffineMap.lineMap a b s₂))
        ((s - s₁) / (s₂ - s₁))) :
    g '' segment ℝ (AffineMap.lineMap a b s₁) (AffineMap.lineMap a b s₂) =
      segment ℝ (g (AffineMap.lineMap a b s₁)) (g (AffineMap.lineMap a b s₂)) := by
  rw [segment_lineMap_eq_image a b h12, image_image, ← image_Icc_lineMap_rescale _ _ h12]
  exact image_congr hg

end QOU.MathlibExt.PL
