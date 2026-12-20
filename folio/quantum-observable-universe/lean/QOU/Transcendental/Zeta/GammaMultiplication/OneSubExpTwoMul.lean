import MathlibExt.RootsOfUnityProduct
import QOU.Core.GammaMultiplicationAlgebra
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# `GammaMultiplication`: `1 - e^{2iθ} = -2i sin θ e^{iθ}`

Split from `QOU.Transcendental.Zeta.GammaMultiplication` so that each module carries one
archimedean step (issue #12834, bean `qou-tnz0`).

Archimedean step: T1 one_sub_exp_two_mul
-/

namespace QOU.Transcendental.Zeta.GammaMultiplication
open Complex Finset RootsOfUnityProduct
open scoped Real Topology
noncomputable section

/-- `1 - e^{2iθ} = -2i sin θ e^{iθ}`. -/
theorem one_sub_exp_two_mul (θ : ℂ) : 1 - exp (2 * θ * I) = -2 * I * sin θ * exp (θ * I) := by
  rw [sin, show 2 * θ * I = θ * I + θ * I by ring, exp_add]
  have h1 : exp (-θ * I) * exp (θ * I) = 1 := by rw [← exp_add]; simp
  have h2 : I * I = -1 := I_mul_I
  linear_combination (-1 : ℂ) * h1 + (exp (-θ * I) * exp (θ * I) - exp (θ * I) * exp (θ * I)) * h2

end
end QOU.Transcendental.Zeta.GammaMultiplication
