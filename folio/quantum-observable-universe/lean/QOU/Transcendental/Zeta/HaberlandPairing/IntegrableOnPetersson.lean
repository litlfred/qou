import QOU.Transcendental.MathlibExt.UpperPrimitive.Green
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtIm
import QOU.Transcendental.Zeta.HaberlandPairing.IsLevelOneCuspFormDecaying
import QOU.Transcendental.Zeta.HaberlandPairing.PeterssonIntegrand
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# The Petersson integrand is integrable

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 integrableOn_petersson
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {w : ℕ} {f g : ℂ → ℂ}

/-- The Petersson integrand is integrable. -/
theorem integrableOn_petersson (hw : Even w) (hf : IsLevelOneCuspForm (w + 2) f)
    (hg : IsLevelOneCuspForm (w + 2) g) :
    IntegrableOn (fun p : ℝ × ℝ => f (pt p.1 p.2) * conj (g (pt p.1 p.2)) *
      (((pt p.1 p.2).im ^ w : ℝ) : ℂ)) (Icc (-(1 / 2)) (1 / 2) ×ˢ Ioi 0) := by
  have h1 : IntegrableOn (fun p : ℝ × ℝ => ∑ n ∈ Finset.range (w + 1), (w.choose n : ℂ) * (-1) ^ n *
      (conj (g (pt p.1 p.2) * pt p.1 p.2 ^ (w - n)) * (f (pt p.1 p.2) * pt p.1 p.2 ^ n)))
      (Icc (-(1 / 2)) (1 / 2) ×ˢ Ioi 0) :=
    integrable_finset_sum _ fun n _ =>
      (green (hg.decaying (w - n)) (hf.decaying n)).2.2.1.const_mul _
  simp only [← petersson_integrand hw] at h1
  exact (integrable_const_mul_iff
    (isUnit_iff_ne_zero.mpr (pow_ne_zero w (mul_ne_zero two_ne_zero I_ne_zero))) _).mp h1

end QOU.Transcendental.Zeta.Haberland
