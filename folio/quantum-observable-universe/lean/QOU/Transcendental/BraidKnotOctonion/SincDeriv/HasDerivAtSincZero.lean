import QOU.Transcendental.BraidKnotOctonion.SincDeriv.HasDerivAtSinc
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Sinc
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# `SincDeriv`, step 3 of 4: `hasDerivAt_sinc_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.SincDeriv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_sinc_zero
-/


namespace QOU.Knot

open Real Filter Topology


/-- **`sinc` is differentiable at the removable point, with derivative `0`.**
    The slope is `(sin y − y)/y²`, which `Real.sin_bound` squeezes to `0`. -/
theorem hasDerivAt_sinc_zero : HasDerivAt Real.sinc 0 0 := by
  rw [hasDerivAt_iff_tendsto_slope]
  -- the comparison function |y|²·(5/96) + |y|/6 → 0
  have hg : Tendsto (fun y : ℝ => |y| ^ 2 * (5 / 96) + |y| / 6)
      (𝓝[≠] (0 : ℝ)) (𝓝 0) := by
    have hcont : Continuous fun y : ℝ => |y| ^ 2 * (5 / 96) + |y| / 6 := by
      fun_prop
    have := (hcont.tendsto 0).mono_left (nhdsWithin_le_nhds (s := {(0:ℝ)}ᶜ))
    simpa using this
  refine squeeze_zero_norm' ?_ hg
  filter_upwards [self_mem_nhdsWithin,
    mem_nhdsWithin_of_mem_nhds (Metric.closedBall_mem_nhds (0 : ℝ) one_pos)]
    with y hy0 hy1
  have hy : y ≠ 0 := hy0
  have hy1' : |y| ≤ 1 := by simpa [Real.closedBall_eq_Icc, abs_le] using hy1
  -- slope sinc 0 y = (sin y − y)/y²
  have hslope : slope Real.sinc 0 y = (Real.sin y - y) / y ^ 2 := by
    have h0 : Real.sinc 0 = 1 := Real.sinc_zero
    have hyv : Real.sinc y = Real.sin y / y := by simp [Real.sinc, hy]
    rw [slope_def_field, h0, hyv, sub_zero, div_sub_one hy, div_div, ← sq]
  rw [hslope, Real.norm_eq_abs, abs_div]
  -- |sin y − y| ≤ |y|⁴·(5/96) + |y|³/6
  have hb := Real.sin_bound hy1'
  have hnum : |Real.sin y - y| ≤ |y| ^ 4 * (5 / 96) + |y| ^ 3 / 6 := by
    have hsplit : Real.sin y - y
        = (Real.sin y - (y - y ^ 3 / 6)) + (-(y ^ 3) / 6) := by ring
    have habs3 : |(-(y ^ 3) / 6)| = |y| ^ 3 / 6 := by
      rw [abs_div, abs_neg, abs_pow]
      norm_num
    calc |Real.sin y - y|
        = |(Real.sin y - (y - y ^ 3 / 6)) + (-(y ^ 3) / 6)| := by rw [← hsplit]
      _ ≤ |Real.sin y - (y - y ^ 3 / 6)| + |(-(y ^ 3) / 6)| := abs_add_le _ _
      _ ≤ |y| ^ 4 * (5 / 96) + |y| ^ 3 / 6 := by
          have h54 : |y| ^ 5 ≤ |y| ^ 4 := pow_le_pow_of_le_one (abs_nonneg y) hy1' (by norm_num)
          rw [habs3]; linarith [hb, h54, pow_nonneg (abs_nonneg y) 4]
  have hy2 : |y ^ 2| = |y| ^ 2 := by rw [abs_pow]
  have hy2pos : (0:ℝ) < |y| ^ 2 := by positivity
  rw [hy2, div_le_iff₀ hy2pos]
  calc |Real.sin y - y| ≤ |y| ^ 4 * (5 / 96) + |y| ^ 3 / 6 := hnum
    _ = (|y| ^ 2 * (5 / 96) + |y| / 6) * |y| ^ 2 := by ring


end QOU.Knot
