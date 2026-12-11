import QOU.Transcendental.QCalculus.PhiBProd.SubstrateBSq

/-!
# `PhiBProd`, step 15 of 22: `substrateB_sq_im_pos`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T3 substrateB_sq_im_pos
-/

namespace QOU.MathlibExt.PhiBProd
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm
variable {b z : ℂ}

/-- `Im (substrateB t)² > 0` for `t > 0` — the physical b-map sits on the
product-supported (`Im b² > 0`) branch, where `phiBProd` realizes `Φ_b`. -/
theorem substrateB_sq_im_pos {t : ℝ} (ht : 0 < t) :
    0 < ((substrateB t) ^ 2).im := by
  rw [substrateB_sq ht.le]
  simp only [Complex.mul_im, Complex.ofReal_re, Complex.I_im, Complex.ofReal_im,
    Complex.I_re, mul_zero, mul_one, add_zero]
  positivity

end QOU.MathlibExt.PhiBProd
