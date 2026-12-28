import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.ExistsLocal
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.DistSmul
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.ChebMulSin

/-!
# Coxeter groups acting on the upper half-plane by reflections

Archimedean step: T3 `angle_bounds`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane Matrix CoxeterChamber

variable {B : Type*}

/-- The geodesics `n i` meet at the angles `π / M i j`. -/
structure IsWallSystem (M : CoxeterMatrix B) (n : B → Form) : Prop where
  two_le : ∀ i j, i ≠ j → 2 ≤ M i j
  self : ∀ i, (n i).pair (n i) = 1
  angle : ∀ i j, i ≠ j → (n i).pair (n j) = -Real.cos (Real.pi / M i j)

/-- The angles `π / m`, `m ≥ 2`, lie strictly between `0` and `π`. -/
theorem angle_bounds {m : ℕ} (hm : 2 ≤ m) : 0 < Real.pi / m ∧ Real.pi / m < Real.pi := by
  have h1 : (2 : ℝ) ≤ m := by exact_mod_cast hm
  have := Real.pi_pos
  refine ⟨by positivity, ?_⟩
  rw [div_lt_iff₀ (by positivity)]
  nlinarith

end MathlibExt.UpperHalfPlaneWall
