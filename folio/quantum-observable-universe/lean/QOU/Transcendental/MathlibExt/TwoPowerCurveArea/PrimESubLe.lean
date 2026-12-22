import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.HasDerivAtPrimE

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `primE_sub_le`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem primE_sub_le {c a : ℝ} (hc : 0 < c) (ha : 0 < a) : |primE (a + c) - primE c| ≤ a := by
  have := (convex_Ioi (0 : ℝ)).norm_image_sub_le_of_norm_hasDerivWithin_le (f := primE) (C := 1)
    (fun x hx => (hasDerivAt_primE hx).hasDerivWithinAt) (fun x hx => ?_)
    (show c ∈ Ioi (0 : ℝ) from hc) (show a + c ∈ Ioi (0 : ℝ) from add_pos ha hc)
  · simpa [abs_of_pos ha] using this
  · have hx0 : 0 < x := hx
    have p := exp_pos (-x)
    rw [Real.norm_eq_abs, abs_of_nonneg (by positivity), div_le_one (by positivity)]
    have h1 := Real.add_one_le_exp x
    have : exp x * exp (-x) = 1 := by rw [← exp_add]; simp
    nlinarith

end TwoPowerCurve
