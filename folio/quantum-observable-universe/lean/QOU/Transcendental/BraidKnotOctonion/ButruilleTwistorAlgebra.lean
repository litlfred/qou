import BraidKnotOctonion.ButruilleModelHomogeneous
import QOU.Transcendental.BraidKnotOctonion.ButruilleCompact
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.ChartGeometry
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap
import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorAlgebra.ExistsModelAlgebra
import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorSimplyConnected

/-!
# Isotropy of dimension four gives a finite quotient of the twistor space

`Sp(2)` acts on the twistor space `ℂP³ = Sp(2)/U(1)Sp(1)` by automorphisms of its nearly Kähler
structure. Its Lie algebra `lieSp2` maps to the algebra of infinitesimal automorphisms of the unit
frame at the base point (`ChartedAction.exists_coord_algebra`). The map is injective, its projection
to the tangent space is onto, and the isotropy has dimension four (`finrank_isotropy`). So a
homogeneous strict nearly Kähler 6-manifold with isotropy of dimension four is a finite quotient of
the twistor space, by the uniqueness of the nearly Kähler pair of that dimension.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §4.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.isFiniteQuotientOf_modelCP3`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Manifold ContDiff Topology
open Module MathlibExt.InvariantFrames

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-- **Isotropy of dimension four gives a finite quotient of the twistor space.** -/
theorem isFiniteQuotientOf_modelCP3 {X : NKManifold6} (hX : X.IsHomogeneous) {x : X.M}
    (hx : X.nk.nablaJ x ≠ 0) {Γ : E6 → E6 →L[ℝ] E6 →L[ℝ] E6}
    (G : Geometry (chartAt E6 x).target (metricAt X.nk x) (endoAt X.nk x) Γ)
    {L : Type*} [LieRing L] [LieAlgebra ℝ L] [FiniteDimensional ℝ L]
    {j : L →ₗ[ℝ] E6 × (E6 →L[ℝ] E6)} (hj : IsAlgebraMap X.nk x Γ j) (inj : Function.Injective j)
    (sur : Function.Surjective fun a => (j a).1)
    (hd : finrank ℝ (LinearMap.ker (projTangent j)) = 4) : IsFiniteQuotientOf X modelCP3.X := by
  haveI := simplyConnected_modelCP3
  haveI := compactSpace_modelCP3
  obtain ⟨Γ', G'⟩ := exists_chartGeometry modelCP3.X.nk (charted.base : charted.Space)
  obtain ⟨j', h1, inj', sur', d4⟩ := exists_model_algebra G'
  refine isFiniteQuotientOf_of_finrank_eq (Y := modelCP3.X) hX modelCP3.isHomogeneous
    tensorsNK.strict hx G' G
    lieSp2.toSubmodule.subtype Subtype.val_injective (fun a b => rfl) h1 inj' sur' hj inj sur
    (by rw [d4]; norm_num) (d4.trans hd.symm)

end QOU.Eightfold.ButruilleNK.Twistor
