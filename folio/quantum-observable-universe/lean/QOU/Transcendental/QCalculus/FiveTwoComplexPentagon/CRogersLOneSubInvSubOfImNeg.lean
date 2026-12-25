import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.CRogersLOneSubInvSub

/-! Chain step of `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon`: `cRogersL_one_sub_inv_sub_of_im_neg`. Statement and proof unchanged. -/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Reflection
open FiveTwoRogersReflection

/-- **The anharmonic relation, with the `log(−z)` eliminated.**

    L(1 − 1/z) − L(z) = −π²/6 + (iπ/2)·log z          for `Im z < 0`

As with inversion, the `log²` terms cancel completely: below the real axis the
order-3 anharmonic step costs `π²` plus `π` times a single logarithm. This is the
form Route 58's link G4 uses — its value has no `log²` for the same reason G3's
does not. -/
theorem cRogersL_one_sub_inv_sub_of_im_neg {z : ℂ} (h : z.im < 0) :
    cRogersL (1 - z⁻¹) - cRogersL z
      = -((Real.pi ^ 2 / 6 : ℝ) : ℂ)
        + ((Real.pi : ℂ) * Complex.I / 2) * Complex.log z := by
  have hne : z.im ≠ 0 := ne_of_lt h
  rw [cRogersL_one_sub_inv_sub (mem_invDomain_of_im_ne_zero hne)
      (arg_ne_pi_of_im_ne_zero hne) (inv_mem_rogersDomain_of_im_ne_zero hne),
    clog_neg_of_im_neg h]
  have hI : Complex.I ^ 2 = -1 := Complex.I_sq
  push_cast
  linear_combination (((Real.pi : ℂ) ^ 2) / 2) * hI

end Reflection
end QOU.QBeta.FiveTwoComplexPentagon
