import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay.FunctionalLeTwoPiLogCentre

/-!
# `WhiteheadTailDecay`, step 14 of 17: `abs_sub_le_of_hasDerivAt`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadTailDecay.lean`.

Archimedean step: T3 abs_sub_le_of_hasDerivAt
-/

namespace QOU.Knot.WhiteheadInner
open Real QOU.Knot.FigureEightVolume

theorem abs_sub_le_of_hasDerivAt {f f' : ℝ → ℝ} {a b C : ℝ}
    (hd : ∀ x ∈ Set.uIcc a b, HasDerivAt f (f' x) x) (hb : ∀ x ∈ Set.uIcc a b, |f' x| ≤ C) :
    |f b - f a| ≤ C * |b - a| := by
  have h := Convex.norm_image_sub_le_of_norm_hasDerivWithin_le
    (fun x hx => (hd x hx).hasDerivWithinAt) (fun x hx => by rw [Real.norm_eq_abs]; exact hb x hx)
    (convex_uIcc a b) Set.left_mem_uIcc Set.right_mem_uIcc
  simpa [Real.norm_eq_abs] using h

end QOU.Knot.WhiteheadInner
