import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.ExistsLocal
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.DistSmul
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.ContinuousWall

/-!
# Coxeter groups acting on the upper half-plane by reflections

Archimedean step: T3 `IsWallSystem.isReflectionAction`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane Matrix CoxeterChamber

variable {B : Type*}

variable {M : CoxeterMatrix B} {n : B → Form} (h : IsWallSystem M n)
include h

/-- **The reflections in geodesics that meet at the angles `π / M i j`** define a reflection action
of the Coxeter group of `M` on the upper half-plane. -/
theorem IsWallSystem.isReflectionAction :
    letI := h.action
    IsReflectionAction M.toCoxeterSystem (fun i => wall (n i))
      (fun i j => 2 * Real.cos (Real.pi / M i j)) := by
  letI := h.action
  have hd : ∀ i (x y : ℍ), Real.cosh (dist x (M.toCoxeterSystem.simple i • y)) =
      Real.cosh (dist x y) + wall (n i) x * wall (n i) y / 2 := by
    intro i x y; rw [h.simple_smul, cosh_dist_refl]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro i j
    by_cases hij : i = j
    · subst hij; simp
    · have := h.two_le i j hij; omega
  · intro i x
    dsimp only
    rw [h.simple_smul, wall_refl, h.self]; ring
  · intro i j x hij
    dsimp only
    rw [h.simple_smul, wall_refl, h.angle i j hij]; ring
  · intro i j; rw [M.symmetric]
  · intro i j k hij hk
    obtain ⟨h1, h2⟩ := angle_bounds (h.two_le i j hij)
    have hs := Real.sin_pos_of_pos_of_lt_pi h1 h2
    refine nonneg_of_mul_nonneg_left ?_ hs
    rw [(cheb_mul_sin _ k).1]
    refine Real.sin_nonneg_of_nonneg_of_le_pi (by positivity) ?_
    have hm : (0 : ℝ) < M i j := by have := h.two_le i j hij; positivity
    calc (k : ℝ) * (Real.pi / M i j) ≤ M i j * (Real.pi / M i j) := by gcongr
      _ = Real.pi := by field_simp
  · intro i x hx
    rw [h.simple_smul]; exact refl_smul_eq _ _ _ hx
  · exact fun i => continuous_wall _
  · intro w
    have hw : w ∈ Subgroup.closure (Set.range M.toCoxeterSystem.simple) := by
      rw [M.toCoxeterSystem.subgroup_closure_range_simple]; trivial
    induction hw using Subgroup.closure_induction with
    | mem _ hs =>
      obtain ⟨i, rfl⟩ := hs
      intro x y
      rw [h.simple_smul, h.simple_smul, dist_smul _ (refl_abs _ _)]
    | one => intro x y; rw [one_smul, one_smul]
    | mul u v _ _ hu hv => intro x y; rw [MulAction.mul_smul, MulAction.mul_smul, hu, hv]
    | inv u _ hu => intro x y; rw [← hu, smul_inv_smul, smul_inv_smul]
  · intro i x y hx hy
    have := hd i x y
    have h1 : Real.cosh (dist x y) ≤ Real.cosh (dist x (M.toCoxeterSystem.simple i • y)) := by
      rw [this]; have := mul_nonneg hx hy; linarith
    rwa [Real.cosh_le_cosh, abs_of_nonneg dist_nonneg, abs_of_nonneg dist_nonneg] at h1
  · intro i x y hx hy
    have := hd i x y
    have h1 : Real.cosh (dist x y) < Real.cosh (dist x (M.toCoxeterSystem.simple i • y)) := by
      rw [this]; have := mul_pos hx hy; linarith
    rwa [Real.cosh_lt_cosh, abs_of_nonneg dist_nonneg, abs_of_nonneg dist_nonneg] at h1

end MathlibExt.UpperHalfPlaneWall
