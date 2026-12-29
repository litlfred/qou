import QOU.Transcendental.BraidKnotOctonion.WhiteheadMasterErrRate
import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay

/-!
# `WhiteheadMasterErrRate`, step 2 of 6: `hasDerivAt_clausenGap`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadMasterErrRate` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_clausenGap
-/


namespace QOU.Knot.WhiteheadInner

open Real QOU.Knot.FigureEightVolume


theorem hasDerivAt_clausenGap {θ : ℝ} (h0 : 0 < θ) (h2 : θ < 2 * π) :
    HasDerivAt clausenGap
      ((1 + Real.log π) - (Real.log θ + 1) + Real.log (2 * Real.sin (θ / 2))) θ := by
  have h1 : HasDerivAt (fun x : ℝ => x * (1 + Real.log π)) (1 + Real.log π) θ := by
    simpa using (hasDerivAt_id θ).mul_const (1 + Real.log π)
  have h3 : HasDerivAt (fun x : ℝ => x * Real.log x) (Real.log θ + 1) θ := by
    have := (hasDerivAt_id θ).mul (Real.hasDerivAt_log h0.ne')
    simp only [id, one_mul] at this
    convert this using 1
    all_goals first | (funext x; rfl) | field_simp
  have h4 := QOU.Knot.hasDerivAt_clausen h0 h2
  have := (h1.sub h3).sub h4
  unfold clausenGap
  convert this using 1; ring


end QOU.Knot.WhiteheadInner
