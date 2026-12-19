import QOU.Transcendental.Zeta.GammaMultiplication
import MathlibExt.RootsOfUnityProduct
import QOU.Core.GammaMultiplicationAlgebra
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# `GammaMultiplication`, step 2 of 10: `norm_one_sub_exp_two_mul`

Split from `QOU.Transcendental.Zeta.GammaMultiplication` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GammaMultiplication.lean`, which holds step 1.

Archimedean step: T1 norm_one_sub_exp_two_mul
-/

namespace QOU.Transcendental.Zeta.GammaMultiplication
open Complex Finset RootsOfUnityProduct
open scoped Real Topology
noncomputable section

/-- `|1 − e^{2iθ}| = 2|sin θ|` for real `θ`. -/
theorem norm_one_sub_exp_two_mul (θ : ℝ) :
    ‖1 - exp (2 * (θ : ℂ) * I)‖ = 2 * |Real.sin θ| := by
  rw [one_sub_exp_two_mul, norm_mul, norm_mul, norm_mul, norm_exp_ofReal_mul_I, ← ofReal_sin,
    norm_real, norm_neg, norm_I, Real.norm_eq_abs]
  norm_num

end
end QOU.Transcendental.Zeta.GammaMultiplication
