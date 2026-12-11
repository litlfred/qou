import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.BorPhiPiDivTwoBounds

/-!
# `BorromeanSharpBand`, step 10 of 26: `borPhi_le_global`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 borPhi_le_global
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ### Mean-value consequences -/

/-- Right of `π/2`, globally: `φ(u) ≤ φ(π/2) − (u − π/2)` for `π/2 ≤ u`, `u/2 + h ≤ π/2`. -/
theorem borPhi_le_global {h u : ℝ} (hh : 0 < h) (hu : π / 2 ≤ u) (h1 : u / 2 + h ≤ π / 2) :
    borPhi h u ≤ borPhi h (π / 2) - (u - π / 2) := by
  have hpi := Real.pi_pos
  rcases eq_or_lt_of_le hu with he | hlt
  · rw [← he]; simp
  obtain ⟨c, hc, hcd⟩ := exists_hasDerivAt_eq_slope (borPhi h)
    (fun x => -(1 / Real.sin x + Real.cos (x / 2 + h) / (Real.cos (x / 2) * Real.sin (x + h))))
    hlt
    (fun x hx => (hasDerivAt_borPhi (u := x) hh (by linarith [hx.1]) (by linarith [hx.2])).continuousAt.continuousWithinAt)
    (fun x hx => hasDerivAt_borPhi (u := x) hh (by linarith [hx.1]) (by linarith [hx.2]))
  have hge := neg_deriv_borPhi_ge (u := c) hh (by linarith [hc.1]) (by linarith [hc.2])
  have hcr : 0 ≤ Real.cos (c / 2 + h) / Real.cos (c / 2) := by
    apply div_nonneg
    · exact Real.cos_nonneg_of_mem_Icc ⟨by linarith [hc.1], by linarith [hc.2]⟩
    · exact (Real.cos_pos_of_mem_Ioo ⟨by linarith [hc.1], by linarith [hc.2]⟩).le
  have hd : 0 < u - π / 2 := by linarith
  have hslope : borPhi h u - borPhi h (π / 2) = -(1 / Real.sin c + Real.cos (c / 2 + h)
      / (Real.cos (c / 2) * Real.sin (c + h))) * (u - π / 2) := by
    rw [hcd, div_mul_cancel₀ _ hd.ne']
  nlinarith

end QOU.Knot.FigureEightVolume
