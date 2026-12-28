import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.IsReflectionAction
import MathlibExt.HyperbolicReflection.Triangle
import Mathlib.Topology.Compactness.Compact
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TrianglePoint.ExistsBall

/-!
# Hyperbolic triangles in the upper half-plane

Archimedean step: T3 `IsTriangle.isCompact`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane CoxeterChamber

variable {n : Fin 3 → Form} {P : Fin 3 → ℍ} (h : IsTriangle n P)
include h

/-- The triangle is compact. -/
theorem IsTriangle.isCompact : IsCompact (chamber fun i => wall (n i)) := by
  have h1 : IsClosed (chamber fun i => wall (n i)) := by
    rw [chamber, Set.setOf_forall]
    exact isClosed_iInter fun i => isClosed_le continuous_const (continuous_wall _)
  refine Metric.isCompact_of_isClosed_isBounded h1 ?_
  rw [Metric.isBounded_iff_subset_closedBall (P 0)]
  refine ⟨∑ i, Real.cosh (dist (P i) (P 0)), fun z hz => ?_⟩
  rw [Metric.mem_closedBall]
  obtain ⟨t, k1, k2, k3, k4⟩ := h.repr_point z
  have ht : ∀ i, 0 ≤ t i := fun i => by rw [k1]; exact div_nonneg (hz i) (h.pos i).le
  have ht1 : ∀ i, t i ≤ 1 := fun i => by
    have := combine_pos ht P i
    rw [← k2, ← k3, ← k4, disc_eq] at this
    nlinarith [ht i]
  have e : Real.cosh (dist z (P 0)) = ∑ i, t i * Real.cosh (dist (P i) (P 0)) := by
    have e1 := cosh_eq z (P 0)
    rw [k2, k3, k4] at e1
    simp only [Fin.sum_univ_three] at e1 ⊢
    linear_combination e1 / 2 - t 0 * cosh_eq (P 0) (P 0) / 2 - t 1 * cosh_eq (P 1) (P 0) / 2 -
      t 2 * cosh_eq (P 2) (P 0) / 2
  calc dist z (P 0) ≤ Real.sinh (dist z (P 0)) := Real.self_le_sinh_iff.2 dist_nonneg
    _ ≤ Real.cosh (dist z (P 0)) := (Real.sinh_lt_cosh _).le
    _ ≤ _ := by
      rw [e]
      exact Finset.sum_le_sum fun i _ => mul_le_of_le_one_left (Real.cosh_pos _).le (ht1 i)

end MathlibExt.UpperHalfPlaneWall
