import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.BorPhiLeGlobal

/-!
# `BorromeanSharpBand`, step 11 of 26: `borPhi_le_window`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 borPhi_le_window
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- Right of `π/2`, in the window `u ≤ 2π/3`: `φ(u) ≤ φ(π/2) − (2 − 3h)(u − π/2)`. -/
theorem borPhi_le_window {h u : ℝ} (hh : 0 < h) (hh1 : h ≤ 1) (hu : π / 2 ≤ u)
    (hu2 : u ≤ 2 * π / 3) (h1 : u / 2 + h ≤ π / 2) :
    borPhi h u ≤ borPhi h (π / 2) - (2 - 3 * h) * (u - π / 2) := by
  have hpi := Real.pi_pos
  rcases eq_or_lt_of_le hu with he | hlt
  · rw [← he]; simp
  obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope (borPhi h)
    (fun x => -(1 / Real.sin x + Real.cos (x / 2 + h) / (Real.cos (x / 2) * Real.sin (x + h))))
    hlt
    (fun x hx => (hasDerivAt_borPhi (u := x) hh (by linarith [hx.1]) (by linarith [hx.2])).continuousAt.continuousWithinAt)
    (fun x hx => hasDerivAt_borPhi (u := x) hh (by linarith [hx.1]) (by linarith [hx.2]))
  have hge := neg_deriv_borPhi_ge (u := c) hh (by linarith [hc.1]) (by linarith [hc.2])
  have hcr := cos_ratio_ge (u := c) hh hh1 (by linarith [hc.1]) (by linarith [hc.2])
  have hd : 0 < u - π / 2 := by linarith
  have hslope : borPhi h u - borPhi h (π / 2) = -(1 / Real.sin c + Real.cos (c / 2 + h)
      / (Real.cos (c / 2) * Real.sin (c + h))) * (u - π / 2) := by
    rw [hcd, div_mul_cancel₀ _ hd.ne']
  nlinarith

end QOU.Knot.FigureEightVolume
