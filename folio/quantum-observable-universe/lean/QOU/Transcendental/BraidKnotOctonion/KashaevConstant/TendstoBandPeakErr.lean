import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoCosSaddleAngle

/-!
# `KashaevConstant`, step 12 of 37: `tendsto_bandPeakErr`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_bandPeakErr
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- `e_N → 0`. -/
theorem tendsto_bandPeakErr : Tendsto bandPeakErr atTop (𝓝 0) := by
  have hpi := Real.pi_pos
  have hk : Tendsto (fun N : ℕ => 1 / (144 * ((5 * N / 6 : ℕ) : ℝ) ^ 2)) atTop (𝓝 0) := by
    have h := ((tendsto_const_div_pow (1 : ℝ) 2 (by norm_num)).comp ((Nat.tendsto_div_const_atTop (n := 6) (by norm_num)).comp
          (tendsto_id.const_mul_atTop' (by norm_num : 0 < 5)))).const_mul (1 / 144)
    rw [mul_zero] at h
    exact h.congr fun N => by simp [Function.comp]; ring
  have hN1 := tendsto_const_div_atTop_nhds_zero_nat (1 : ℝ)
  have hN2 := (tendsto_const_div_pow (1 : ℝ) 2 (by norm_num))
  have hs := tendsto_sin_saddleAngle
  have hs2 : Tendsto (fun N : ℕ => 1 / (12 * Real.sin (saddleAngle N) ^ 2)) atTop
      (𝓝 (1 / (12 * (1 / 2) ^ 2))) :=
    (tendsto_const_nhds.div ((hs.pow 2).const_mul 12) (by norm_num))
  have hsum := ((hk.add (hN2.const_mul (7 / 12 * π ^ 2))).add
      ((hN2.const_mul (π ^ 2)).mul hs2)).const_mul 2
    |>.add ((hN1.const_mul (Real.sqrt 3 * π)).add (hN2.const_mul (4 * π ^ 2 / 3)))
  simp only [mul_zero, zero_mul, add_zero] at hsum
  refine hsum.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hNR : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  unfold bandPeakErr
  field_simp
  ring

end QOU.Knot.FigureEightVolume
