import Mathlib.Geometry.Manifold.ChartedSpace
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# `MathlibExt.Rado.Cover` — a finite cover of a compact surface by chart discs

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S1.

A compact space modelled on the plane is covered by finitely many open discs, each the preimage
under a chart of a round open disc whose closed double lies inside the chart's target. The double
leaves room to enlarge each disc later (step S2) without leaving the chart.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Metric

/-- The model plane `ℝ²`. -/
abbrev RPlane := EuclideanSpace ℝ (Fin 2)

variable {X : Type*} [TopologicalSpace X] [ChartedSpace RPlane X]

/-- Every point has a chart disc of some radius `r > 0` whose closed double lies in the chart's
target. -/
theorem exists_chart_radius (x : X) :
    ∃ r : ℝ, 0 < r ∧ closedBall (chartAt RPlane x x) (2 * r) ⊆ (chartAt RPlane x).target := by
  obtain ⟨ε, hε, hball⟩ :=
    Metric.isOpen_iff.1 (chartAt RPlane x).open_target _ (mem_chart_target RPlane x)
  refine ⟨ε / 3, by positivity, (closedBall_subset_ball ?_).trans hball⟩
  linarith

/-- The chosen radius at `x`. -/
noncomputable def chartRadius (x : X) : ℝ := (exists_chart_radius x).choose

theorem chartRadius_pos (x : X) : 0 < chartRadius x := (exists_chart_radius x).choose_spec.1

theorem closedBall_two_chartRadius_subset (x : X) :
    closedBall (chartAt RPlane x x) (2 * chartRadius x) ⊆ (chartAt RPlane x).target :=
  (exists_chart_radius x).choose_spec.2

/-- The open chart disc at `x`: points of the chart's source whose image is within
`chartRadius x` of the image of `x`. -/
def chartDisc (x : X) : Set X :=
  (chartAt RPlane x).source ∩ chartAt RPlane x ⁻¹' ball (chartAt RPlane x x) (chartRadius x)

theorem isOpen_chartDisc (x : X) : IsOpen (chartDisc x) :=
  (chartAt RPlane x).isOpen_inter_preimage isOpen_ball

theorem mem_chartDisc_self (x : X) : x ∈ chartDisc x :=
  ⟨mem_chart_source RPlane x, mem_ball_self (chartRadius_pos x)⟩

/-- **S1.** A compact space modelled on the plane is covered by finitely many chart discs. -/
theorem exists_finite_chartDisc_cover [CompactSpace X] :
    ∃ s : Finset X, ⋃ x ∈ s, chartDisc x = univ :=
  CompactSpace.elim_nhds_subcover chartDisc fun x =>
    (isOpen_chartDisc x).mem_nhds (mem_chartDisc_self x)

end MathlibExt.Rado
