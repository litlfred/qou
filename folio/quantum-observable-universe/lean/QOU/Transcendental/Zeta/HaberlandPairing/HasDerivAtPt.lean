import QOU.Transcendental.MathlibExt.UpperPrimitive.HasDerivAtArc
import QOU.Transcendental.MathlibExt.UpperPrimitive.PtReIm
import QOU.Transcendental.Zeta.HaberlandPairing
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.RealDeriv

/-!
# The velocity of the arc

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 hasDerivAt_pt
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Haberland
open Complex MeasureTheory Set Filter Topology ComplexConjugate Polynomial PeriodPolynomial
open UpperPrimitive

variable {w : ℕ} {f g : ℂ → ℂ}

/-- The velocity of the arc. -/
theorem hasDerivAt_pt {x : ℝ} (hx : x ∈ Icc (-(1 / 2) : ℝ) (1 / 2)) :
    HasDerivAt (fun x : ℝ => pt x 0) (1 + arc' x * I) x := by
  have h1 := ((hasDerivAt_arc hx).add_const (0 : ℝ)).ofReal_comp.mul_const I
  exact (ofRealCLM.hasDerivAt (x := x)).add h1

end QOU.Transcendental.Zeta.Haberland
