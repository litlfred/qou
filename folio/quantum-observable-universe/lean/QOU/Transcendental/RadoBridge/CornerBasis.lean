import QOU.Transcendental.MathlibExt.Rado.Punctured
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.MetricSpace.Pseudo.Pi

/-!
# Near a corner, a face minus its corners is convex

Bean `qou-gu23`, gluing step of the Riemann–Hurwitz bridge over Radó (owner card
2026-12-27).

Every neighbourhood of a corner `e_v` contains a ball `N` about `e_v` such that `N` meets the
face minus its corners in a convex, hence preconnected, set (`corner_nhd_basis`). Inside a
ball of radius at most one the other corners are absent (they lie at distance one), and the
corner `e_v` itself is cut out by the half-space `x v < 1`, since a point of the simplex with
`v`-coordinate one is `e_v` (`eq_vertexVec_of_one_le`). This is the hypothesis
`exists_tendsto_lift` needs at a corner.

Archimedean step: T3 MathlibExt.Rado.corner_nhd_basis

No axiom, no `sorry`.
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set Topology

/-- **Near a corner, a face minus its corners is preconnected.** -/
theorem corner_nhd_basis {V : Type*} [Fintype V] [DecidableEq V] (s : Finset V) (v : V)
    {W : Set (V → ℝ)} (hW : W ∈ 𝓝 (vertexVec v)) :
    ∃ N ∈ 𝓝 (vertexVec v), N ⊆ W ∧ IsPreconnected (N ∩ punctured s) := by
  obtain ⟨r, hr, hrW⟩ := Metric.mem_nhds_iff.1 hW
  set r' := min r 1
  have hr' : 0 < r' := lt_min hr one_pos
  refine ⟨Metric.ball (vertexVec v) r', Metric.ball_mem_nhds _ hr',
    (Metric.ball_subset_ball (min_le_left _ _)).trans hrW, ?_⟩
  have heq : Metric.ball (vertexVec v) r' ∩ punctured s =
      Metric.ball (vertexVec v) r' ∩ (simplex s ∩ {x | x v < 1}) := by
    ext x
    simp only [punctured, mem_inter_iff, mem_diff, mem_image, Finset.mem_coe, mem_setOf_eq,
      not_exists, not_and]
    constructor
    · rintro ⟨hb, hs, hnv⟩
      refine ⟨hb, hs, lt_of_not_ge fun h => ?_⟩
      have hx := eq_vertexVec_of_one_le hs h
      exact hnv v (mem_of_vertexVec_mem_simplex (hx ▸ hs)) hx.symm
    · rintro ⟨hb, hs, hlt⟩
      refine ⟨hb, hs, fun w _ hwx => ?_⟩
      subst hwx
      by_cases hwv : w = v
      · subst hwv; simp [vertexVec] at hlt
      · have h1 : dist (vertexVec w v) (vertexVec v v) ≤ dist (vertexVec w) (vertexVec v) :=
          dist_le_pi_dist _ _ v
        have h2 : dist (vertexVec w) (vertexVec v) < 1 :=
          lt_of_lt_of_le (Metric.mem_ball.1 hb) (min_le_right _ _)
        have h3 : dist (vertexVec w v) (vertexVec v v) = 1 := by
          simp [vertexVec, Pi.single_apply, hwv, Real.dist_eq]
        linarith
  rw [heq]
  refine (Convex.inter (convex_ball _ _) (Convex.inter (convex_convexHull ℝ _) ?_)).isPreconnected
  exact convex_halfSpace_lt (f := fun x : V → ℝ => x v) ⟨fun _ _ => rfl, fun _ _ => rfl⟩ 1

end MathlibExt.Rado
