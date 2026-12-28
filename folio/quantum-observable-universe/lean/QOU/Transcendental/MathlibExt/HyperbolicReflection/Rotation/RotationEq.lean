import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.IsReflectionAction
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Rotation.FactorEq

/-!
# A rotation is the product of two reflections

Archimedean step: T3 `rotation_eq`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane Matrix
open scoped MatrixGroups

/-- A rotation by `2 φ` about the point where two geodesics meet at the angle `φ` is one of the
two products of the reflections in them. -/
theorem rotation_eq {n₁ n₂ : Form} (h1 : n₁.pair n₁ = 1) (h2 : n₂.pair n₂ = 1) {φ : ℝ}
    (h12 : n₁.pair n₂ = -Real.cos φ) {A : ℍ} (hA1 : wall n₁ A = 0) (hA2 : wall n₂ A = 0)
    {g : SL(2, ℝ)} (hg : g • A = A)
    (hj : ((g 1 0 : ℂ) * A + g 1 1) ^ 2 = Complex.exp (-((2 * φ : ℝ) * Complex.I))) :
    (∀ z : ℍ, g • z = refl n₁ h1 • refl n₂ h2 • z) ∨
      ∀ z : ℍ, g • z = refl n₂ h2 • refl n₁ h1 • z := by
  obtain ⟨a, b, c, d, k1, k2, hdet, hA, hfac⟩ := factor_eq h1 h2 h12 hA1 hA2
  have hexp : Complex.exp (-((2 * φ : ℝ) * Complex.I)) = Complex.exp (-(φ * Complex.I)) ^ 2 := by
    rw [← Complex.exp_nat_mul]; congr 1; push_cast; ring
  rw [hexp] at hj
  rcases hfac with h | h
  · right
    intro z
    refine UpperHalfPlane.ext ?_
    have hdet' : (a * d - b * c : ℂ) = 1 := by exact_mod_cast hdet
    have e2 : Complex.exp (φ * Complex.I) * Complex.exp (-(φ * Complex.I)) = 1 := by
      rw [← Complex.exp_add]; simp
    have h3 : (-c * A + a : ℂ) = -Complex.exp (-(φ * Complex.I)) := by
      have h4 : (-c * A + a : ℂ) * (c * A + d) = 1 := by linear_combination hdet' + c * hA
      rw [h] at h4
      linear_combination -Complex.exp (-(φ * Complex.I)) * h4 - (-c * A + a : ℂ) * e2
    have hA' : ((d : ℝ) * A + (-b : ℝ) : ℂ) = A * ((-c : ℝ) * A + (a : ℝ)) := by
      push_cast; linear_combination -hA
    have := smul_eq_of_factor hg hA' (by push_cast; rw [h3, hj]; ring) z
    rw [this, k2]; push_cast; ring_nf
  · left
    intro z
    refine UpperHalfPlane.ext ?_
    rw [smul_eq_of_factor hg hA (by rw [h, hj]; ring) z, k1]

end MathlibExt.UpperHalfPlaneWall
