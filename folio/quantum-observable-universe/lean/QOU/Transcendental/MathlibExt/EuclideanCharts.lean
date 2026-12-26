import Mathlib.Analysis.InnerProductSpace.EuclideanDist
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Geometry.Manifold.ChartedSpace

/-!
# Charts onto a whole Euclidean space

Let `M` be a topological manifold modelled on a finite-dimensional real normed space `H`, in Mathlib's
sense (`ChartedSpace H M`). Every point of `M` has an open neighbourhood homeomorphic to the whole
Euclidean space of dimension `dim H` (`exists_chart_homeo`): inside the image of a chart take a ball,
which is homeomorphic to the whole space. This is the form of the manifold hypothesis used in
`MathlibExt.FundamentalClass` and `MathlibExt.Orientability`, so those results apply to `M`.
-/

set_option autoImplicit false

namespace MathlibExt.EuclideanCharts

open Set Metric Module

/-- **Every point of a manifold has a neighbourhood homeomorphic to a Euclidean space.** -/
theorem exists_chart_homeo (H : Type*) [NormedAddCommGroup H] [NormedSpace ℝ H]
    [FiniteDimensional ℝ H] {M : Type*} [TopologicalSpace M] [ChartedSpace H M] (x : M) :
    ∃ U : Set M, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ EuclideanSpace ℝ (Fin (finrank ℝ H))) := by
  let φ : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin (finrank ℝ H))) :=
    (chartAt H x).trans (toEuclidean (E := H)).toHomeomorph.toOpenPartialHomeomorph
  have hx : x ∈ φ.source := by simp [φ]
  obtain ⟨r, hr, hball⟩ := isOpen_iff.1 φ.open_target (φ x) (φ.map_source hx)
  let b := OpenPartialHomeomorph.univBall (φ x) r
  have hbt : b.target = ball (φ x) r := OpenPartialHomeomorph.univBall_target _ hr
  let ψ := φ.trans b.symm
  have ht : ψ.target = univ := eq_univ_of_forall fun v => by
    have hv : v ∈ b.source := by
      rw [OpenPartialHomeomorph.univBall_source]; trivial
    exact ⟨hv, hball (hbt ▸ b.map_source hv)⟩
  refine ⟨ψ.source, ψ.open_source, ⟨hx, ?_⟩, ⟨ψ.toHomeomorphSourceTarget.trans
    ((Homeomorph.setCongr ht).trans (Homeomorph.Set.univ _))⟩⟩
  change φ x ∈ b.target
  rw [hbt]
  exact mem_ball_self hr

end MathlibExt.EuclideanCharts
