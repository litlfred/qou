import MathlibExt.StraightDegree.Geometry
import MathlibExt.AffineCoordinates
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Euclidean space as a geometry

Archimedean step: T3 full

A real vector space of dimension `d`, placed at height `1` in `ℝᵈ⁺¹`, is a geometry whose geodesic simplices are the
affine simplices. It is the whole hyperplane, so it fills the hyperplane locally.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Euclidean

open Set Filter Topology MeasureTheory Module MathlibExt.OrderedConeCocycle
  MathlibExt.AffineCoordinates

variable {d : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (b : Basis (Fin d) ℝ E)
  [FiniteDimensional ℝ E]

/-- **Euclidean space as a geometry**: the hyperplane at height `1`. Its geodesic simplices are the
affine simplices. -/
def geom : Geom d E where
  L := lift b
  φ := LinearMap.proj 0
  φ_L _ := rfl
  ind := .of_comp (g := fun w : Fin (d + 1) → ℝ => b.equivFun.symm (Fin.tail w))
    (continuous_pi (Fin.cases continuous_const fun i =>
      (continuous_apply i).comp (LinearMap.continuous_of_finiteDimensional b.equivFun.toLinearMap)))
    ((LinearMap.continuous_of_finiteDimensional b.equivFun.symm.toLinearMap).comp
      (continuous_pi fun i => continuous_apply _)) (by
    convert IsInducing.id (X := E) using 1
    funext x
    exact b.equivFun.symm_apply_apply x)

/-- Euclidean space is the whole hyperplane. -/
theorem full : (geom b).Full := fun _ => ⟨univ, isOpen_univ, mem_univ _, fun w _ hw =>
  ⟨b.equivFun.symm (Fin.tail w), by
    show (Fin.cons 1 (b.equivFun (b.equivFun.symm (Fin.tail w))) : Fin (d + 1) → ℝ) = w
    rw [b.equivFun.apply_symm_apply, ← show w 0 = 1 from hw, Fin.cons_self_tail]⟩⟩

end MathlibExt.StraightDegree.Euclidean
