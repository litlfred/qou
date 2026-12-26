import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingHasDerivAtPrim
import QOU.Transcendental.Zeta.HaberlandPairing.PrimMulPoly
import QOU.Transcendental.Zeta.HaberlandPairing.ShiftRay
import QOU.Transcendental.Zeta.HaberlandPairing

/-!
# The moments at `i`, along the imaginary axis

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 moment_I
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

/-- The moments at `i`, along the imaginary axis. -/
theorem moment_I (f : ℂ → ℂ) (n : ℕ) :
    moment f n I = ∫ t in Ioi (1 : ℝ), f (I * t) * (I * t) ^ n * I := by
  rw [moment, prim, ← (shift_ray fun t : ℝ => f (I * t) * (I * t) ^ n * I).2]
  refine integral_congr_ae (Eventually.of_forall fun t => ?_)
  simp only [ofReal_add, ofReal_one]
  rw [show I + (t : ℂ) * I = I * (t + 1) by ring]

end QOU.Transcendental.Zeta.Haberland
