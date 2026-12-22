/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Convex.Gauge
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

set_option autoImplicit false

/-!
# Pushing the centre of a convex body (issue #8902, stage 2, part 4)

The geometric tool for "a Δ-move is an ambient isotopy". Let `S` be a convex neighbourhood of
`0` in a real normed space, with gauge `g`, and let `w` be a vector with `g w < 1` (so `w` lies
in the interior of `S`). The **push**

    push S w x = x + max 0 (1 - g x) • w

moves `0` to `w`, is the identity where `g ≥ 1` (outside the interior of `S`), and on every
segment from `0` to a point `a` with `g a = 1` it is the affine map onto the segment from `w`
to `a`. It is a homeomorphism, and `s ↦ push S (s • w)`, `s ∈ [0, 1]`, is an isotopy from the
identity whose inverses are jointly continuous.

## What is a DEFINITION here

* `pushCoef S x = max 0 (1 - gauge S x)`, `push S w x = x + pushCoef S x • w`.
* `pullTime S w y` — the unique `t ∈ [0, 1]` with `t = pushCoef S (y - t • w)`; the inverse
  of the push is `y ↦ y - pullTime S w y • w`.

## What is a THEOREM here

* `pushHomeomorph` — the push is a homeomorphism when `gauge S w < 1`.
* `pullTime_dist_le` — the pull time is Lipschitz in `(w, y)` near any `w` with `gauge S w < 1`.
* `pushFamily`, `pushFamily_zero`, `continuous_pushFamily`, `continuous_pushFamily_symm` — the
  isotopy `s ↦ push S (s • v)`, `s ∈ [0, 1]`: it starts at the identity and it and its inverses
  are jointly continuous.
* `push_of_one_le_gauge`, `push_zero`, `push_smul_of_gauge_eq_one` — the push fixes the
  complement of the interior, sends `0` to `w`, and maps `[0, a]` onto `[w, a]` when `g a = 1`.

## What is NOT proved here

* Anything about links. Choosing `S` so that it meets a link only in the edge being moved is
  the next file.

Archimedean step: T3 `pushCoef_nonneg`. The remaining 22 statement(s) of this file are one per module in the `PLPush/` chain; import `QOU.Transcendental.BraidKnotOctonion.PLPush.PushSmulOfGaugeEqOne` for all of them.

-/

namespace QOU.MathlibExt.PL

open Set Metric

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {S : Set E}

/-- The push coefficient `max 0 (1 - gauge S x)`. -/
noncomputable def pushCoef (S : Set E) (x : E) : ℝ := max 0 (1 - gauge S x)

/-- **The push** of the centre of `S` towards `w`. -/
noncomputable def push (S : Set E) (w : E) (x : E) : E := x + pushCoef S x • w

lemma pushCoef_nonneg (x : E) : 0 ≤ pushCoef S x := le_max_left _ _

lemma pushCoef_le_one (x : E) : pushCoef S x ≤ 1 :=
  max_le zero_le_one (by linarith [gauge_nonneg (s := S) x])

section Body

variable (hc : Convex ℝ S) (h0 : S ∈ nhds (0 : E))
include hc h0

omit hc in
lemma exists_gauge_le_norm : ∃ C : ℝ, 0 ≤ C ∧ ∀ x, gauge S x ≤ C * ‖x‖ := by
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp h0
  refine ⟨1 / r, by positivity, fun x => ?_⟩
  have := gauge_mono (absorbent_nhds_zero (ball_mem_nhds (0 : E) hr)) hball x
  rw [gauge_ball hr.le] at this
  calc gauge S x ≤ ‖x‖ / r := this
    _ = 1 / r * ‖x‖ := by ring

lemma exists_root (y w : E) : ∃ t ∈ Icc (0 : ℝ) 1, t = pushCoef S (y - t • w) := by
  have hcont : ContinuousOn (fun t : ℝ => t - pushCoef S (y - t • w)) (Icc 0 1) := by
    obtain ⟨C, _, hC⟩ := exists_gauge_le_norm h0
    have : Continuous (pushCoef S) :=
      continuous_const.max (continuous_const.sub (continuous_gauge hc h0))
    exact (continuous_id.sub (this.comp (continuous_const.sub
      (continuous_id.smul continuous_const)))).continuousOn
  have h0' : (0 : ℝ) - pushCoef S (y - (0 : ℝ) • w) ≤ 0 := by
    linarith [pushCoef_nonneg (S := S) (y - (0 : ℝ) • w)]
  have h1' : 0 ≤ (1 : ℝ) - pushCoef S (y - (1 : ℝ) • w) := by
    linarith [pushCoef_le_one (S := S) (y - (1 : ℝ) • w)]
  obtain ⟨t, ht, hroot⟩ := intermediate_value_Icc zero_le_one hcont ⟨h0', h1'⟩
  exact ⟨t, ht, by linarith [hroot]⟩

end Body

/-- **The pull time**: the unique root in `[0, 1]` of `t = pushCoef S (y - t • w)` (when the
body is a convex neighbourhood of `0`; otherwise `0`). -/
noncomputable def pullTime (S : Set E) (w y : E) : ℝ := by
  classical
  exact if h : Convex ℝ S ∧ S ∈ nhds (0 : E) then Classical.choose (exists_root h.1 h.2 y w)
    else 0

section Body2

variable (hc : Convex ℝ S) (h0 : S ∈ nhds (0 : E))
include hc h0

lemma pullTime_spec (w y : E) :
    pullTime S w y ∈ Icc (0 : ℝ) 1 ∧ pullTime S w y = pushCoef S (y - pullTime S w y • w) := by
  have h : Convex ℝ S ∧ S ∈ nhds (0 : E) := ⟨hc, h0⟩
  simp only [pullTime, dif_pos h]
  exact Classical.choose_spec (exists_root h.1 h.2 y w)

end Body2


end QOU.MathlibExt.PL
