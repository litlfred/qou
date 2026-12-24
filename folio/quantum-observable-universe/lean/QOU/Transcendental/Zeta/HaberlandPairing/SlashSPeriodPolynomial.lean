import QOU.Transcendental.Zeta.HaberlandPairing.NatDegreeEichlerLe
import QOU.Transcendental.Zeta.HaberlandPairing.SlashSEichler
import QOU.Transcendental.Zeta.HaberlandPairing
import MathlibExt.PeriodPolynomialCocycle

/-!
# The period relation `r_f | S = -r_f`

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 slashS_periodPolynomial
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {w : ℕ} {f g : ℂ → ℂ}

/-- The period relation `r_f | S = -r_f`. -/
theorem slashS_periodPolynomial (hw : Even w) (hf : IsLevelOneCuspForm (w + 2) f) :
    slashS w (periodPolynomial (w + 2) f) = -periodPolynomial (w + 2) f := by
  have hI : (0 : ℝ) < I.im := by simp
  have h1 := slashS_eichler hw hf hI
  rw [show (-1 : ℂ) / I = I by rw [div_I]; ring] at h1
  have h2 := congrArg (slashS w) h1
  rw [slashS_slashS (natDegree_eichler_le _ _ _), hw.neg_one_pow, one_smul, slashS_sub, h1] at h2
  linear_combination h2

end QOU.Transcendental.Zeta.Haberland
