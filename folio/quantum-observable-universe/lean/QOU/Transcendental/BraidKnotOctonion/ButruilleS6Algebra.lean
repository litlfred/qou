import BraidKnotOctonion.ButruilleModelHomogeneous
import QOU.Transcendental.BraidKnotOctonion.ButruilleCompact
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.ChartGeometry
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap
import QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra.ExistsModelAlgebra
import QOU.Transcendental.BraidKnotOctonion.ButruilleS6SimplyConnected

/-!
# Isotropy of dimension eight gives a finite quotient of the sphere `S⁶`

`G₂` acts on the unit sphere `S⁶` of `ℝ⁷` by automorphisms of its nearly Kähler
structure. Its Lie algebra `lieG2` maps to the algebra of infinitesimal automorphisms of the unit
frame at the base point (`ChartedAction.exists_coord_algebra`). The map is injective, its projection
to the tangent space is onto, and the isotropy has dimension eight (`exists_model_algebra`). So a
homogeneous strict nearly Kähler 6-manifold with isotropy of dimension eight is a finite quotient of
the sphere `S⁶`, by the uniqueness of the nearly Kähler pair of that dimension.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.isFiniteQuotientOf_modelS6`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped Manifold ContDiff Topology
open Module MathlibExt.InvariantFrames

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-- **Isotropy of dimension eight gives a finite quotient of the sphere `S⁶`.** -/
theorem isFiniteQuotientOf_modelS6 {X : NKManifold6} (hX : X.IsHomogeneous) {x : X.M}
    (hx : X.nk.nablaJ x ≠ 0) {Γ : E6 → E6 →L[ℝ] E6 →L[ℝ] E6}
    (G : Geometry (chartAt E6 x).target (metricAt X.nk x) (endoAt X.nk x) Γ)
    {L : Type*} [LieRing L] [LieAlgebra ℝ L] [FiniteDimensional ℝ L]
    {j : L →ₗ[ℝ] E6 × (E6 →L[ℝ] E6)} (hj : IsAlgebraMap X.nk x Γ j) (inj : Function.Injective j)
    (sur : Function.Surjective fun a => (j a).1)
    (hd : finrank ℝ (LinearMap.ker (projTangent j)) = 8) : IsFiniteQuotientOf X modelS6.X := by
  haveI := simplyConnected_modelS6
  haveI := compactSpace_modelS6
  obtain ⟨Γ', G'⟩ := exists_chartGeometry modelS6.X.nk (charted.base : charted.Space)
  obtain ⟨j', h1, inj', sur', d4⟩ := exists_model_algebra G'
  refine isFiniteQuotientOf_of_finrank_eq (Y := modelS6.X) hX modelS6.isHomogeneous
    tensors.strict hx G' G
    lieG2.toSubmodule.subtype Subtype.val_injective (fun a b => rfl) h1 inj' sur' hj inj sur
    (by rw [d4]; norm_num) (d4.trans hd.symm)

end QOU.Eightfold.ButruilleNK.S6
