import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.HasDerivAtPrimP
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.HasDerivAtPrimE

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `hasDerivAt_pot`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

/-- Along a curve `b(a)` on which `κ = (1 - e^{-a})/(1 + e^b)` has logarithmic derivative `k`,
`dG = (a + κ b) dκ/(κ(1-κ)) - b da`. -/
theorem hasDerivAt_pot {m : ℝ} (hm : 0 < m) {b : ℝ → ℝ} {a b' : ℝ} (ha : 0 < a) (hb0 : 0 < b a)
    (hb : HasDerivAt b b' a) :
    HasDerivAt (fun s => pot (m * s) (m * b s))
      (m * (m * a * exp (-(m * a)) / (1 - exp (-(m * a)))
        - m * b a * exp (-(m * b a)) / (1 + exp (-(m * b a))) * b'
        + (m * a + m * b a) * exp (-(m * a + m * b a)) / (1 + exp (-(m * a + m * b a))) * (1 + b')
        - m * (b a + a * b'))) a := by
  have hA : HasDerivAt (fun s : ℝ => m * s) m a := by simpa using (hasDerivAt_id a).const_mul m
  have hB := hb.const_mul m
  have d1 := (hasDerivAt_primP (mul_pos hm ha)).comp a hA
  have d2 := (hasDerivAt_primE (mul_pos hm hb0)).comp a hB
  have d3 := (hasDerivAt_primE (add_pos (mul_pos hm ha) (mul_pos hm hb0))).comp a (hA.add hB)
  have d4 := hA.mul hB
  refine (((d1.sub d2).add d3).sub d4).congr_deriv ?_
  ring

end TwoPowerCurve
