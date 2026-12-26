import Mathlib.Analysis.Convex.Star
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.Homotopy.Equiv

/-!
# The complement of a bounded star-convex set

Let `A` be a subset of a real normed space, star-convex about `x ∈ A` and contained in the open ball
of radius `R` about `x`. The inclusion `E ∖ A → E ∖ {x}` is a homotopy equivalence
(`complEquiv`), with inverse the radial projection `y ↦ x + R (y - x)/‖y - x‖` onto the sphere of
radius `R`.

**Why.** The segment from `y ≠ x` to its projection stays on the ray from `x` through `y`, so it
avoids `x`. If `y ∉ A` it also avoids `A` (`segment_avoids`): beyond `R` nothing lies in `A`, and
inside the ball the segment moves outwards, so a point of it in `A` would put `y`, which lies between
that point and `x`, in `A` too.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StarConvexRadial

open Set

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The scaling factor at time `t` from `1` to `R / ‖y - x‖`. -/
def scale (R : ℝ) (x : E) (t : ℝ) (y : E) : ℝ := (1 - t) + t * (R / ‖y - x‖)

/-- The point at time `t` on the segment from `y` to its radial projection. -/
def ray (R : ℝ) (x : E) (t : ℝ) (y : E) : E := x + scale R x t y • (y - x)

theorem segment_avoids {A : Set E} {x : E} {R : ℝ} (hR : 0 < R) (hA : StarConvex ℝ x A)
    (hb : A ⊆ Metric.ball x R) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) {y : E} (hyx : y ≠ x)
    (h : y ∉ A ∨ t = 1) : ray R x t y ∉ A := by
  intro hr
  have hn : 0 < ‖y - x‖ := norm_pos_iff.2 (sub_ne_zero.2 hyx)
  have hs : 0 < scale R x t y := by
    have h1 : 0 < R / ‖y - x‖ := div_pos hR hn
    unfold scale
    rcases ht.2.lt_or_eq with h2 | h2
    · have := mul_nonneg ht.1 h1.le; linarith
    · rw [h2]; linarith
  have hlt : scale R x t y * ‖y - x‖ < R := by
    have := mem_ball_iff_norm.1 (hb hr)
    rwa [ray, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg hs.le] at this
  have hval : scale R x t y * ‖y - x‖ = (1 - t) * ‖y - x‖ + t * R := by
    unfold scale; field_simp
  rw [hval] at hlt
  rcases h with h | h
  · have hlt' : ‖y - x‖ < R := by
      by_contra hge
      have := mul_le_mul_of_nonneg_left (not_lt.1 hge) (sub_nonneg.2 ht.2)
      linarith
    have h1 : 1 ≤ scale R x t y := by
      have : 1 ≤ R / ‖y - x‖ := (one_le_div hn).2 hlt'.le
      have := mul_le_mul_of_nonneg_left this ht.1
      unfold scale; linarith
    refine h ?_
    have := hA.add_smul_sub_mem hr (inv_nonneg.2 hs.le) (inv_le_one_of_one_le₀ h1)
    rwa [ray, add_sub_cancel_left, smul_smul, inv_mul_cancel₀ hs.ne', one_smul,
      add_sub_cancel] at this
  · rw [h] at hlt; linarith

/-- **The complement of a bounded star-convex set.** If `A` is star-convex about `x ∈ A` and lies in
the open ball of radius `R > 0` about `x`, the inclusion `E ∖ A → E ∖ {x}` is a homotopy
equivalence. -/
def complEquiv {A : Set E} {x : E} {R : ℝ} (hR : 0 < R) (hA : StarConvex ℝ x A) (hx : x ∈ A)
    (hb : A ⊆ Metric.ball x R) : ContinuousMap.HomotopyEquiv (Aᶜ : Set E) ({x}ᶜ : Set E) := by
  have hne : ∀ y : (Aᶜ : Set E), (y : E) ≠ x := fun y h => y.2 (h ▸ hx)
  have hball : ({x} : Set E) ⊆ Metric.ball x R := singleton_subset_iff.2 (Metric.mem_ball_self hR)
  have hcont : ∀ {S : Set E}, (∀ y : S, (y : E) ≠ x) →
      Continuous fun p : ℝ × S => ray R x p.1 p.2 := fun {S} hS => by
    have hd : Continuous fun p : ℝ × S => ‖(p.2 : E) - x‖ := by fun_prop
    unfold ray scale
    refine continuous_const.add (Continuous.smul ((continuous_const.sub continuous_fst).add
      (continuous_fst.mul (continuous_const.div hd fun p => ?_))) (by fun_prop))
    exact (norm_pos_iff.2 (sub_ne_zero.2 (hS p.2))).ne'
  have ray0 : ∀ y : E, ray R x 0 y = y := fun y => by simp [ray, scale]
  refine
    { toFun := ⟨fun y => ⟨y, hne y⟩, by fun_prop⟩
      invFun := ⟨fun y => ⟨ray R x 1 y, segment_avoids hR hA hb ⟨zero_le_one, le_rfl⟩ y.2
        (Or.inr rfl)⟩, ((hcont fun y => y.2).comp (by fun_prop :
          Continuous fun y : ({x}ᶜ : Set E) => ((1 : ℝ), y))).subtype_mk _⟩
      left_inv := ⟨{
        toFun := fun p => ⟨ray R x (1 - p.1) p.2, segment_avoids hR hA hb
          ⟨sub_nonneg.2 p.1.2.2, sub_le_self _ p.1.2.1⟩ (hne p.2) (Or.inl p.2.2)⟩
        continuous_toFun := ((hcont hne).comp (by fun_prop :
          Continuous fun p : unitInterval × (Aᶜ : Set E) => (1 - (p.1 : ℝ), p.2))).subtype_mk _
        map_zero_left := fun y => Subtype.ext (by simp)
        map_one_left := fun y => Subtype.ext (by simp [ray0]) }⟩
      right_inv := ⟨{
        toFun := fun p => ⟨ray R x (1 - p.1) p.2, segment_avoids hR (starConvex_singleton x) hball
          ⟨sub_nonneg.2 p.1.2.2, sub_le_self _ p.1.2.1⟩ p.2.2 (Or.inl p.2.2)⟩
        continuous_toFun := ((hcont fun y => y.2).comp (by fun_prop :
          Continuous fun p : unitInterval × ({x}ᶜ : Set E) => (1 - (p.1 : ℝ), p.2))).subtype_mk _
        map_zero_left := fun y => Subtype.ext (by simp)
        map_one_left := fun y => Subtype.ext (by simp [ray0]) }⟩ }

end MathlibExt.StarConvexRadial

end
