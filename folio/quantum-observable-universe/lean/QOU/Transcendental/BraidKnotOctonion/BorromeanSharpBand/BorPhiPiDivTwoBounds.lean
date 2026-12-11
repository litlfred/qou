import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.BorPhiPiDivTwo

/-!
# `BorromeanSharpBand`, step 9 of 26: `borPhi_pi_div_two_bounds`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 borPhi_pi_div_two_bounds
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

theorem borPhi_pi_div_two_bounds {h : ℝ} (hh : 0 < h) (hh1 : h ≤ 1) :
    0 ≤ borPhi h (π / 2) ∧ borPhi h (π / 2) ≤ 1 / Real.cos h - 1 := by
  have hpi := Real.pi_pos
  have hpi3 := Real.pi_gt_three
  have hc : 0 < Real.cos h := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  rw [borPhi_pi_div_two hc]
  constructor
  · have := Real.log_nonpos hc.le (Real.cos_le_one h); linarith
  · have := Real.one_sub_inv_le_log_of_pos hc
    rw [one_div]; linarith

end QOU.Knot.FigureEightVolume
