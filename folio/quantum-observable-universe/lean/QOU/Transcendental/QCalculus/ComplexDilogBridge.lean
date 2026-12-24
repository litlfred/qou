import QOU.Transcendental.QCalculus.ComplexDilogBridge.TendstoOfRealNhdsNEHalf

/-
# Bridge: the complex dilogarithm agrees with QOU's real one

`QOU.MathlibExt.cLiTwo` is deliberately Mathlib-only so it stays upstreamable,
so it cannot mention `QPochhammer.LiTwo`. This file is the bridge, and it
is where the leverage is: QOU already carries ~20 sorry-free files of *real*
dilogarithm theory (`DilogReflection`, `DilogPartA*`, `DilogPartB*`), and a
single cast lemma makes all of it available to the complex side.

## Why this is the high-leverage brick

The remaining obstacle to the 5₂ saddle sum rule (bean `qou-0yqu`) is the
complex Euler reflection identity, needed at `y₁` with `|y₁| = 1.52 > 1`. The
standard route is analytic continuation from the real segment via the identity
theorem (`AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`), which needs
the identity to hold on a set with an accumulation point.

`cLiTwo_reflection_ofReal` supplies exactly that set — the real interval
`(0,1)` — by transporting the already-proved `LiTwo_reflection'`, and
`cLiTwo_reflection` runs the continuation:

    Li₂ z + Li₂ (1 − z) = π²/6 − log z · log (1 − z)   for z ∈ ball(½, ½)

sorry-free, on axioms `[propext, Classical.choice, Quot.sound]` only.

## What is NOT here

**The identity at the 5₂ saddle root `y₁`.** `ball(½,½)` sits inside the unit
disc, and `|y₁| = 1.52`; reaching it needs the *inversion* formula
`Li₂ z + Li₂ (1/z) = −π²/6 − ½ log(−z)²` on top of this. So this file does not
yet discharge `hrefl` in `FiveTwo.sum_reflection_of_branch`, and the
5₂ saddle sum rule (`qou-0yqu`) remains unproved.

`ball(½,½)` rather than the unit ball is forced, not a convenience: for `z` in
the unit ball `|1−z|` reaches 2, so `cLiTwo (1−z)` is outside the region where
the series converges, and `Complex.log`'s branch cut runs through it. The
analyticity hypotheses live in `QOU.MathlibExt.ComplexDilogarithm` (the
`…_ball_half` block).

Nothing is stubbed: no `sorry`, no axiom. Tracked in `qou-gkco`.

-- Ref: [leitner2026] beans qou-gkco, qou-ph1k

The earlier steps of this file are a chain of modules under `ComplexDilogBridge/`, one
archimedean step each (issue #12834).

Archimedean step: T3 cLiTwo_reflection
-/

namespace QOU.Archimedean
open _root_.DilogReflection

open Complex QOU.MathlibExt _root_.QPochhammer
open Filter Topology
/-- **The complex Euler reflection identity, on `ball(½, ½)`.**

    Li₂ z + Li₂ (1 − z) = π²/6 − log z · log (1 − z)

Proved by analytic continuation from the real segment `(0,1)`, where it is
`cLiTwo_reflection_ofReal` — itself a transport of the sorry-free real
`LiTwo_reflection'`. This discharges the continuation step recorded as the
remaining work in bean `qou-gkco`.

**Scope.** `|z| < 1` throughout the ball, so this does *not* by itself reach
the 5₂ saddle root `y₁` (`|y₁| = 1.52`); that still needs the inversion
formula. -/
theorem cLiTwo_reflection {z : ℂ} (hz : z ∈ Metric.ball (1 / 2 : ℂ) (1 / 2)) :
    cLiTwo z + cLiTwo (1 - z)
      = (Real.pi : ℂ) ^ 2 / 6 - Complex.log z * Complex.log (1 - z) := by
  set U : Set ℂ := Metric.ball (1 / 2 : ℂ) (1 / 2) with hUdef
  set f : ℂ → ℂ :=
    fun w => cLiTwo w + cLiTwo (1 - w) + Complex.log w * Complex.log (1 - w) with hfdef
  set g : ℂ → ℂ := fun _ => (Real.pi : ℂ) ^ 2 / 6 with hgdef
  have hf : AnalyticOnNhd ℂ f U :=
    (cLiTwo_analyticOnNhd_ball_half.add cLiTwo_one_sub_analyticOnNhd_ball_half).add
      log_mul_log_one_sub_analyticOnNhd_ball_half
  have hg : AnalyticOnNhd ℂ g U := fun _ _ => analyticAt_const
  have hc : (1 / 2 : ℂ) ∈ U := Metric.mem_ball_self (by norm_num)
  have hfreq : ∃ᶠ w in 𝓝[≠] (1 / 2 : ℂ), f w = g w := by
    refine tendsto_ofReal_nhdsNE_half.frequently (Filter.Eventually.frequently ?_)
    have hIoo : Set.Ioo (0 : ℝ) 1 ∈ 𝓝 (1 / 2 : ℝ) :=
      Ioo_mem_nhds (by norm_num) (by norm_num)
    filter_upwards [nhdsWithin_le_nhds hIoo] with x hx
    have hr := cLiTwo_reflection_ofReal hx.1 hx.2
    simp only [hfdef, hgdef]
    linear_combination hr
  have heq := hf.eqOn_of_preconnected_of_frequently_eq hg
    ((convex_ball (1 / 2 : ℂ) (1 / 2)).isPreconnected) hc hfreq hz
  simp only [hfdef, hgdef] at heq
  linear_combination heq

end QOU.Archimedean
