import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.HasDerivAtBorPhi

/-!
# `BorromeanSharpBand`, step 6 of 26: `neg_deriv_borPhi_ge`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 neg_deriv_borPhi_ge
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- `−φ′ ≥ 1 + cos(u/2+h)/cos(u/2)` when `u/2 + h ≤ π/2`. -/
theorem neg_deriv_borPhi_ge {h u : ℝ} (hh : 0 < h) (h0 : 0 < u) (h1 : u / 2 + h ≤ π / 2) :
    1 + Real.cos (u / 2 + h) / Real.cos (u / 2)
      ≤ 1 / Real.sin u + Real.cos (u / 2 + h) / (Real.cos (u / 2) * Real.sin (u + h)) := by
  have hpi := Real.pi_pos
  have hs : 0 < Real.sin u := Real.sin_pos_of_pos_of_lt_pi h0 (by linarith)
  have hs2 : 0 < Real.sin (u + h) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hc : 0 < Real.cos (u / 2) := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hch : 0 ≤ Real.cos (u / 2 + h) :=
    Real.cos_nonneg_of_mem_Icc ⟨by linarith, h1⟩
  have e1 : 1 ≤ 1 / Real.sin u := by
    rw [le_div_iff₀ hs]; linarith [Real.sin_le_one u]
  have e2 : Real.cos (u / 2 + h) / Real.cos (u / 2)
      ≤ Real.cos (u / 2 + h) / (Real.cos (u / 2) * Real.sin (u + h)) := by
    apply div_le_div_of_nonneg_left hch (by positivity)
    nlinarith [Real.sin_le_one (u + h)]
  linarith

end QOU.Knot.FigureEightVolume
