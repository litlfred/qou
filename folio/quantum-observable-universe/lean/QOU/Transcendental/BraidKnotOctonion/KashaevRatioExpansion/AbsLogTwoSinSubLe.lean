import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion.AbsLogKashaevProdRatioTaylor
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion
import QOU.Transcendental.BraidKnotOctonion.KashaevPeakValue

/-!
# `KashaevRatioExpansion`, step 4 of 6: `abs_log_two_sin_sub_le`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_log_two_sin_sub_le
-/


namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky


/-! ## Absorbing the two non-Gaussian terms

`abs_log_kashaevProd_ratio_taylor` leaves two pieces that are not part of the
Gaussian: the variation of `log(2N sin θ)` and of `cot θ` across the window.
Both are `O(u/N)` and `O(u/N²)` respectively, so both vanish on `|u| ≲ √N` —
but they have to be bounded, not waved at, and the bound is a mean-value
estimate on each.

`K` bounds `|cot|` and `M` bounds `1/sin²`; they are not independent
(`cot² ≤ 1/sin²`, so `K ≤ √M` always works) but keeping them separate avoids
dragging a square root through the arithmetic for no gain. -/

/-- Mean value on `log(2 sin ·)`, whose derivative is `cot`. -/
theorem abs_log_two_sin_sub_le {a b K : ℝ}
    (hmem : ∀ x ∈ Set.uIcc a b, 0 < x ∧ x < π)
    (hK : ∀ x ∈ Set.uIcc a b, |Real.cos x / Real.sin x| ≤ K) :
    |Real.log (2 * Real.sin b) - Real.log (2 * Real.sin a)| ≤ K * |b - a| := by
  have hderiv : ∀ x ∈ Set.uIcc a b,
      HasDerivWithinAt (fun y => Real.log (2 * Real.sin y))
        (Real.cos x / Real.sin x) (Set.uIcc a b) x := by
    intro x hx
    exact (MathlibExt.hasDerivAt_log_two_sin
      (ne_of_gt (Real.sin_pos_of_pos_of_lt_pi (hmem x hx).1
        (hmem x hx).2))).hasDerivWithinAt
  have hbound : ∀ x ∈ Set.uIcc a b, ‖Real.cos x / Real.sin x‖ ≤ K := by
    intro x hx; rw [Real.norm_eq_abs]; exact hK x hx
  have h := (convex_uIcc a b).norm_image_sub_le_of_norm_hasDerivWithin_le
    hderiv hbound Set.left_mem_uIcc Set.right_mem_uIcc
  simpa [Real.norm_eq_abs] using h


end QOU.Knot.FigureEightVolume
