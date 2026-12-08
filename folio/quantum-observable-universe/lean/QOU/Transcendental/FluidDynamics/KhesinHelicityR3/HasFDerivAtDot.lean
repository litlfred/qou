import QOU.FluidDynamics.KhesinHelicityAlgebraic
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Pi
import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.MeasureTheory.Function.Jacobian

/-!
# `KhesinHelicityR3`, step 1 of 25: `hasFDerivAt_dot`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T3 hasFDerivAt_dot
-/

open Matrix

namespace QOU.FluidDynamics.KhesinHelicityR3

/-- Space `ℝ³` as `Fin 3 → ℝ`. -/
abbrev E3 := Fin 3 → ℝ

/-- Product rule for the dot product of two vector fields. -/
theorem hasFDerivAt_dot {F G : E3 → E3} {F' G' : E3 →L[ℝ] E3} {y : E3}
    (hF : HasFDerivAt F F' y) (hG : HasFDerivAt G G' y) :
    HasFDerivAt (fun z => F z ⬝ᵥ G z)
      (∑ i, (F y i • (ContinuousLinearMap.proj i).comp G' +
        G y i • (ContinuousLinearMap.proj i).comp F')) y := by
  have hFi : ∀ i : Fin 3, HasFDerivAt (fun z => F z i) ((ContinuousLinearMap.proj i).comp F') y :=
    fun i => hasFDerivAt_pi'.1 hF i
  have hGi : ∀ i : Fin 3, HasFDerivAt (fun z => G z i) ((ContinuousLinearMap.proj i).comp G') y :=
    fun i => hasFDerivAt_pi'.1 hG i
  simp only [dotProduct]
  exact HasFDerivAt.fun_sum fun i _ => (hFi i).mul (hGi i)

end QOU.FluidDynamics.KhesinHelicityR3
