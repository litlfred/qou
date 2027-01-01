import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.DistSmul
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.RingTheory.Norm.Transitivity
import Mathlib.RingTheory.Complex
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.LinearAlgebra.Complex.Determinant

/-!
# Hyperbolic area is invariant under Möbius transformations and reflections

Archimedean step: T3 `det_mul_real`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane MeasureTheory

/-- The hyperbolic area of a set in the upper half-plane. -/
noncomputable def hypArea (D : Set ℍ) : ENNReal :=
  ∫⁻ z in ((↑) : ℍ → ℂ) '' D, ENNReal.ofReal ((z.im ^ 2)⁻¹)

/-- The multiplication by `d`, as a real linear map of the plane, has determinant `|d|²`. -/
theorem det_mul_real (d : ℂ) :
    (((ContinuousLinearMap.toSpanSingleton ℂ d).restrictScalars ℝ : ℂ →L[ℝ] ℂ)).det =
      Complex.normSq d := by
  have h1 : ((((ContinuousLinearMap.toSpanSingleton ℂ d).restrictScalars ℝ : ℂ →L[ℝ] ℂ)) :
      ℂ →ₗ[ℝ] ℂ) = ((ContinuousLinearMap.toSpanSingleton ℂ d : ℂ →L[ℂ] ℂ) :
        ℂ →ₗ[ℂ] ℂ).restrictScalars ℝ := rfl
  rw [ContinuousLinearMap.det, h1, LinearMap.det_restrictScalars, Algebra.norm_complex_apply]
  congr 1
  have h2 : ((ContinuousLinearMap.toSpanSingleton ℂ d : ℂ →L[ℂ] ℂ) : ℂ →ₗ[ℂ] ℂ) =
      d • LinearMap.id := by ext; simp
  rw [h2, LinearMap.det_smul]; simp

end MathlibExt.UpperHalfPlaneWall
