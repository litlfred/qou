import QOU.Transcendental.Zeta.HaberlandPairing.PeterssonEqZeroOfPeriodsZero
import QOU.Transcendental.Zeta.HaberlandPairing.EqZeroOfPeterssonSelf
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# Eichler–Shimura injectivity

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 eq_zero_of_periodPolynomial_eq_zero
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {w : ℕ} {f g : ℂ → ℂ}

/-- **Eichler–Shimura injectivity**: a cusp form is determined by its period polynomial. -/
theorem eq_zero_of_periodPolynomial_eq_zero {k : ℕ} (hk : k ≠ 0) (hf : IsLevelOneCuspForm k f)
    (h0 : periodPolynomial k f = 0) {z : ℂ} (hz : 0 < z.im) : f z = 0 :=
  eq_zero_of_petersson_self hk hf (petersson_eq_zero_of_periods_zero hk hf h0) hz

end QOU.Transcendental.Zeta.Haberland
