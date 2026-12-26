/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CurveAnalyticity.MultiAnalyticIntegral

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `MultiAnalytic.tsum`

Functions that are continuous and analytic along every analytic curve.

Archimedean step: T3 `MultiAnalytic.tsum`
-/

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] {E' : Type*} [NormedAddCommGroup E'] [NormedSpace ℂ E'] [CompleteSpace E] [CompleteSpace E']

variable {f g : E → ℂ} {x : E}

/-- locally uniformly convergent series -/
theorem MultiAnalytic.tsum {F : ℕ → E → ℂ} {b : ℕ → ℝ} (h : ∀ᶠ y in 𝓝 x, ∀ n, CurveAnalytic (F n) y)
    (hb : ∀ᶠ y in 𝓝 x, ∀ n, ‖F n y‖ ≤ b n) (hs : Summable b) : MultiAnalytic (fun y => ∑' n, F n y) x := by
  filter_upwards [(h.and hb).eventually_nhds] with y hy
  constructor
  · obtain ⟨StateParam, hV1, hV2, hV3⟩ := _root_.eventually_nhds_iff.1 hy
    exact (continuousOn_tsum (s := StateParam) (fun n z hz => ((hV1 z hz).1 n).1.continuousWithinAt) hs fun n z hz => (hV1 z hz).2 n).continuousAt
      (hV2.mem_nhds hV3)
  · intro u s hu hs'
    obtain ⟨r, hr, hU⟩ := eventually_nhds_iff_ball.1 (((show Tendsto u (𝓝 s) (𝓝 y) from hs' ▸ hu.continuousAt).eventually hy).and
      hu.eventually_analyticAt)
    exact (differentiableOn_tsum_of_summable_norm (F := fun n s => F n (u s)) hs (fun n z hz =>
      (((hU z hz).1.1 n).2 u z (hU z hz).2 rfl).differentiableWithinAt) isOpen_ball fun n z hz => (hU z hz).1.2 n).differentiableAt
        (ball_mem_nhds _ hr)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
