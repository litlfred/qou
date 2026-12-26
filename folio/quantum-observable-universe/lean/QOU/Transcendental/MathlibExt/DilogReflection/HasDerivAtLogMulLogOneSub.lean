import QOU.Transcendental.MathlibExt.DilogReflection.HasDerivAtLiTwoOneSub
import QOU.Transcendental.MathlibExt.DilogReflection

/-! Chain step of `QOU.Transcendental.MathlibExt.DilogReflection`: `hasDerivAt_log_mul_log_one_sub`. Statement and proof unchanged. -/

namespace DilogReflection
open scoped Topology
open _root_.QPochhammer
open Filter Set

/-- Derivative of `x ↦ log x · log(1-x)`:  `log(1-x)/x − log x/(1-x)` for
    `0 < x < 1` (product + chain rule). -/
theorem hasDerivAt_log_mul_log_one_sub {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1) :
    HasDerivAt (fun x => Real.log x * Real.log (1 - x))
      (Real.log (1 - x) / x - Real.log x / (1 - x)) x := by
  have h1x : (0 : ℝ) < 1 - x := by linarith
  have hxne : x ≠ 0 := ne_of_gt hx0
  have h1xne : (1 : ℝ) - x ≠ 0 := ne_of_gt h1x
  have hlogx : HasDerivAt Real.log x⁻¹ x := Real.hasDerivAt_log hxne
  have hlog1x : HasDerivAt (fun x => Real.log (1 - x)) (-(1 - x)⁻¹) x := by
    have hinner : HasDerivAt (fun x : ℝ => 1 - x) (-1) x := by
      simpa using (hasDerivAt_id x).const_sub 1
    have hc := (Real.hasDerivAt_log h1xne).comp x hinner
    simpa [mul_comm, Function.comp_def, Pi.mul_def, Pi.add_def, Pi.sub_def, Pi.neg_def, Pi.smul_def] using hc
  have hmul := hlogx.mul hlog1x
  have hval : x⁻¹ * Real.log (1 - x) + Real.log x * -(1 - x)⁻¹
      = Real.log (1 - x) / x - Real.log x / (1 - x) := by
    field_simp
    ring
  rw [hval] at hmul
  exact hmul

end DilogReflection
