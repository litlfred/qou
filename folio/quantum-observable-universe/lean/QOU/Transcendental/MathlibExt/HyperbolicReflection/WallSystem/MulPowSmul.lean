import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.ExistsLocal
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.DistSmul
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.AngleBounds

/-!
# Coxeter groups acting on the upper half-plane by reflections

Archimedean step: T3 `IsWallSystem.mul_pow_smul`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane CoxeterChamber
open scoped MatrixGroups

variable {B : Type*}

variable {M : CoxeterMatrix B} {n : B → Form} (h : IsWallSystem M n)
include h

/-- The product of two reflections to the power `M i j` acts trivially. -/
theorem IsWallSystem.mul_pow_smul (i j : B) (z : ℍ) :
    (refl (n i) (h.self i) * refl (n j) (h.self j)) ^ M i j • z = z := by
  by_cases hij : i = j
  · subst hij; rw [refl_mul_self, one_pow, one_smul]
  set g := refl (n i) (h.self i) * refl (n j) (h.self j) with hg
  have hm := h.two_le i j hij
  obtain ⟨h1, h2⟩ := angle_bounds hm
  have hs := Real.sin_pos_of_pos_of_lt_pi h1 h2
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le' (show 1 ≤ M i j by omega)
  have hm0 : (M i j : ℝ) ≠ 0 := by positivity
  have hmul : (M i j : ℝ) * (Real.pi / M i j) = Real.pi := by field_simp
  have c1 : cheb (2 * Real.cos (Real.pi / M i j)) (k + 1) = 0 := by
    have := (cheb_mul_sin (Real.pi / M i j) k).2
    rw [← hk, hmul, Real.sin_pi] at this
    rw [← hk]
    exact (mul_eq_zero.1 this).resolve_right hs.ne'
  have c2 : cheb (2 * Real.cos (Real.pi / M i j)) k = 1 := by
    have := (cheb_mul_sin (Real.pi / M i j) k).1
    have e : (k : ℝ) * (Real.pi / M i j) = Real.pi - Real.pi / M i j := by
      have : (k : ℝ) = M i j - 1 := by rw [hk]; push_cast; ring
      rw [this, sub_mul, hmul, one_mul]
    rw [e, Real.sin_pi_sub] at this
    exact mul_right_cancel₀ hs.ne' (this.trans (one_mul _).symm)
  have h3 : (-g) ^ M i j = -1 := by
    ext1
    have hsq := neg_refl_mul_refl_sq (n i) (n j) (h.self i) (h.self j)
    rw [h.angle i j hij, mul_neg, neg_neg] at hsq
    have := pow_succ_eq hsq k
    rw [c1, c2, zero_smul, one_smul, zero_sub] at this
    rw [hk]
    simpa using this
  have h4 : ∀ (k : ℕ) (z : ℍ), (-g) ^ k • z = g ^ k • z := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => intro z; rw [pow_succ, pow_succ, MulAction.mul_smul, MulAction.mul_smul, ih,
        UpperHalfPlane.neg_smul]
  rw [← h4, h3, UpperHalfPlane.neg_smul, one_smul]

end MathlibExt.UpperHalfPlaneWall
