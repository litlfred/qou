import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.RingTheory.Complex
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.Analysis.Calculus.BumpFunction.Normed
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Convolution
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import QOU.MassTheory.BlochRigidity.Algebra
import Mathlib.Analysis.Calculus.ContDiff.Convolution
import QOU.Core.RegularityAlgebra

/-!
# Bloch–Suslin rigidity: analytic proposition R (regularity)

**Proposition R.** A function `φ : ℂ → ℝ` that is continuous on `{0,1}ᶜ`, inversion-odd and
satisfies Suslin's five-term relation is `C^∞` on `{0,1}ᶜ` (`contDiffOn_of_fiveTerm`).

This is the first of the analytic steps, isolated from the algebra. The only algebraic input
is `five_term_rearranged` from `Algebra.lean`. Method: integrate that identity against a
normalized bump `ψ(y)`, change variables in each term so that `x` appears only in a smooth
kernel, and apply Mathlib's theorem on convolution with a parameter
(`contDiffOn_convolution_right_with_param_comp`).

Archimedean step: T3 `integral_image_holo`. The remaining 8 statement(s) of this file are one per module in the `Regularity/` chain; import `QOU.Transcendental.MassTheory.BlochRigidity.Regularity.ContDiffOnOfFiveTerm` for all of them.

-/

open MeasureTheory Complex

namespace QOU.Archimedean.BlochRigidity

/-- Change of variables along a holomorphic map, injective on `S`. -/
theorem integral_image_holo {g g' : ℂ → ℂ} {S : Set ℂ} (hS : MeasurableSet S)
    (hd : ∀ y ∈ S, HasDerivAt g (g' y) y) (hinj : Set.InjOn g S) (F : ℂ → ℝ) :
    ∫ t in g '' S, F t = ∫ y in S, Complex.normSq (g' y) * F (g y) := by
  /- The real determinant of multiplication by `c` on `ℂ` is `‖c‖²`. -/
  have det_mul_eq_normSq (c : ℂ) :
      LinearMap.det (((ContinuousLinearMap.smulRight (1 : ℂ →L[ℂ] ℂ) c).restrictScalars ℝ :
        ℂ →L[ℝ] ℂ) : ℂ →ₗ[ℝ] ℂ) = Complex.normSq c := by
    rw [← Algebra.norm_complex_apply, Algebra.norm_apply]
    congr 1
    ext v
    simp [mul_comm]
  have := integral_image_eq_integral_abs_det_fderiv_smul (μ := volume) hS
    (f' := fun y => (ContinuousLinearMap.smulRight (1 : ℂ →L[ℂ] ℂ) (g' y)).restrictScalars ℝ)
    (fun y hy => ((hd y hy).hasFDerivAt.restrictScalars ℝ).hasFDerivWithinAt) hinj F
  rw [this]
  congr 1
  ext y
  rw [ContinuousLinearMap.det, det_mul_eq_normSq, abs_of_nonneg (Complex.normSq_nonneg _),
    smul_eq_mul]


end QOU.Archimedean.BlochRigidity
