import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.BorromeanSlackNonneg

/-!
# `BorromeanVolume`, step 14 of 18: `tendsto_borromeanSlack`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 tendsto_borromeanSlack
-/

namespace QOU.Knot.FigureEightVolume
open Real

theorem tendsto_borromeanSlack :
    Filter.Tendsto borromeanSlack Filter.atTop (nhds 0) := by
  have hpi := Real.pi_pos
  -- clausen(2π − 2π/N) → clausen(2π) = 0
  have h0 := tendsto_const_div_atTop_nhds_zero_nat (2 * π)
  have hB : Filter.Tendsto (fun N : ℕ => 2 * π - 2 * π / N)
      Filter.atTop (nhds (2 * π)) := by
    have h1 := Filter.Tendsto.const_sub (2 * π) h0
    rwa [sub_zero] at h1
  have hcB := (continuous_clausen.tendsto (2 * π)).comp hB
  rw [clausen_two_pi] at hcB
  have hc1 : Filter.Tendsto (fun N : ℕ => |clausen (2 * π - 2 * (π / N))|)
      Filter.atTop (nhds 0) := by
    have := hcB.abs
    rw [abs_zero] at this
    refine this.congr fun N => ?_
    simp only [Function.comp_apply]
    ring_nf
  -- clausen(2π/N) → clausen 0 = 0
  have h0' := tendsto_const_div_atTop_nhds_zero_nat (2 * π)
  have hcA := (continuous_clausen.tendsto 0).comp h0'
  rw [clausen_zero] at hcA
  have hc2 : Filter.Tendsto (fun N : ℕ => |clausen (2 * (π / N))|)
      Filter.atTop (nhds 0) := by
    have := hcA.abs
    rw [abs_zero] at this
    refine this.congr fun N => ?_
    simp only [Function.comp_apply]
    ring_nf
  -- clausen(π − π/N) → clausen π = 0
  have h0'' := tendsto_const_div_atTop_nhds_zero_nat π
  have hP : Filter.Tendsto (fun N : ℕ => π - π / N)
      Filter.atTop (nhds π) := by
    have h1 := Filter.Tendsto.const_sub π h0''
    rwa [sub_zero] at h1
  have hcP := (continuous_clausen.tendsto π).comp hP
  rw [clausen_pi] at hcP
  have hc3 : Filter.Tendsto (fun N : ℕ => 4 * |clausen (π - π / N)|)
      Filter.atTop (nhds (4 * 0)) := by
    refine Filter.Tendsto.const_mul 4 ?_
    have := hcP.abs
    rw [abs_zero] at this
    exact this.congr fun N => rfl
  -- the cell term, squeezed by masterErr
  have hc4 : Filter.Tendsto
      (fun N : ℕ => 2 * ((π / N) * (|Real.log (2 * Real.sin (π / N))|
        + Real.log 2))) Filter.atTop (nhds (2 * 0)) := by
    refine Filter.Tendsto.const_mul 2 ?_
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
      tendsto_masterErr ?_ ?_
    · filter_upwards with N
      have h1 : (0:ℝ) ≤ π / N := by positivity
      have h2 : (0:ℝ) ≤ Real.log 2 := Real.log_nonneg (by norm_num)
      exact mul_nonneg h1 (add_nonneg (abs_nonneg _) h2)
    · filter_upwards with N
      unfold masterErr
      have h1 : (0:ℝ) ≤ π / N := by positivity
      have h2 : (0:ℝ) ≤ Real.log 2 := Real.log_nonneg (by norm_num)
      have h3 := abs_nonneg (Real.log (2 * Real.sin (π / N)))
      nlinarith [abs_nonneg (-clausen (2 * (π / N)) / 2),
        mul_nonneg h1 h3, mul_nonneg h1 (add_nonneg h3 h2)]
  have hsum := ((hc1.add hc2).add hc3).add hc4
  norm_num at hsum
  exact hsum

/-- **The Borromean per-link volume-conjecture carrier**, mirroring
    `VolumeConjecture41`: the single content field is the limit identity for
    the positive-sum carrier. Kept as a class for downstream API symmetry
    with the 4₁ instance; the instance below is a genuine sorry-free proof
    (brick B5), not a citation. -/
class VolumeConjectureBorromean : Prop where
  /-- `(2π/N)·log ⟨𝓑₃⟩_N → Vol(𝓑₃) = 8·Cl₂(π/2) = 8G` as `N → ∞`. -/
  limit_eq_vol :
    Filter.Tendsto
      (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N))
      Filter.atTop (nhds ClausenFunctionMathlibFiller.Vol_Borromean)
end QOU.Knot.FigureEightVolume
