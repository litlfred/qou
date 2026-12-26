import QOU.Transcendental.MathlibExt.HomogeneousRepresentation.MeanFunCoe

/-!
# The representation of a group on `Lᵖ` of a homogeneous space, step 12 of 19: `meanFun_mul_of_smul_eq`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousRepresentation`.

Archimedean step: T3 `HomogeneousRepresentation.meanFun_mul_of_smul_eq`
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

omit [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [TopologicalSpace Y] [MeasurableSpace Y]
  [BorelSpace Y] [SecondCountableTopology Y] [ContinuousSMul Aˣ Y] in
/-- It is invariant under the stabilizer of the base point, acting on the right. -/
theorem meanFun_mul_of_smul_eq [l.IsMulLeftInvariant] (f : A → ℝ) (F : Y → E) {y₀ : Y} (a : Aˣ)
    {b : Aˣ} (hb : b • y₀ = y₀) : meanFun l f F y₀ (a * b) = meanFun l f F y₀ a := by
  rw [← Units.val_mul, meanFun_coe, meanFun_coe, mul_smul, hb]

end MathlibExt.HomogeneousRepresentation
