import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.ExistsLocal
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.DistSmul
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff

/-!
# Coxeter groups acting on the upper half-plane by reflections

Archimedean step: T3 `cheb_mul_sin`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane Matrix CoxeterChamber

/-- `cheb (2 cos t) k * sin t = sin (k t)`. -/
theorem cheb_mul_sin (t : ℝ) (k : ℕ) :
    cheb (2 * Real.cos t) k * Real.sin t = Real.sin (k * t) ∧
      cheb (2 * Real.cos t) (k + 1) * Real.sin t = Real.sin ((k + 1 : ℕ) * t) := by
  induction k with
  | zero => simp [cheb]
  | succ k ih =>
    refine ⟨ih.2, ?_⟩
    have h1 : Real.sin ((k + 1 + 1 : ℕ) * t) = Real.sin ((k + 1 : ℕ) * t + t) := by
      congr 1; push_cast; ring
    have h2 : Real.sin (k * t) = Real.sin ((k + 1 : ℕ) * t - t) := by
      congr 1; push_cast; ring
    rw [Real.sin_sub] at h2
    rw [h1, Real.sin_add, cheb, sub_mul, ih.1, mul_assoc, ih.2, h2]
    ring

end MathlibExt.UpperHalfPlaneWall
