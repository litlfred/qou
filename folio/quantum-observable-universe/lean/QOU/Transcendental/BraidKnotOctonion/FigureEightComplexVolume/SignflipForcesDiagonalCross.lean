import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41ZeroOnDiagonal

/-!
# `FigureEightComplexVolume`, step 10 of 13: `signflip_forces_diagonal_cross`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume` so that each module
carries one archimedean statement (strangler lane, per-theorem audit). The overview is in the
root file, which holds the definitions. Names and namespaces are unchanged.
-/

namespace QOU.Knot.FigureEightComplexVolume

open QOU.Knot.FigureEightVolume
open scoped Real

/-- **The sign flip forces a diagonal crossing (T2 invariant).** If the CS part
    is positive at one substrate point and negative at another, then `u` lies in
    OPPOSITE regions relative to the diagonal `|Re u| = |Im u|`: `|Im u₁| < |Re u₁|`
    but `|Re u₂| < |Im u₂|`. So any `u(q₀)` realizing the measured flip
    `S(muon) > 0 > S(proton)` must cross that diagonal between the anchors. -/
theorem signflip_forces_diagonal_cross {u₁ u₂ : ℂ}
    (h₁ : 0 < (V₄₁ u₁).im) (h₂ : (V₄₁ u₂).im < 0) :
    u₁.im ^ 2 < u₁.re ^ 2 ∧ u₂.re ^ 2 < u₂.im ^ 2 :=
  ⟨(imV₄₁_pos_iff u₁).mp h₁, (imV₄₁_neg_iff u₂).mp h₂⟩

end QOU.Knot.FigureEightComplexVolume
