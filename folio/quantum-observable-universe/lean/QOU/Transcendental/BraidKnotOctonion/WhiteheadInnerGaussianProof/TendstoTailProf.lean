import QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof.TendstoPowMulExpNegHalf

/-!
# `WhiteheadInnerGaussianProof`, step 9 of 11: `tendsto_tailProf`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.WhiteheadInner

open Real QOU.Knot.FigureEightVolume

theorem tendsto_tailProf : Filter.Tendsto tailProf Filter.atTop (nhds 0) := by
  have h1 := (tendsto_pow_mul_exp_neg_half 1205).const_mul (2 * Real.exp 244)
  have h2 := (tendsto_pow_mul_exp_neg_half 5).const_mul 2
  have := h1.add h2
  simp only [mul_zero, add_zero] at this
  refine this.congr fun t => ?_
  unfold tailProf; ring

end QOU.Knot.WhiteheadInner
