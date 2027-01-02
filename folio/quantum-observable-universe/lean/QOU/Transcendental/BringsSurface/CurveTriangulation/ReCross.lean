import QOU.Transcendental.BringsSurface.CurveTriangulation.FoldConj

/-!
# The law of cosines

Archimedean step: T3 `re_cross`
-/

set_option autoImplicit false

namespace QOU.Brings.TriangleFold

open Complex ComplexConjugate

/-- **Law of cosines.** -/
theorem re_cross (P Q : ℂ) : 2 * (P * conj Q).re = ‖P‖ ^ 2 + ‖Q‖ ^ 2 - ‖P - Q‖ ^ 2 := by
  simp only [← normSq_eq_norm_sq, normSq_apply, mul_re, conj_re, conj_im, sub_re, sub_im]; ring

end QOU.Brings.TriangleFold
