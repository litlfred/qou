import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.EqSumE

/-!
# `KhesinHelicityR3`: `contDiff_dot`

The dot product of two `Cⁿ` maps into `ℝ³` is `Cⁿ`. The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T3 contDiff_dot
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3
open MeasureTheory

/-- The dot product of two `Cⁿ` maps is `Cⁿ`. -/
theorem contDiff_dot {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {n : WithTop ℕ∞}
    {F G : E → E3} (hF : ContDiff ℝ n F) (hG : ContDiff ℝ n G) :
    ContDiff ℝ n fun z => F z ⬝ᵥ G z := by
  unfold dotProduct
  exact ContDiff.sum fun i _ => (contDiff_pi.mp hF i).mul (contDiff_pi.mp hG i)

end QOU.FluidDynamics.KhesinHelicityR3
