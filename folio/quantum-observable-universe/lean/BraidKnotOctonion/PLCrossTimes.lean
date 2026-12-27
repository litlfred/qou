/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Order.Interval.Set.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Logic.Basic

/-!
# Crossing times of finitely many lines (issue #8902, PL isotopy to Δ-moves, step 2a)

Step 2 of `docs/audits/2026-12-27-pl-isotopy-to-delta-plan.md`: the bend lines of the edge track
(a PL map of the plane, `IsPL.edgeTrack`) that are not vertical are graphs `s = m i * t + c i`.
Two of them meet at most once unless they are equal. Between consecutive meeting times their order
does not change, so the vertex list of the moving edge keeps its shape there.

## What is a THEOREM here

* `crossTimes` — the finite set of times at which two non-parallel lines meet;
* `lt_iff_of_avoid` — on an interval that contains no crossing time, `line i t < line j t` does not
  depend on `t`;
* `ne_of_avoid` — on such an interval, non-parallel lines never meet.

Over any ordered field; nothing archimedean is used.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {ι : Type*} [Fintype ι]

/-- The line `t ↦ m i * t + c i`. -/
def line (m c : ι → 𝕜) (i : ι) (t : 𝕜) : 𝕜 := m i * t + c i

/-- The meeting time of two non-parallel lines. -/
def crossTime (m c : ι → 𝕜) (i j : ι) : 𝕜 := (c j - c i) / (m i - m j)

/-- **The crossing times**: the times at which two non-parallel lines meet. A finite set. -/
def crossTimes (m c : ι → 𝕜) : Finset 𝕜 :=
  ((Finset.univ ×ˢ Finset.univ).filter fun p : ι × ι => m p.1 ≠ m p.2).image
    fun p => crossTime m c p.1 p.2

omit [IsStrictOrderedRing 𝕜] in
theorem crossTime_mem {m c : ι → 𝕜} {i j : ι} (h : m i ≠ m j) :
    crossTime m c i j ∈ crossTimes m c :=
  Finset.mem_image.2 ⟨(i, j), by simp [h], rfl⟩

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] [Fintype ι] in
/-- The difference of two non-parallel lines factors through their crossing time. -/
theorem line_sub_line {m c : ι → 𝕜} {i j : ι} (h : m i ≠ m j) (t : 𝕜) :
    line m c i t - line m c j t = (m i - m j) * (t - crossTime m c i j) := by
  have h' : m i - m j ≠ 0 := sub_ne_zero.2 h
  unfold line crossTime
  field_simp
  ring

/-- A time not in an interval that avoids it lies on one side of every point of the interval. -/
private theorem side {a b r t t' : 𝕜} (hr : r ∉ Ioo a b) (ht : t ∈ Ioo a b) (ht' : t' ∈ Ioo a b) :
    (0 < t - r ∧ 0 < t' - r) ∨ (t - r < 0 ∧ t' - r < 0) := by
  simp only [mem_Ioo, not_and_or, not_lt] at hr ht ht'
  rcases hr with hr | hr
  · left; constructor <;> linarith
  · right; constructor <;> linarith

private theorem neg_iff_of_same_side {d x y : 𝕜}
    (h : (0 < x ∧ 0 < y) ∨ (x < 0 ∧ y < 0)) : d * x < 0 ↔ d * y < 0 := by
  rcases h with ⟨hx, hy⟩ | ⟨hx, hy⟩
  · constructor <;> intro hd
    · have : d < 0 := by
        by_contra hc; push_neg at hc; nlinarith [mul_nonneg hc hx.le]
      exact mul_neg_of_neg_of_pos this hy
    · have : d < 0 := by
        by_contra hc; push_neg at hc; nlinarith [mul_nonneg hc hy.le]
      exact mul_neg_of_neg_of_pos this hx
  · constructor <;> intro hd
    · have : 0 < d := by
        by_contra hc; push_neg at hc; nlinarith [mul_nonneg_of_nonpos_of_nonpos hc hx.le]
      exact mul_neg_of_pos_of_neg this hy
    · have : 0 < d := by
        by_contra hc; push_neg at hc; nlinarith [mul_nonneg_of_nonpos_of_nonpos hc hy.le]
      exact mul_neg_of_pos_of_neg this hx

/-- **The order of the lines is constant between crossing times.** If the open interval
`(a, b)` contains no crossing time, then for `t, t'` in it,
`line i t < line j t ↔ line i t' < line j t'`. -/
theorem lt_iff_of_avoid {m c : ι → 𝕜} {a b : 𝕜} (hT : ∀ x ∈ crossTimes m c, x ∉ Ioo a b)
    (i j : ι) {t t' : 𝕜} (ht : t ∈ Ioo a b) (ht' : t' ∈ Ioo a b) :
    line m c i t < line m c j t ↔ line m c i t' < line m c j t' := by
  by_cases h : m i = m j
  · unfold line; rw [h]; constructor <;> intro <;> linarith
  · have e := line_sub_line (c := c) h t
    have e' := line_sub_line (c := c) h t'
    have hs := side (hT _ (crossTime_mem (c := c) h)) ht ht'
    rw [← sub_neg, e, ← sub_neg (a := line m c i t'), e']
    exact neg_iff_of_same_side hs

/-- **Non-parallel lines do not meet between crossing times.** -/
theorem ne_of_avoid {m c : ι → 𝕜} {a b : 𝕜} (hT : ∀ x ∈ crossTimes m c, x ∉ Ioo a b)
    {i j : ι} (h : m i ≠ m j) {t : 𝕜} (ht : t ∈ Ioo a b) : line m c i t ≠ line m c j t := by
  intro he
  have e := line_sub_line (c := c) h t
  rw [he, sub_self] at e
  have h' : m i - m j ≠ 0 := sub_ne_zero.2 h
  have : t - crossTime m c i j = 0 := by
    rcases mul_eq_zero.1 e.symm with h0 | h0
    · exact absurd h0 h'
    · exact h0
  exact hT _ (crossTime_mem (c := c) h) (sub_eq_zero.1 this ▸ ht)

end QOU.MathlibExt.PL
