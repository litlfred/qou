import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.ChartGeometry
import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3SimplyConnected
import QOU.Transcendental.BraidKnotOctonion.ButruilleCompact.Product
import BraidKnotOctonion.ButruilleModelHomogeneous
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.MatchSmall
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.MatchTriple
import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra.ExistsModelAlgebra

/-!
# Small isotropy gives a finite quotient of `S³ × S³`

`SU(2) × SU(2)` acts simply transitively on the nearly Kähler manifold `S³ × S³` by left
multiplications. `SU(2)` is the group of the unit quaternions, and its Lie algebra is the algebra of
the left multiplications by the vectors of `ℝ³` (`exists_exp_one`). So the Lie algebra `lieSS` of
the product maps to the algebra of infinitesimal automorphisms of the unit frame at the base point,
and its projection to the tangent space is a bijection (`exists_model_algebra`).

A homogeneous strict nearly Kähler 6-manifold whose isotropy has dimension at most one is a finite
quotient of `S³ × S³`, by the uniqueness of the nearly Kähler pair of that dimension. If the
isotropy has dimension three, the algebra of infinitesimal automorphisms has a subalgebra with
isotropy of dimension at most one whose projection to the tangent space is still onto, and the same
conclusion holds.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §3.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.isFiniteQuotientOf_modelS3S3`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped Manifold ContDiff Topology
open Module MathlibExt.InvariantFrames

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-- **Isotropy of dimension at most one or three gives a finite quotient of `S³ × S³`.** -/
theorem isFiniteQuotientOf_modelS3S3 {t : ℝ} (ht : 3 * t ^ 2 = 1) {X : NKManifold6}
    (hX : X.IsHomogeneous) {x : X.M} (hx : X.nk.nablaJ x ≠ 0) {Γ : E6 → E6 →L[ℝ] E6 →L[ℝ] E6}
    (G : Geometry (chartAt E6 x).target (metricAt X.nk x) (endoAt X.nk x) Γ)
    {L : Type} [LieRing L] [LieAlgebra ℝ L] [FiniteDimensional ℝ L]
    {j : L →ₗ[ℝ] E6 × (E6 →L[ℝ] E6)} (hj : IsAlgebraMap X.nk x Γ j) (inj : Function.Injective j)
    (sur : Function.Surjective fun a => (j a).1)
    (hd : finrank ℝ (LinearMap.ker (projTangent j)) ≤ 1 ∨
      finrank ℝ (LinearMap.ker (projTangent j)) = 3) :
    IsFiniteQuotientOf X (modelS3S3 ht).X := by
  haveI := simplyConnected_modelS3S3 ht
  haveI := compactSpace_modelS3S3 ht
  obtain ⟨Γ', G'⟩ := exists_chartGeometry (modelS3S3 ht).X.nk (charted.base : charted.Space)
  obtain ⟨j', h1, inj', sur'⟩ := exists_model_algebra (invariantNK ht).isNKMap G'
  rcases hd with hd | hd
  · exact isFiniteQuotientOf_of_finrank_le_one (Y := (modelS3S3 ht).X) (𝔸 := EndQQ) (𝔤 := lieSS) hX
      (modelS3S3 ht).isHomogeneous (invariantNK ht).strict hx G' G
      lieSS.toSubmodule.subtype Subtype.val_injective (fun a b => rfl) h1 inj' sur' hj inj sur hd
  · obtain ⟨L', j₂, k1, k2, k3, k4⟩ := exists_subalgebra_of_finrank_three hx G hj inj sur hd
    exact isFiniteQuotientOf_of_finrank_le_one (Y := (modelS3S3 ht).X) (𝔸 := EndQQ) (𝔤 := lieSS) hX
      (modelS3S3 ht).isHomogeneous (invariantNK ht).strict hx G' G
      lieSS.toSubmodule.subtype Subtype.val_injective (fun a b => rfl) h1 inj' sur' k1 k2 k3 k4

end QOU.Eightfold.ButruilleNK.SU2
