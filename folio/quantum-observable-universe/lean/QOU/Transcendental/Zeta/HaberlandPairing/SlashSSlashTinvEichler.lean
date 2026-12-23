import QOU.Transcendental.MathlibExt.UpperPrimitive.PtIm
import QOU.Transcendental.Zeta.HaberlandPairing.EichlerAddOne
import QOU.Transcendental.Zeta.HaberlandPairing.NatDegreeEichlerLe
import QOU.Transcendental.Zeta.HaberlandPairing.NegInvPt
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
  have hz : 0 < (pt (-(1 / 2)) 0).im := by
    rw [pt_im, add_zero]; exact Real.sqrt_pos.mpr (by norm_num)
  rw [← eichler_add_one hw hf hz, ← neg_inv_pt, slashS_eichler hw hf hz]

end QOU.Transcendental.Zeta.Haberland
