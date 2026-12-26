import MathlibExt.StraightDegree.Geometry
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# Euclidean space as a geometry

Archimedean step: T3 full

A real vector space `E` of dimension `d`, placed at height `1` in `ℝ × E`, is a geometry whose
geodesic simplices are the affine simplices. It is the whole hyperplane, so it fills the hyperplane
locally. Any volume form `ω` on `ℝ × E` orients it.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Euclidean

open Set Filter Topology MeasureTheory Module MathlibExt.OrderedConeCocycle

variable {d : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  (hr : finrank ℝ E = d) (ω : (ℝ × E) [⋀^Fin (d + 1)]→ₗ[ℝ] ℝ) (hω : ω ≠ 0)

/-- **Euclidean space as a geometry**: the hyperplane at height `1`. Its geodesic simplices are the
affine simplices. -/
def geom : Geom d (ℝ × E) E where
  L x := (1, x)
  φ := LinearMap.fst ℝ ℝ E
  φ_L _ := rfl
  ind := .of_comp (g := Prod.snd) (by fun_prop) continuous_snd IsInducing.id
  rank := by rw [finrank_prod, finrank_self, hr, add_comm]
  ω := ω
  ω_ne := hω

/-- Euclidean space is the whole hyperplane. -/
theorem full : (geom hr ω hω).Full := fun _ =>
  ⟨univ, isOpen_univ, mem_univ _, fun w _ hw => ⟨w.2, Prod.ext (show w.1 = 1 from hw).symm rfl⟩⟩

end MathlibExt.StraightDegree.Euclidean
