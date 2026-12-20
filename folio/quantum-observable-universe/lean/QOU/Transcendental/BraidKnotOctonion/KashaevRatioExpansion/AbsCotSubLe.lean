import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion.AbsLogTwoSinSubLe
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion
import QOU.Transcendental.BraidKnotOctonion.KashaevPeakValue

/-!
# `KashaevRatioExpansion`, step 5 of 6: `abs_cot_sub_le`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_cot_sub_le
-/


namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky


/-- Mean value on `cot`, whose derivative is `−1/sin²`. -/
theorem abs_cot_sub_le {a b M : ℝ}
    (hmem : ∀ x ∈ Set.uIcc a b, 0 < x ∧ x < π)
    (hM : ∀ x ∈ Set.uIcc a b, 1 / Real.sin x ^ 2 ≤ M) :
    |Real.cos b / Real.sin b - Real.cos a / Real.sin a| ≤ M * |b - a| := by
  have hderiv : ∀ x ∈ Set.uIcc a b,
      HasDerivWithinAt (fun y => Real.cos y / Real.sin y)
        (-(1 / Real.sin x ^ 2)) (Set.uIcc a b) x := by
    intro x hx
    exact (MathlibExt.hasDerivAt_cos_div_sin
      (ne_of_gt (Real.sin_pos_of_pos_of_lt_pi (hmem x hx).1
        (hmem x hx).2))).hasDerivWithinAt
  have hbound : ∀ x ∈ Set.uIcc a b, ‖-(1 / Real.sin x ^ 2)‖ ≤ M := by
    intro x hx
    have hs : 0 < Real.sin x :=
      Real.sin_pos_of_pos_of_lt_pi (hmem x hx).1 (hmem x hx).2
    have hpos : (0 : ℝ) < 1 / Real.sin x ^ 2 := by positivity
    rw [Real.norm_eq_abs, abs_neg, abs_of_pos hpos]
    exact hM x hx
  have h := (convex_uIcc a b).norm_image_sub_le_of_norm_hasDerivWithin_le
    hderiv hbound Set.left_mem_uIcc Set.right_mem_uIcc
  simpa [Real.norm_eq_abs] using h


end QOU.Knot.FigureEightVolume
