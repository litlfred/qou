import QOU.Transcendental.MathlibExt.UpperPrimitive.PtReIm
import QOU.Transcendental.Zeta.HaberlandPairing.EichlerAddOne
import QOU.Transcendental.Zeta.HaberlandPairing.NatDegreeEichlerLe
import QOU.Transcendental.Zeta.HaberlandPairing.SlashSEichler
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# The period relation at the elliptic point of order three

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 slashS_slashTinv_eichler
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {w : ℕ} {f g : ℂ → ℂ}

/-- **The period relation at the elliptic point of order three.** -/
theorem slashS_slashTinv_eichler (hw : Even w) (hf : IsLevelOneCuspForm (w + 2) f) :
    slashS w (slashTinv (eichler w f (pt (-(1 / 2)) 0)))
      = eichler w f (pt (-(1 / 2)) 0) - periodPolynomial (w + 2) f := by
  have neg_inv_pt : -1 / pt (-(1 / 2)) 0 = pt (-(1 / 2)) 0 + 1 := by
    have h0 : pt (-(1 / 2)) 0 ≠ 0 := fun h => by
      have := congrArg re h; rw [(pt_re_im _ _).1] at this; norm_num at this
    have h3 : ((√(3 / 4) : ℝ) : ℂ) ^ 2 = 3 / 4 := by
      rw [← ofReal_pow, Real.sq_sqrt (by norm_num)]; norm_num
    have ha : arc (-(1 / 2)) = √(3 / 4) := by rw [arc]; norm_num
    rw [div_eq_iff h0, pt, ha]
    push_cast
    linear_combination h3 - ((√(3 / 4) : ℝ) : ℂ) ^ 2 * I_sq
  have hz : 0 < (pt (-(1 / 2)) 0).im := by
    rw [(pt_re_im _ _).2, add_zero]; exact Real.sqrt_pos.mpr (by norm_num)
  rw [← eichler_add_one hw hf hz, ← neg_inv_pt, slashS_eichler hw hf hz]

end QOU.Transcendental.Zeta.Haberland
