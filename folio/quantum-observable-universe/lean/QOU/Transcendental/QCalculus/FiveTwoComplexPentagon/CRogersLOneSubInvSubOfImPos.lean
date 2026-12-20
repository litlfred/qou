import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.CRogersLOneSubInvSubOfImNeg

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `cRogersL_one_sub_inv_sub_of_im_pos`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Reflection
open FiveTwoRogersReflection

/-- **The anharmonic relation above the real axis.** The mirror of
`cRogersL_one_sub_inv_sub_of_im_neg`:

    L(1 − 1/z) − L(z) = −π²/6 − (iπ/2)·log z      for `Im z > 0`

With the four one-log forms — inversion and the anharmonic step, each on both
sides of the axis — the anharmonic group's action on `cRogersL` is completely
tabulated, and every evaluation Route 58 needs is a substitution. -/
theorem cRogersL_one_sub_inv_sub_of_im_pos {z : ℂ} (h : 0 < z.im) :
    cRogersL (1 - z⁻¹) - cRogersL z
      = -((Real.pi ^ 2 / 6 : ℝ) : ℂ)
        - ((Real.pi : ℂ) * Complex.I / 2) * Complex.log z := by
  have hne : z.im ≠ 0 := ne_of_gt h
  rw [cRogersL_one_sub_inv_sub (mem_invDomain_of_im_ne_zero hne)
      (arg_ne_pi_of_im_ne_zero hne) (inv_mem_rogersDomain_of_im_ne_zero hne),
    clog_neg_of_im_pos h]
  have hI : Complex.I ^ 2 = -1 := Complex.I_sq
  push_cast
  linear_combination (((Real.pi : ℂ) ^ 2) / 2) * hI

end Reflection
end QOU.QBeta.FiveTwoComplexPentagon
