import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.IsReflectionAction
import MathlibExt.HyperbolicReflection.Triangle
import Mathlib.Topology.Compactness.Compact
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TrianglePoint.CoshEq

/-!
# Hyperbolic triangles in the upper half-plane

Archimedean step: T3 `IsTriangle.exists_ball`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane CoxeterChamber

variable {n : Fin 3 → Form} {P : Fin 3 → ℍ} (h : IsTriangle n P)
include h

/-- The triangle contains a ball. -/
theorem IsTriangle.exists_ball : ∃ (o : ℍ) (ε : ℝ), 0 < ε ∧
    Metric.ball o ε ⊆ {z | ∀ i, 0 < wall (n i) z} := by
  have hopen : IsOpen {z : ℍ | ∀ i, 0 < wall (n i) z} := by
    rw [Set.setOf_forall]
    exact isOpen_iInter_of_finite fun i => isOpen_lt continuous_const (continuous_wall _)
  suffices h2 : ∃ o : ℍ, ∀ i, 0 < wall (n i) o by
    obtain ⟨o, ho⟩ := h2
    obtain ⟨ε, h3, h4⟩ := Metric.isOpen_iff.1 hopen o ho
    exact ⟨o, ε, h3, h4⟩
  have hc : 0 < ∑ i, (1 : ℝ) * qc (P i) :=
    Finset.sum_pos (fun i _ => by rw [one_mul]; exact qc_pos _) Finset.univ_nonempty
  have hd := combine_pos (t := fun _ => 1) (fun _ => zero_le_one) P 0
  rw [one_pow] at hd
  refine ⟨toPoint _ _ _ hc (one_pos.trans_le hd), fun i => ?_⟩
  rw [wall_toPoint]
  refine div_pos ?_ (Real.sqrt_pos.2 (one_pos.trans_le hd))
  have h1 : (n i).u * ∑ i, 1 * qa (P i) - 2 * (n i).v * ∑ i, 1 * qb (P i) +
      (n i).w * ∑ i, 1 * qc (P i) = ∑ j, wall (n i) (P j) := by
    simp only [wall_eq, Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    simp
  rw [h1]
  refine Finset.sum_pos' (fun j _ => ?_) ⟨i, Finset.mem_univ _, h.pos i⟩
  by_cases hij : i = j
  · subst hij; exact (h.pos i).le
  · exact (h.zero i j hij).ge

end MathlibExt.UpperHalfPlaneWall
