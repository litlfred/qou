import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart

/-!
# `LogSineSmoothPart`, step 2 of 10: `hasDerivAt_phi`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_phi
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- `φ` has the expected derivative on `(0, π)`. -/
theorem hasDerivAt_phi {x : ℝ} (h0 : 0 < x) (hπ : x < π) :
    HasDerivAt phi
      ((2 * Real.cos x) / (2 * Real.sin x) - x⁻¹) x := by
  have hs : 0 < Real.sin x := Real.sin_pos_of_pos_of_lt_pi h0 hπ
  have h2s : (2 : ℝ) * Real.sin x ≠ 0 := by positivity
  have hd1 : HasDerivAt (fun t : ℝ => 2 * Real.sin t) (2 * Real.cos x) x := by
    simpa using (Real.hasDerivAt_sin x).const_mul (2 : ℝ)
  have hlog2 : HasDerivAt Real.log x⁻¹ x := Real.hasDerivAt_log h0.ne'
  exact (hd1.log h2s).sub hlog2

end QOU.Knot.FigureEightVolume
