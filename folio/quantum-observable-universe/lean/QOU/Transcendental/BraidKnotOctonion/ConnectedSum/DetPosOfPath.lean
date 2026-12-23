/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.Carry
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Topology.Instances.Matrix

set_option autoImplicit false

/-!
# An affine motion keeps the orientation

Archimedean step: the determinant along a straight motion of injective affine maps is a continuous
function without zeros, so it keeps its sign (`det_pos_of_path`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AffineMap Module

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

lemma det_ne_zero_of_injective {f : E →ₗ[ℝ] E} (h : Function.Injective f) :
    LinearMap.det f ≠ 0 :=
  (LinearEquiv.isUnit_det' (LinearEquiv.ofInjectiveEndo f h)).ne_zero

/-- **An affine motion keeps the orientation.** -/
lemma det_pos_of_path {g : unitInterval → E →ᵃ[ℝ] E} (g0 : ∀ x, g 0 x = x)
    (cg : ∀ x, Straight fun θ => g θ x) (hg : ∀ θ, Function.Injective (g θ)) (θ : unitInterval) :
    0 < LinearMap.det (g θ).linear := by
  have lin : ∀ θ v, (g θ).linear v = g θ v - g θ 0 := fun θ v => by
    simpa using (g θ).linearMap_vsub v 0
  have cx : ∀ x, Continuous fun θ => g θ x := fun x => by
    obtain ⟨a, v, e⟩ := cg x; rw [funext e]; fun_prop
  let b := finBasis ℝ E
  have hc : Continuous fun θ => LinearMap.det (g θ).linear := by
    have : (fun θ => LinearMap.det (g θ).linear) =
        fun θ => (LinearMap.toMatrix b b (g θ).linear).det :=
      funext fun θ => (LinearMap.det_toMatrix b _).symm
    rw [this]
    refine Continuous.matrix_det (continuous_matrix fun i j => ?_)
    simp only [LinearMap.toMatrix_apply, lin]
    exact (b.coord i).continuous_of_finiteDimensional.comp ((cx _).sub (cx _))
  have h0 : LinearMap.det (g 0).linear = 1 := by
    have : (g 0).linear = LinearMap.id := LinearMap.ext fun v => by rw [lin, g0, g0]; simp
    rw [this, LinearMap.det_id]
  by_contra h
  obtain ⟨θ', h'⟩ := intermediate_value_univ θ 0 hc
    ⟨not_lt.1 h, by simp only [h0]; exact zero_le_one⟩
  exact det_ne_zero_of_injective ((g θ').linear_injective_iff.2 (hg θ')) h'

end QOU.MathlibExt.PL
