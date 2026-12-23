import QOU.Transcendental.MathlibExt.OddDistribution.HasDerivAtLogOneSub
import QOU.Transcendental.MathlibExt.OddDistribution.NormStd
import QOU.Core.GaussSumPrimitive

/-!
# The generating function of a character

Step of the evaluation of `L(1, χ)` for odd `χ`, `GaussSumMulLFunctionEqBernoulli`.

Archimedean step: T3 hasDerivAt_gen
-/

set_option autoImplicit false
open Finset Complex Filter Topology

namespace OddDistribution
variable {f : ℕ} [NeZero f] {ψ : DirichletCharacter ℂ f}

/-- The generating function `Σ_j ψ(j) c_j e^{-t} / (1 - c_j e^{-t})`, `c_j = exp(2πi j/f)`. -/
noncomputable def gen (ψ : DirichletCharacter ℂ f) (t : ℝ) : ℂ :=
  ∑ j, ψ j * (ZMod.stdAddChar j * (Real.exp (-t) : ℝ) / (1 - ZMod.stdAddChar j * (Real.exp (-t) : ℝ)))

/-- `gen ψ` is the derivative of `Σ_j ψ(j) log(1 - c_j e^{-t})`. -/
theorem hasDerivAt_gen (h0 : ψ 0 = 0) {t : ℝ} (ht : 0 ≤ t) :
    HasDerivAt (fun t : ℝ => ∑ j, ψ j * log (1 - ZMod.stdAddChar j * (Real.exp (-t) : ℝ)))
      (gen ψ t) t := by
  refine HasDerivAt.fun_sum fun j _ => ?_
  by_cases hj : j = 0
  · rw [hj, h0]; simpa using hasDerivAt_const t (0 : ℂ)
  · exact (hasDerivAt_log_one_sub (norm_std j) (std_ne_one hj) ht).const_mul _

end OddDistribution
