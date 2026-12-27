import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit.IntegralGaussCos

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit`:
`integral_comp_linearEquiv`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

/-- Linear change of variables. -/
theorem integral_comp_linearEquiv [DecidableEq ι] (A : (ι → ℝ) ≃ₗ[ℝ] (ι → ℝ)) (F : (ι → ℝ) → ℝ) :
    ∫ u, F (A u) = |LinearMap.det (A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ))|⁻¹ * ∫ v, F v := by
  have hd : LinearMap.det (A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)) ≠ 0 := A.isUnit_det'.ne_zero
  have h := Measure.map_linearMap_addHaar_eq_smul_addHaar (volume : Measure (ι → ℝ)) hd
  have h2 := integral_map_equiv (μ := volume)
    A.toContinuousLinearEquiv.toHomeomorph.toMeasurableEquiv F
  refine h2.symm.trans ?_
  change ∫ v, F v ∂(Measure.map (A : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)) volume) = _
  rw [h, integral_smul_measure, ENNReal.toReal_ofReal (abs_nonneg _), abs_inv, smul_eq_mul]

end LatticeWalk.Decay
