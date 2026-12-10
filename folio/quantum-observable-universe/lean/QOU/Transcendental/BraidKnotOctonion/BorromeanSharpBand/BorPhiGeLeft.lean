import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.BorPhiLeWindow

/-!
# `BorromeanSharpBand`, step 12 of 26: `borPhi_ge_left`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 borPhi_ge_left
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- Left of `π/2`: `φ(u) ≥ φ(π/2) + (2 − 3h)(π/2 − u)` for `0 < u ≤ π/2`. -/
theorem borPhi_ge_left {h u : ℝ} (hh : 0 < h) (hh1 : h ≤ 1) (h0 : 0 < u) (hu : u ≤ π / 2)
    (h1 : π / 4 + h ≤ π / 2) :
    borPhi h (π / 2) + (2 - 3 * h) * (π / 2 - u) ≤ borPhi h u := by
  have hpi := Real.pi_pos
  rcases eq_or_lt_of_le hu with he | hlt
  · rw [he]; simp
  obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope (borPhi h)
    (fun x => -(1 / Real.sin x + Real.cos (x / 2 + h) / (Real.cos (x / 2) * Real.sin (x + h))))
    hlt
    (fun x hx => (hasDerivAt_borPhi (u := x) hh (by linarith [hx.1]) (by linarith [hx.2])).continuousAt.continuousWithinAt)
    (fun x hx => hasDerivAt_borPhi (u := x) hh (by linarith [hx.1]) (by linarith [hx.2]))
  have hge := neg_deriv_borPhi_ge (u := c) hh (by linarith [hc.1]) (by linarith [hc.2])
  have hcr := cos_ratio_ge (u := c) hh hh1 (by linarith [hc.1]) (by linarith [hc.2])
  have hd : 0 < π / 2 - u := by linarith
  have hslope : borPhi h (π / 2) - borPhi h u = -(1 / Real.sin c + Real.cos (c / 2 + h)
      / (Real.cos (c / 2) * Real.sin (c + h))) * (π / 2 - u) := by
    rw [hcd, div_mul_cancel₀ _ hd.ne']
  nlinarith

end QOU.Knot.FigureEightVolume
