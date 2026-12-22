import QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof.DeltaLe

/-!
# `WhiteheadInnerGaussianProof`, step 8 of 11: `tendsto_pow_mul_exp_neg_half`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.WhiteheadInner

open Real QOU.Knot.FigureEightVolume

theorem tendsto_pow_mul_exp_neg_half (k : ℕ) :
    Filter.Tendsto (fun t : ℝ => t ^ k * Real.exp (-(t / 2))) Filter.atTop (nhds 0) := by
  have h := (Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero k).comp
    (Filter.tendsto_id.atTop_div_const (by norm_num : (0 : ℝ) < 2))
  have h2 := h.const_mul ((2 : ℝ) ^ k)
  rw [mul_zero] at h2
  refine h2.congr fun t => ?_
  simp only [Function.comp, id]
  rw [← mul_assoc, ← mul_pow]; congr 2; ring

end QOU.Knot.WhiteheadInner
