import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound
import QOU.Transcendental.MathlibExt.KhesinClosed.GeneralChords
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# The flat angle has the weak derivative of a potential: `cdens_exp`

One step towards `Fubini's`; see `FlatPotential.lean`.

Archimedean step: T2 cdens_exp
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Matrix
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- Gauss's field of the curve `η`, at `x`, in the direction `v`. -/
def gfield (η : ℝ → R3) (x v : R3) : ℝ := ∫ t in Ioc (0 : ℝ) 1, gauss x (η t) v (deriv η t)

/-- `flatDens` on the circle. -/
def cdens (z : Circle) : ℝ := 4 * max 0 (-(z : ℂ).re) ^ 2

lemma cdens_exp (θ : ℝ) : cdens (Circle.exp θ) = flatDens θ := by
  rw [cdens, flatDens, Circle.coe_exp, Complex.exp_ofReal_mul_I_re]

end

end MathlibExt.KhesinClosed
