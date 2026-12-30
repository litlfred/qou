import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Cutoff
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Translate

/-!
# The kernels as integrable functions with values in the operators, and the Biot–Savart integrals as convolutions: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

/-- The cross product as a continuous bilinear map. -/
noncomputable def crossL : EuclideanSpace ℝ (Fin 3) →L[ℝ] EuclideanSpace ℝ (Fin 3) →L[ℝ] EuclideanSpace ℝ (Fin 3) :=
  LinearMap.toContinuousLinearMap (LinearMap.toContinuousLinearMap.toLinearMap ∘ₗ
    LinearMap.mk₂ ℝ cross (fun a b c => by simp only [cross_eq]; ext i; fin_cases i <;> simp <;> ring)
      (fun r a b => by simp only [cross_eq]; ext i; fin_cases i <;> simp <;> ring)
      (fun a b c => by simp only [cross_eq]; ext i; fin_cases i <;> simp <;> ring)
      (fun r a b => by simp only [cross_eq]; ext i; fin_cases i <;> simp <;> ring))

end QOU.FluidDynamics

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

/-- The kernel `ker` with values in the operators. -/
noncomputable def kerL (e : ℝ) (z : S3) : T3 →L[ℝ] T3 :=
  kP (re z) • (re z • crossL (im z) + e • (crossL (im z)).comp (crossL (im z)))

/-- The kernel `v ↦ f(re z) ⟨im z, v⟩`. -/
noncomputable def dotL (f : ℝ → ℝ) (z : S3) : T3 →L[ℝ] ℝ := f (re z) • innerSL ℝ (im z)

end S3

end QOU.FluidDynamics
