import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.NzPoly41NoU3

/-!
# `FigureEightComplexVolume`, step 7 of 13: `imV₄₁_pos_iff`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume` so that each module
carries one archimedean statement (strangler lane, per-theorem audit). The overview is in the
root file, which holds the definitions. Names and namespaces are unchanged.
-/

namespace QOU.Knot.FigureEightComplexVolume

open QOU.Knot.FigureEightVolume
open scoped Real

/-! ## T2 sign-flip invariant — the concrete `V₄₁` sharpens the open `u(q₀)`

The measured bar-odd leak flips sign, `S(muon) ≈ +0.00968 > 0 > S(proton) ≈
−0.03946`. Under the channel identity `S(q₀) = Im 𝔙₄₁(u(q₀))` and the concrete
`Im 𝔙₄₁ = κ(Re²u − Im²u)` (κ > 0), the two anchor signs force `Re²u − Im²u` to
change sign between the anchors — i.e. `u(q₀)` must CROSS the diagonal
`|Re u| = |Im u|`. The #3773-surviving family F3 (one component linear-through-
zero at q*, the other anchor-constant) keeps both anchors on the SAME side of
the diagonal near q*, so it cannot produce the flip. -/

/-- `Im 𝔙₄₁(u) > 0 ↔ |Im u| < |Re u|` (strictly, `u.im² < u.re²`). Sign of the CS
    part = sign of `Re²u − Im²u`, since `κ > 0`. -/
theorem imV₄₁_pos_iff (u : ℂ) : 0 < (V₄₁ u).im ↔ u.im ^ 2 < u.re ^ 2 := by
  rw [imV₄₁]
  constructor
  · intro h
    have := (mul_pos_iff_of_pos_left cuspModulus_pos).mp h
    linarith
  · intro h
    have : 0 < u.re ^ 2 - u.im ^ 2 := by linarith
    exact mul_pos cuspModulus_pos this

end QOU.Knot.FigureEightComplexVolume
