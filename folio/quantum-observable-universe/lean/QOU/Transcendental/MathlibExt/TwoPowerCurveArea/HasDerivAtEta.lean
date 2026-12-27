import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.DilogReflection.HasDerivAtLiTwo

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `hasDerivAt_eta`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

theorem hasDerivAt_eta {u : ℝ} (h0 : 0 < u) (h1 : u < 1) :
    HasDerivAt eta (Real.log (1 + u) / u) u := by
  have h2 : u ^ 2 < 1 := by nlinarith
  have d1 := DilogReflection.hasDerivAt_LiTwo h0 h1
  have d2 := HasDerivAt.comp (h := fun x : ℝ => x ^ 2) u
    (DilogReflection.hasDerivAt_LiTwo (pow_pos h0 2) h2) (hasDerivAt_pow 2 u)
  refine (d1.sub (d2.div_const 2)).congr_deriv ?_
  have : Real.log (1 - u ^ 2) = Real.log (1 - u) + Real.log (1 + u) := by
    rw [← Real.log_mul (by linarith) (by linarith)]; ring_nf
  rw [this]
  field_simp
  ring

end TwoPowerCurve
