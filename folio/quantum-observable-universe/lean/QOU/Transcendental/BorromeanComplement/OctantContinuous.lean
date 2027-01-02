import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Analysis.Normed.Group.Continuity
import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.Analysis.Normed.Group.Real
import QOU.Core.BorromeanComplement.Octant

/-!
# The map from the cube to space with a point at infinity is continuous

`toSphere ε p` is the image of `p` in the octant with the signs `ε` (`IsOctant`), and the corner of the cube at infinity goes to the point at infinity.

Archimedean step: T3 `continuous_toSphere`
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

open Topology

/-- The points of the cube, as a space. -/
abbrev Cube := {p : Fin 3 → ℝ // InCube p}

/-- The radius of a level, as a number (`IsRadius`). -/
noncomputable def radius (t : ℝ) : ℝ := if t ≤ 1 then t / 2 else if t ≤ 2 then 2 / (7 - 3 * t) else 2 / (3 - t)

/-- The point of the octant with the signs `ε` that belongs to a point of the cube (`IsOctant`). -/
noncomputable def octant (ε : Fin 3 → Bool) (p : Fin 3 → ℝ) (i : Fin 3) : ℝ := sgn (ε i) * (radius (height p) / sides p * side p i)

/-- **The map from the cube to the 3-sphere**, space with a point at infinity. -/
noncomputable def toSphere (ε : Fin 3 → Bool) (p : Cube) : OnePoint (Fin 3 → ℝ) :=
  if height p.1 = 3 then OnePoint.infty else ((octant ε p.1 : Fin 3 → ℝ) : OnePoint (Fin 3 → ℝ))

/-- **The map to the sphere is continuous.** It sends the corner at infinity to the point at infinity, and every other point to its image in the octant. -/
theorem continuous_toSphere (ε : Fin 3 → Bool) : Continuous (toSphere ε) ∧
    ∀ p, height p.1 = 3 ∧ toSphere ε p = OnePoint.infty ∨ ∃ x : Fin 3 → ℝ, toSphere ε p = x ∧ IsOctant ε p.1 x := by
  have isR : ∀ {t : ℝ}, t < 3 → IsRadius t (radius t) := by
    intro t ht
    unfold radius IsRadius
    split_ifs with a b
    · exact .inl ⟨a, by ring⟩
    · exact .inr (.inl ⟨⟨(not_le.1 a).le, b⟩, mul_div_cancel₀ _ (by linarith)⟩)
    · exact .inr (.inr ⟨(not_le.1 b).le, mul_div_cancel₀ _ (by linarith)⟩)
  have r0 : radius 0 = 0 := by simp [radius]
  have rnn : ∀ {t : ℝ}, 0 ≤ t → t < 3 → 0 ≤ radius t := fun h h3 => by
    rcases h.eq_or_lt with rfl | h
    · exact r0.ge
    · exact ((isR h3).pos h h3.le).le
  have snn : ∀ {p : Fin 3 → ℝ}, InCube p → 0 ≤ sides p := fun h =>
    add_nonneg (add_nonneg (side_nonneg h 0) (side_nonneg h 1)) (side_nonneg h 2)
  have lt3 : ∀ {p : Fin 3 → ℝ}, InCube p → height p ≠ 3 → height p < 3 := fun h h3 => lt_of_le_of_ne (height_mem h).2 h3
  have hkr : ∀ {p : Fin 3 → ℝ}, InCube p → height p ≠ 3 → radius (height p) / sides p * sides p = radius (height p) := fun {p} h h3 => by
    by_cases h0 : height p = 0
    · rw [h0, r0, zero_div, zero_mul]
    · exact div_mul_cancel₀ _ (sides_pos h h0 h3).ne'
  have hkn : ∀ {p : Fin 3 → ℝ}, InCube p → height p ≠ 3 → 0 ≤ radius (height p) / sides p := fun h h3 =>
    div_nonneg (rnn (height_mem h).1 (lt3 h h3)) (snn h)
  -- the sum of the absolute values
  have habs : ∀ {p : Fin 3 → ℝ}, InCube p → height p ≠ 3 → |octant ε p 0| + |octant ε p 1| + |octant ε p 2| = radius (height p) :=
    fun {p} h h3 => by
      have e := abs_of_isOctant (ε := ε) h (hkn h h3) (x := octant ε p) fun _ => rfl
      rw [e, e, e, ← mul_add, ← mul_add, ← sides, hkr h h3]
  refine ⟨?_, fun p => (em (height p.1 = 3)).imp (fun h => ⟨h, if_pos h⟩) fun h =>
    ⟨octant ε p.1, if_neg h, _, _, hkn p.2 h, isR (lt3 p.2 h), hkr p.2 h, fun _ => rfl⟩⟩
  have hh : Continuous fun p : Cube => height p.1 := by
    have h : ∀ i, Continuous fun p : Cube => p.1 i := fun i => (continuous_apply i).comp continuous_subtype_val
    exact ((h 0).add (h 1)).add (h 2)
  have hside : ∀ i, Continuous fun p : Cube => side p.1 i := fun i => by
    have h : ∀ i, Continuous fun p : Cube => p.1 i := fun i => (continuous_apply i).comp continuous_subtype_val
    exact (h (i + 2)).mul (continuous_const.sub (h i))
  have hsides : Continuous fun p : Cube => sides p.1 := by unfold sides; exact ((hside 0).add (hside 1)).add (hside 2)
  -- the radius is continuous below the level `3`
  have hrad : ∀ t : ℝ, t < 3 → ContinuousAt radius t := by
    intro t ht
    have e : ∀ s : ℝ, radius s = min s 1 / 2 + (2 / (7 - 3 * max 1 (min s 2)) - 1 / 2) + (2 / (3 - max s 2) - 2) := by
      intro s
      unfold radius
      split_ifs with a b
      · rw [min_eq_left a, min_eq_left (by linarith), max_eq_left a, max_eq_right (by linarith)]; norm_num
      · rw [min_eq_right (by linarith), min_eq_left b, max_eq_right (by linarith), max_eq_right b]; norm_num
      · rw [min_eq_right (by linarith), min_eq_right (by linarith), max_eq_right (by norm_num), max_eq_left (by linarith)]
        norm_num
    rw [show (radius : ℝ → ℝ) = _ from funext e]
    have a : 7 - 3 * max 1 (min t 2) ≠ 0 := by
      have : max 1 (min t 2) ≤ 2 := max_le (by norm_num) (min_le_right _ _)
      intro h; linarith
    have b : 3 - max t 2 ≠ 0 := by
      have : max t 2 < 3 := max_lt ht (by norm_num)
      intro h; linarith
    fun_prop (disch := assumption)
  rw [continuous_iff_continuousAt]
  intro p
  by_cases h3 : height p.1 = 3
  · -- at infinity
    have e : toSphere ε p = OnePoint.infty := if_pos h3
    rw [ContinuousAt, e]
    refine OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun s hs => ?_
    obtain ⟨C, hC⟩ := (Metric.isBounded_iff_subset_closedBall 0).1 hs.2.isBounded
    have hC : ∀ x : Fin 3 → ℝ, x ∈ s → |x 0| + |x 1| + |x 2| ≤ 3 * C := fun x hx => by
      have h2 : ∀ i, |x i| ≤ C := fun i => by
        have h3 := (dist_le_pi_dist x 0 i).trans (Metric.mem_closedBall.1 (hC hx))
        rwa [Pi.zero_apply, Real.dist_eq, sub_zero] at h3
      linarith [h2 0, h2 1, h2 2]
    -- the radius is at least `3 C + 1` above the level `3 - 2 / M`
    let M : ℝ := max (3 * C + 1) 2
    have hM : 2 ≤ M := le_max_right _ _
    have hM0 : 0 < 2 / M := div_pos two_pos (by linarith)
    have hM1 : 2 / M ≤ 1 := (div_le_one (by linarith)).2 hM
    have hev : ∀ᶠ q in 𝓝 p, 3 - 2 / M < height q.1 := hh.continuousAt.eventually (lt_mem_nhds (show 3 - 2 / M < height p.1 by rw [h3]; linarith))
    refine hev.mono fun q hq => ?_
    by_cases q3 : height q.1 = 3
    · exact Or.inr (if_pos q3)
    · refine Or.inl ⟨octant ε q.1, fun hmem => ?_, (if_neg q3).symm⟩
      have h1 : IsRadius (3 - 2 / M) M := .inr (.inr ⟨by linarith, by rw [sub_sub_cancel, div_mul_cancel₀ _ (by linarith)]⟩)
      have h2 := h1.lt (isR (lt3 q.2 q3)) hq (height_mem q.2).2
      rw [← habs q.2 q3] at h2
      linarith [hC _ hmem, le_max_left (3 * C + 1) 2]
  · have h3' : height p.1 < 3 := lt_of_le_of_ne (height_mem p.2).2 h3
    have hev : ∀ᶠ q in 𝓝 p, height q.1 < 3 := hh.continuousAt.eventually (gt_mem_nhds h3')
    have e : (fun q : Cube => ((octant ε q.1 : Fin 3 → ℝ) : OnePoint (Fin 3 → ℝ))) =ᶠ[𝓝 p] toSphere ε :=
      hev.mono fun q hq => (if_neg hq.ne).symm
    refine ContinuousAt.congr (OnePoint.continuous_coe.continuousAt.comp ?_) e
    rw [continuousAt_pi]
    intro i
    by_cases h0 : height p.1 = 0
    · have hz : octant ε p.1 i = 0 := by
        rw [octant, side_eq_zero_of_height p.2 h0]; ring
      rw [ContinuousAt, hz]
      refine squeeze_zero_norm' (a := fun q : Cube => radius (height q.1)) (hev.mono fun q hq => ?_) ?_
      · rw [Real.norm_eq_abs]
        have a0 := abs_nonneg (octant ε q.1 0); have a1 := abs_nonneg (octant ε q.1 1)
        have a2 := abs_nonneg (octant ε q.1 2)
        refine le_of_le_of_eq ?_ (habs q.2 hq.ne)
        fin_cases i
        · show |octant ε q.1 0| ≤ _; linarith
        · show |octant ε q.1 1| ≤ _; linarith
        · show |octant ε q.1 2| ≤ _; linarith
      · have := (hrad _ h3').comp (f := fun q : Cube => height q.1) hh.continuousAt
        rw [ContinuousAt, Function.comp_apply, h0, r0] at this
        exact this
    · have hs := (sides_pos p.2 h0 h3).ne'
      exact continuousAt_const.mul ((((hrad _ h3').comp (f := fun q : Cube => height q.1) hh.continuousAt).div
        hsides.continuousAt hs).mul (hside i).continuousAt)

end QOU.Core.BorromeanComplement
