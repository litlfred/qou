import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.WhiteheadSlackNonneg
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.WhiteheadFunctionalQuarter

/-!
# `WhiteheadChainVolume`, step 3 of 6: `tendsto_whiteheadSlack`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_whiteheadSlack
-/


namespace QOU.Knot.FigureEightVolume

open Real


theorem tendsto_whiteheadSlack :
    Filter.Tendsto whiteheadSlack Filter.atTop (nhds 0) := by
  have hpi := Real.pi_pos
  have h2n : Filter.Tendsto (fun N : ℕ => 2 * N) Filter.atTop Filter.atTop :=
    Filter.tendsto_atTop_mono (fun N => by simp only [id_eq]; omega)
      Filter.tendsto_id
  -- the half-grid cell term, squeezed by masterErr ∘ (2·)
  have hcell : Filter.Tendsto
      (fun N : ℕ => 4 * ((π / (2 * N))
        * (|Real.log (2 * Real.sin (π / (2 * N)))| + Real.log 2)))
      Filter.atTop (nhds (4 * 0)) := by
    refine Filter.Tendsto.const_mul 4 ?_
    have hme2 := tendsto_masterErr.comp h2n
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
      hme2 ?_ ?_
    · filter_upwards with N
      have h1 : (0:ℝ) ≤ π / (2 * N) := by positivity
      have h2 : (0:ℝ) ≤ Real.log 2 := Real.log_nonneg (by norm_num)
      exact mul_nonneg h1 (add_nonneg (abs_nonneg _) h2)
    · filter_upwards with N
      simp only [Function.comp_apply]
      unfold masterErr
      have hcast : ((2 * N : ℕ) : ℝ) = 2 * (N : ℝ) := by push_cast; ring
      rw [hcast]
      have h1 : (0:ℝ) ≤ π / (2 * N) := by positivity
      have h2 : (0:ℝ) ≤ Real.log 2 := Real.log_nonneg (by norm_num)
      have h3 := abs_nonneg (Real.log (2 * Real.sin (π / (2 * (N:ℝ)))))
      nlinarith [abs_nonneg (-clausen (2 * (π / (2 * (N:ℝ)))) / 2),
        mul_nonneg h1 h3, mul_nonneg h1 (add_nonneg h3 h2)]
  -- the endpoint clausen term → |clausen π| = 0
  have h0 := tendsto_const_div_atTop_nhds_zero_nat π
  have hP : Filter.Tendsto (fun N : ℕ => π - π / N)
      Filter.atTop (nhds π) := by
    have h1 := Filter.Tendsto.const_sub π h0
    rwa [sub_zero] at h1
  have hcP := (continuous_clausen.tendsto π).comp hP
  rw [clausen_pi] at hcP
  have hend : Filter.Tendsto (fun N : ℕ => |clausen (π - π / N)|)
      Filter.atTop (nhds 0) := by
    have := hcP.abs
    rw [abs_zero] at this
    exact this.congr fun N => rfl
  have hsum := hcell.add hend
  norm_num at hsum
  exact hsum


end QOU.Knot.FigureEightVolume
