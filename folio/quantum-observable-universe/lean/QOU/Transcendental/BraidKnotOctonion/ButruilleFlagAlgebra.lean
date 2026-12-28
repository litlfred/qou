import BraidKnotOctonion.ButruilleModelHomogeneous
import QOU.Transcendental.BraidKnotOctonion.ButruilleCompact
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.ChartGeometry
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap
import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra.ExistsModelAlgebra
import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagSimplyConnected

/-!
# Isotropy of dimension two gives a finite quotient of the flag manifold

`SU(3)` acts on the flag manifold `SU(3)/U(1)²` by automorphisms of its nearly Kähler
structure. Its Lie algebra `lieSU3` maps to the algebra of infinitesimal automorphisms of the unit
frame at the base point (`ChartedAction.exists_coord_algebra`). The map is injective, its projection
to the tangent space is onto, and the isotropy has dimension two (`finrank_isotropy`). So a
homogeneous strict nearly Kähler 6-manifold with isotropy of dimension two is a finite quotient of
the flag manifold, by the uniqueness of the nearly Kähler pair of that dimension.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §5.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.isFiniteQuotientOf_modelFlag`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology
open Module MathlibExt.InvariantFrames

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-- **Isotropy of dimension two gives a finite quotient of the flag manifold.** -/
theorem isFiniteQuotientOf_modelFlag {X : NKManifold6} (hX : X.IsHomogeneous) {x : X.M}
    (hx : X.nk.nablaJ x ≠ 0) {Γ : E6 → E6 →L[ℝ] E6 →L[ℝ] E6}
    (G : Geometry (chartAt E6 x).target (metricAt X.nk x) (endoAt X.nk x) Γ)
    {L : Type*} [LieRing L] [LieAlgebra ℝ L] [FiniteDimensional ℝ L]
    {j : L →ₗ[ℝ] E6 × (E6 →L[ℝ] E6)} (hj : IsAlgebraMap X.nk x Γ j) (inj : Function.Injective j)
    (sur : Function.Surjective fun a => (j a).1)
    (hd : finrank ℝ (LinearMap.ker (projTangent j)) = 2) : IsFiniteQuotientOf X modelFlag.X := by
  haveI := simplyConnected_modelFlag
  haveI := compactSpace_modelFlag
  obtain ⟨Γ', G'⟩ := exists_chartGeometry modelFlag.X.nk (charted.base : charted.Space)
  obtain ⟨j', h1, inj', sur', d4⟩ := exists_model_algebra G'
  refine isFiniteQuotientOf_of_finrank_eq (Y := modelFlag.X) hX modelFlag.isHomogeneous
    tensorsNK.strict hx G' G
    lieSU3.toSubmodule.subtype Subtype.val_injective (fun a b => rfl) h1 inj' sur' hj inj sur
    (by rw [d4]; norm_num) (d4.trans hd.symm)

end QOU.Eightfold.ButruilleNK.Flag
