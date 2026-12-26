/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.ThrowAlgebra
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Order.Compact
import Mathlib.Order.Filter.AtTopBot.Basic

set_option autoImplicit false

/-!
# A high throw triangle misses a segment that stays below its base

Let `[a, b]` be a segment, `c₀` a point whose image in the plane is off the line of `a b`, and
`c t` the point over `c₀` at height `c₀₂ + σ t` (`σ = ±1`). Let `[p, q]` be a segment disjoint from
`[a, b]` that passes strictly on the side `-σ` of `[a, b]` wherever the two lie over the same
point of the plane. Then for all large `t` the triangle `conv {a, b, c t}` misses `[p, q]`.

## Why

In the coordinates `thrS, thrU, thrW` of `BraidKnotOctonion.Topology.PL.Braiding.ThrowAlgebra`, a
point `z` of the triangle has `thrW z = thrU z · t` and `thrU z ≥ 0`. On the compact set `K` of
points of `[p, q]` that satisfy the triangle inequalities and `thrW ≥ 0`, `thrU` is positive: a
point with `thrU = 0` lies over a point `r` of `[a, b]`, below it in the direction `σ`, so
`thrW < 0` (`thr_clear`). So `thrU ≥ u₀ > 0` and `thrW ≤ W₀` on `K`, and no point of `K` is in
the triangle once `u₀ t > W₀`.

## What is a THEOREM here

* `throw_far_eventually` — **for all large `t`, the triangle misses the segment.**

Archimedean step: T3 throw_far_eventually

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Filter

/-- **A high throw triangle misses a segment that stays below its base.** -/
theorem throw_far_eventually {σ : ℝ} (hσ : σ * σ = 1) {a b c₀ p q : Fin 3 → ℝ}
    (c : ℝ → Fin 3 → ℝ) (hc0 : ∀ t, c t 0 = c₀ 0) (hc1 : ∀ t, c t 1 = c₀ 1)
    (hc2 : ∀ t, c t 2 = c₀ 2 + σ * t) (hD : thrD a b c₀ ≠ 0)
    (hdisj : Disjoint (segment ℝ p q) (segment ℝ a b))
    (hclear : ∀ z ∈ segment ℝ p q, ∀ r ∈ segment ℝ a b, pr z = pr r → z ≠ r →
      σ * (z 2 - r 2) < 0) :
    ∀ᶠ t in atTop, segment ℝ p q ∩ convexHull ℝ {a, b, c t} = ∅ := by
  have hcS : Continuous fun z : Fin 3 → ℝ => thrS a b c₀ z := by
    simp only [thrS, det2, pr_apply, Prod.fst_sub, Prod.snd_sub]; fun_prop
  have hcU : Continuous fun z : Fin 3 → ℝ => thrU a b c₀ z := by
    simp only [thrU, det2, pr_apply, Prod.fst_sub, Prod.snd_sub]; fun_prop
  have hcW : Continuous fun z : Fin 3 → ℝ => thrW σ a b c₀ z := by
    simp only [thrW, det2, pr_apply, Prod.fst_sub, Prod.snd_sub]; fun_prop
  have hf : IsCompact (segment ℝ p q) := by
    rw [segment_eq_image]
    exact isCompact_Icc.image (((continuous_const.sub continuous_id).smul continuous_const).add
      (continuous_id.smul continuous_const))
  -- the part of `[p, q]` that could meet a triangle
  set K : Set (Fin 3 → ℝ) := segment ℝ p q ∩ {z | 0 ≤ thrS a b c₀ z} ∩ {z | 0 ≤ thrU a b c₀ z} ∩
    {z | thrS a b c₀ z + thrU a b c₀ z ≤ thrD a b c₀ ^ 2} ∩ {z | 0 ≤ thrW σ a b c₀ z} with hK
  have hKc : IsCompact K :=
    ((((hf.inter_right (isClosed_le continuous_const hcS)).inter_right
      (isClosed_le continuous_const hcU)).inter_right
      (isClosed_le (hcS.add hcU) continuous_const)).inter_right
      (isClosed_le continuous_const hcW))
  -- on `K`, `thrU` is positive
  have hpos : ∀ z ∈ K, 0 < thrU a b c₀ z := by
    rintro z ⟨⟨⟨⟨hzf, hs0⟩, hu0⟩, hsu⟩, hw0⟩
    rcases (show (0 : ℝ) ≤ thrU a b c₀ z from hu0).lt_or_eq with h | h
    · exact h
    exfalso
    have hs1 : thrS a b c₀ z ≤ thrD a b c₀ ^ 2 := by
      have := (show thrS a b c₀ z + thrU a b c₀ z ≤ thrD a b c₀ ^ 2 from hsu)
      linarith
    obtain ⟨r, hr, hpr, hW⟩ := thr_clear σ hD h.symm hs0 hs1
    have hzr : z ≠ r := fun e => Set.disjoint_left.mp hdisj hzf (e ▸ hr)
    have hlt := hclear z hzf r hr hpr.symm hzr
    have hD2 : 0 < thrD a b c₀ ^ 2 := by positivity
    have : thrW σ a b c₀ z < 0 := by rw [hW]; exact mul_neg_of_pos_of_neg hD2 hlt
    exact absurd (show (0 : ℝ) ≤ thrW σ a b c₀ z from hw0) (not_le.mpr this)
  -- a height beyond which no point of `K` is in the triangle
  have hbig : ∀ᶠ t in atTop, ∀ z ∈ K, thrW σ a b c₀ z < thrU a b c₀ z * t := by
    rcases K.eq_empty_or_nonempty with hKe | hKne
    · exact Eventually.of_forall fun t z hz => absurd hz (by rw [hKe]; exact Set.notMem_empty z)
    obtain ⟨z₀, hz₀, hmin⟩ := hKc.exists_isMinOn hKne hcU.continuousOn
    obtain ⟨z₁, hz₁, hmax⟩ := hKc.exists_isMaxOn hKne hcW.continuousOn
    have hu₀ := hpos z₀ hz₀
    filter_upwards [eventually_gt_atTop (max 0 (thrW σ a b c₀ z₁ / thrU a b c₀ z₀))] with t ht z hz
    have ht0 : 0 < t := lt_of_le_of_lt (le_max_left _ _) ht
    have ht1 : thrW σ a b c₀ z₁ < thrU a b c₀ z₀ * t := by
      have := lt_of_le_of_lt (le_max_right _ _) ht
      rw [div_lt_iff₀ hu₀] at this
      linarith
    have h1 : thrW σ a b c₀ z ≤ thrW σ a b c₀ z₁ := hmax hz
    have h2 : thrU a b c₀ z₀ * t ≤ thrU a b c₀ z * t :=
      mul_le_mul_of_nonneg_right (hmin hz) ht0.le
    linarith
  filter_upwards [hbig, eventually_ge_atTop 0] with t ht ht0
  refine Set.eq_empty_iff_forall_notMem.mpr fun z ⟨hzf, hzT⟩ => ?_
  obtain ⟨hs0, hu0, hsu, hW⟩ := thr_coords hσ (hc0 t) (hc1 t) (hc2 t) hzT
  have hzK : z ∈ K := ⟨⟨⟨⟨hzf, hs0⟩, hu0⟩, hsu⟩, by
    show 0 ≤ thrW σ a b c₀ z
    rw [hW]; exact mul_nonneg hu0 ht0⟩
  have := ht z hzK
  rw [hW] at this
  exact lt_irrefl _ this

end QOU.MathlibExt.PL
