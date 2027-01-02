/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.RSCover.ExistsThreePoints

/-!
# A good cover of a compact Riemann surface by chart discs: `exists_small_radius`

One step of `QOU.Transcendental.MathlibExt.Rado.RSCover`.

Archimedean step: T3 `exists_small_radius`
-/

namespace MathlibExt.Rado

open Set Metric Topology Manifold

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- A chart radius at `x` whose closed double lies in the chart's target and avoids the chart
images of the given finitely many other points. -/
theorem exists_small_radius (x : X) (A : Finset X) :
    ∃ r : ℝ, 0 < r ∧ closedBall (chartAt ℂ x x) (2 * r) ⊆ (chartAt ℂ x).target ∧
      ∀ a ∈ A, a ≠ x → a ∈ (chartAt ℂ x).source →
        2 * r < dist (chartAt ℂ x x) (chartAt ℂ x a) := by
  set φ := chartAt ℂ x
  obtain ⟨ε, hε, hball⟩ := isOpen_iff.1 φ.open_target _ (mem_chart_target ℂ x)
  set B : Set X := {a | a ∈ A ∧ a ≠ x ∧ a ∈ φ.source}
  have hBfin : B.Finite := A.finite_toSet.subset fun a ha => ha.1
  have hpos : ∀ a ∈ B, 0 < dist (φ x) (φ a) := by
    intro a ha
    refine dist_pos.2 fun h => ha.2.1 ?_
    exact (φ.injOn ha.2.2 (mem_chart_source ℂ x) h.symm)
  obtain ⟨δ, hδ, hδB⟩ : ∃ δ > 0, ∀ a ∈ B, δ ≤ dist (φ x) (φ a) := by
    rcases B.eq_empty_or_nonempty with hB | hB
    · exact ⟨1, one_pos, by simp [hB]⟩
    · obtain ⟨a₀, ha₀, hmin⟩ := exists_min_image B (fun a => dist (φ x) (φ a)) hBfin hB
      exact ⟨_, hpos a₀ ha₀, hmin⟩
  refine ⟨min (ε / 3) (δ / 3), by positivity, ?_, ?_⟩
  · refine (closedBall_subset_ball ?_).trans hball
    have := min_le_left (ε / 3) (δ / 3); linarith
  · intro a ha hax has
    have := hδB a ⟨ha, hax, has⟩
    have := min_le_right (ε / 3) (δ / 3); linarith

end MathlibExt.Rado
