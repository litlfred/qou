import QOU.Transcendental.MathlibExt.FaddeevExtensionBound.ExtensionEqExp
import QOU.Transcendental.MathlibExt.FaddeevIntegral.StripValueEq
import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs

/-!
# The quantum dilogarithm under `b ↦ 1/b`

One step of the chain in `FigureEightResurgence.lean`.

The integrand of the logarithm is symmetric, and the integral does not depend on the height of the line.

Archimedean step: T3 extension_inv
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The quantum dilogarithm is symmetric under `b ↦ 1/b`** on the strip `0 < Re w < Re (b + 1/b)`. -/
theorem extension_inv {b w : ℂ} (hb : 0 < b.re) (h0 : 0 < w.re) (h1 : w.re < b.re + b⁻¹.re) :
    Complex.Faddeev.extension b⁻¹ w = Complex.Faddeev.extension b w := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  obtain ⟨c, c1, c2, hc⟩ := Complex.Faddeev.extension_eq_exp hb
  obtain ⟨c', c1', c2', hc'⟩ := Complex.Faddeev.extension_eq_exp hbi
  have s : Complex.Faddeev.expNegIntegral c b w = Complex.Faddeev.expNegIntegral c b⁻¹ w := by
    unfold Complex.Faddeev.expNegIntegral Complex.Faddeev.faddeevIntegral
    simp only [inv_inv, mul_comm]
  have e1 := hc.self_of_nhds w h0 h1
  have e2 := hc'.self_of_nhds w h0 (by rw [inv_inv]; linarith)
  have t1 := Complex.Faddeev.stripValue_eq (w := w) c2 (by rwa [inv_inv]) h0 (by rw [inv_inv]; linarith)
  have t2 := Complex.Faddeev.stripValue_eq (w := w) c1' c2' h0 (by rw [inv_inv]; linarith)
  rw [e1, e2]
  change Complex.Faddeev.expNegIntegral c' b⁻¹ w = Complex.Faddeev.expNegIntegral c b w
  rw [← t2, t1, s]

end QOU.QCalculus.FigureEightResurgence
