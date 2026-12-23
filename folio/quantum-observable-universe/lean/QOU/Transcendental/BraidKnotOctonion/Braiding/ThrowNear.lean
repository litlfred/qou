/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.ThrowAlgebra
import Mathlib.Order.Filter.AtTopBot.Basic

set_option autoImplicit false

/-!
# A high throw triangle meets an adjacent edge only in the shared vertex

Let `[a, b]` be a segment, `c₀` a point whose image in the plane is off the line of `a b`, and
`c t` the point over `c₀` at height `c₀₂ + σ t` (`σ = ±1`). Let `[a, q]` be a segment that meets
`[a, b]` only in `a` and passes strictly on the side `-σ` of `[a, b]` wherever the two lie over
the same point of the plane. Then for all large `t` the triangle `conv {a, b, c t}` meets `[a, q]`
only in `a`.

## Why

The coordinates `thrS, thrU, thrW` of `BraidKnotOctonion.Topology.PL.Braiding.ThrowAlgebra`
vanish at `a` and are linear along `[a, q]`: at `a + s (q - a)` they are `s` times their values
at `q`. A point of the triangle with `s > 0` therefore has `thrW q = thrU q · t` and
`thrU q ≥ 0`. If `thrU q > 0` this fails once `t > thrW q / thrU q`. If `thrU q = 0` the point
lies over a point `r` of `[a, b]` with `thrW = 0`, while it is strictly on the side `-σ` of `r`,
which makes `thrW < 0` (`thr_clear`).

## What is a THEOREM here

* `throw_near_eventually` — **for all large `t`, the triangle meets the adjacent segment only in
  the shared vertex.**

Archimedean step: T3 throw_near_eventually

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Filter

/-- **A high throw triangle meets an adjacent edge only in the shared vertex.** -/
theorem throw_near_eventually {σ : ℝ} (hσ : σ * σ = 1) {a b c₀ q : Fin 3 → ℝ}
    (c : ℝ → Fin 3 → ℝ) (hc0 : ∀ t, c t 0 = c₀ 0) (hc1 : ∀ t, c t 1 = c₀ 1)
    (hc2 : ∀ t, c t 2 = c₀ 2 + σ * t) (hD : thrD a b c₀ ≠ 0)
    (hmeet : segment ℝ a q ∩ segment ℝ a b ⊆ {a})
    (hclear : ∀ z ∈ segment ℝ a q, ∀ r ∈ segment ℝ a b, pr z = pr r → z ≠ r →
      σ * (z 2 - r 2) < 0) :
    ∀ᶠ t in atTop, segment ℝ a q ∩ convexHull ℝ {a, b, c t} ⊆ {a} := by
  set uq := thrU a b c₀ q
  set wq := thrW σ a b c₀ q
  have hbig : ∀ᶠ t in atTop, 0 < uq → wq < uq * t := by
    by_cases hu : 0 < uq
    · filter_upwards [eventually_gt_atTop (wq / uq)] with t ht _
      rw [div_lt_iff₀ hu] at ht
      linarith
    · exact Eventually.of_forall fun _ h => absurd h hu
  filter_upwards [hbig] with t ht
  rintro z ⟨hzf, hzT⟩
  by_cases hza : z = a
  · exact hza
  exfalso
  obtain ⟨hs0, hu0, hsu, hW⟩ := thr_coords hσ (hc0 t) (hc1 t) (hc2 t) hzT
  have hzf' := hzf
  rw [segment_eq_image'] at hzf'
  obtain ⟨s, ⟨hs₀, -⟩, hzs⟩ := hzf'
  simp only at hzs
  subst hzs
  have hs : 0 < s := by
    rcases hs₀.lt_or_eq with h | h
    · exact h
    · exact absurd (by rw [← h, zero_smul, add_zero]) hza
  rw [thrU_ray] at hu0 hW
  rw [thrW_ray] at hW
  have hW' : wq = uq * t := by
    have : s * (wq - uq * t) = 0 := by linear_combination hW
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h hs.ne'
    · linarith
  have huq : 0 ≤ uq := nonneg_of_mul_nonneg_right hu0 hs
  rcases huq.lt_or_eq with hpos | hzero
  · exact lt_irrefl _ (hW' ▸ ht hpos)
  -- the point lies over the base side of the triangle
  have hu : thrU a b c₀ (a + s • (q - a)) = 0 := by
    rw [thrU_ray]
    change s * uq = 0
    rw [← hzero, mul_zero]
  have hs1 : thrS a b c₀ (a + s • (q - a)) ≤ thrD a b c₀ ^ 2 := by
    rw [hu] at hsu; linarith
  obtain ⟨r, hr, hpr, hWr⟩ := thr_clear σ hD hu hs0 hs1
  have hzr : a + s • (q - a) ≠ r := fun e => hza (hmeet ⟨hzf, e ▸ hr⟩)
  have hlt := hclear _ hzf r hr hpr.symm hzr
  have hD2 : 0 < thrD a b c₀ ^ 2 := by positivity
  have h0 : thrW σ a b c₀ (a + s • (q - a)) = 0 := by
    rw [thrW_ray]
    change s * wq = 0
    rw [hW', ← hzero, zero_mul, mul_zero]
  rw [hWr] at h0
  exact absurd h0 (mul_neg_of_pos_of_neg hD2 hlt).ne

end QOU.MathlibExt.PL
