import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.ExistsLocal
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.DistSmul
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.AngleBounds

/-!
# Coxeter groups acting on the upper half-plane by reflections

Archimedean step: T3 `neg_pow_eq`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane Matrix CoxeterChamber

variable {B : Type*}

/-- Powers of a matrix of determinant `1` and trace `-2 cos t`. -/
theorem neg_pow_eq {R : Matrix (Fin 2) (Fin 2) ℝ} {t : ℝ} (hdet : R.det = 1)
    (htr : R.trace = -(2 * Real.cos t)) (k : ℕ) :
    (-R) ^ (k + 1) = cheb (2 * Real.cos t) (k + 1) • (-R) - cheb (2 * Real.cos t) k • 1 := by
  have hsq : (-R) * (-R) = (2 * Real.cos t) • (-R) - (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
    rw [det_fin_two] at hdet
    rw [trace_fin_two] at htr
    ext i j
    rw [neg_mul_neg, Matrix.mul_apply, Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> simp
    · linear_combination R 0 0 * htr - hdet
    · linear_combination R 0 1 * htr
    · linear_combination R 1 0 * htr
    · linear_combination R 1 1 * htr - hdet
  induction k with
  | zero => simp [cheb]
  | succ k ih =>
    rw [pow_succ, ih, sub_mul, smul_mul_assoc, hsq, smul_mul_assoc, one_mul]
    simp only [cheb]
    module

end MathlibExt.UpperHalfPlaneWall
