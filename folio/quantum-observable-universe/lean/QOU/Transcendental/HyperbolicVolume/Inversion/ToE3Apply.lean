import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume
import Mathlib.Geometry.Euclidean.Inversion.Calculus
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional

set_option autoImplicit false

/-!
# The inversion of H³: `toE3_apply`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Inversion`.

Archimedean step: T3 `toE3_apply`
-/

open MeasureTheory Set

namespace QOU.HyperbolicVolume

/-- Euclidean 3-space. -/
abbrev E3 := EuclideanSpace ℝ (Fin 3)

/-- `ℂ × ℝ` as Euclidean 3-space: `(z, t) ↦ (Re z, Im z, t)`. -/
noncomputable def toE3L : (ℂ × ℝ) ≃ₗ[ℝ] E3 where
  toFun p := WithLp.toLp 2 ![p.1.re, p.1.im, p.2]
  invFun x := (⟨x 0, x 1⟩, x 2)
  map_add' p q := by ext i; fin_cases i <;> simp
  map_smul' c p := by ext i; fin_cases i <;> simp
  left_inv p := by simp
  right_inv x := by ext i; fin_cases i <;> simp

/-- The same map as a continuous linear equivalence. -/
noncomputable def toE3 : (ℂ × ℝ) ≃L[ℝ] E3 := toE3L.toContinuousLinearEquiv

@[simp] theorem toE3_apply (p : ℂ × ℝ) : toE3 p = WithLp.toLp 2 ![p.1.re, p.1.im, p.2] := rfl

end QOU.HyperbolicVolume
