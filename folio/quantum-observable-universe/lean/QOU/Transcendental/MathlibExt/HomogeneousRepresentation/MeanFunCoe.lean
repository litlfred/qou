import QOU.Transcendental.MathlibExt.SmoothVectorsDense
import QOU.Transcendental.MathlibExt.HomogeneousRepresentation.InnerLieHomOfFderiv

/-!
# The representation of a group on `Lᵖ` of a homogeneous space, step 11 of 19: `meanFun_coe`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousRepresentation`.

Archimedean step: T3 `HomogeneousRepresentation.meanFun_coe`
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRepresentation

open MeasureTheory Set Function
open scoped ENNReal ContDiff Topology Convolution

variable {A Y E : Type*} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A]
variable [CompleteSpace A] [MeasurableSpace A] [BorelSpace A]
variable [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y] [SecondCountableTopology Y]
variable [MulAction Aˣ Y] [ContinuousSMul Aˣ Y] {ν : Measure Y} [SMulInvariantMeasure Aˣ Y ν]
variable [NormedAddCommGroup E] [NormedSpace ℝ E] {l : Measure Aˣ}

variable (l) in
/-- The mean of the translates of `F` with weight `f`, as a function on the algebra. -/
noncomputable def meanFun (f : A → ℝ) (F : Y → E) (y₀ : Y) (a : A) : E :=
  ∫ h : Aˣ, f (a * h) • F (h⁻¹ • y₀) ∂l

omit [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [TopologicalSpace Y] [MeasurableSpace Y]
  [BorelSpace Y] [SecondCountableTopology Y] [ContinuousSMul Aˣ Y] in
/-- On the units it is the mean of the translates at the point `a y₀`. -/
theorem meanFun_coe [l.IsMulLeftInvariant] (f : A → ℝ) (F : Y → E) (y₀ : Y) (a : Aˣ) :
    meanFun l f F y₀ a = ∫ w : Aˣ, f w • F (w⁻¹ • a • y₀) ∂l := by
  rw [meanFun, ← integral_mul_left_eq_self (fun w : Aˣ => f w • F (w⁻¹ • a • y₀)) a]
  refine integral_congr_ae (Filter.Eventually.of_forall fun h => ?_)
  change f (a * h) • F (h⁻¹ • y₀) = f ((a * h : Aˣ) : A) • F ((a * h)⁻¹ • a • y₀)
  rw [Units.val_mul, mul_inv_rev, smul_smul, inv_mul_cancel_right]

end MathlibExt.HomogeneousRepresentation
