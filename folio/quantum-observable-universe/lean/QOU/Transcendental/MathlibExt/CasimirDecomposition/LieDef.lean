import MathlibExt.EquivariantFormAdjoint
import MathlibExt.EquivariantFormD
import QOU.Transcendental.MathlibExt.EquivariantDecomposition
import QOU.Transcendental.MathlibExt.InfinitesimalEquivariance
import QOU.Transcendental.MathlibExt.SmoothingDerivative

/-!
# Exact and coexact forms with values in an orthogonal representation, step 1 of 14: `lie_def`

The overview is in `QOU.Transcendental.MathlibExt.CasimirDecomposition`.

Archimedean step: T3 `CasimirDecomposition.lie_def`
-/

namespace MathlibExt.CasimirDecomposition

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open Set Function MeasureTheory Filter SmoothVectors EquivariantForms EquivariantDecomposition
  LieCohomology
open scoped Topology InnerProductSpace TensorProduct

variable {A H β : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  [NormedAddCommGroup H] [InnerProductSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)}

/-- The smooth vectors are a representation of the Lie algebra. -/
noncomputable instance lieRingModule : LieRingModule A (smoothVectors π) where
  bracket x v := lieHom π x v
  add_lie x y v := by
    change lieHom π (x + y) v = lieHom π x v + lieHom π y v
    rw [map_add, LinearMap.add_apply]
  lie_add x v w := map_add (lieHom π x) v w
  leibniz_lie x y v := by
    change lieHom π x (lieHom π y v) = lieHom π ⁅x, y⁆ v + lieHom π y (lieHom π x v)
    rw [LieHom.map_lie, LieRing.of_associative_ring_bracket, LinearMap.sub_apply,
      Module.End.mul_apply, Module.End.mul_apply, sub_add_cancel]

instance lieModule : LieModule ℝ A (smoothVectors π) where
  smul_lie c x v := by
    change lieHom π (c • x) v = c • lieHom π x v
    rw [map_smul, LinearMap.smul_apply]
  lie_smul c x v := map_smul (lieHom π x) c v

theorem lie_def (x : A) (v : smoothVectors π) : ⁅x, v⁆ = lieHom π x v := rfl

end MathlibExt.CasimirDecomposition
