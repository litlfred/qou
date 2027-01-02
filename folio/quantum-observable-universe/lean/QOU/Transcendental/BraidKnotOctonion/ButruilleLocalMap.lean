import MathlibExt.ThreeSymmetricIdentification
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.AlgebraPair

/-!
# Homogeneous nearly Kähler 6-manifolds with the same infinitesimal automorphisms

Let `X` be a homogeneous strict nearly Kähler 6-manifold with a point `x`. In a chart, the
infinitesimal automorphisms of the unit frame at `x` form a Lie algebra of finite dimension, with an
injective map `j` to `ℝ⁶ × End(ℝ⁶)` whose first component is onto (`exists_algebra`). It is a nearly
Kähler pair (`IsAlgebraMap.exists_pair`). If a group acts transitively by automorphisms, its Lie
algebra also has such a map
(`ChartedAction.exists_action_algebra`, `ChartedAction.exists_coord_algebra`).

Let `Y` be a second homogeneous strict nearly Kähler 6-manifold, compact and simply connected. If
the algebras of `X` and `Y` agree up to a homothety of `ℝ⁶`, then `X` is a finite quotient of `Y`
(`isFiniteQuotientOf_of_algebra`): the local homotheties from `Y` to `X` extend to domains of a
uniform size, so they extend to a covering map. By the classification of the nearly Kähler pairs the
algebras agree if the isotropy algebras have the same dimension greater than one
(`isFiniteQuotientOf_of_finrank_eq`), or if both have dimension at most one
(`isFiniteQuotientOf_of_finrank_le_one`). An algebra with isotropy of dimension three has a
subalgebra with isotropy of dimension at most one that still acts transitively
(`exists_subalgebra_of_finrank_three`).

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Theorem 1.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.isFiniteQuotientOf_of_finrank_eq`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Module MathlibExt.InvariantFrames MathlibExt.ThreeSymmetric MathlibExt.LocalAction

/-- **Isotropy of the same dimension greater than one gives a finite quotient**, because the nearly
Kähler pairs are then homothetic. -/
theorem isFiniteQuotientOf_of_finrank_eq {X Y : NKManifold6} [SimplyConnectedSpace Y.M]
    [CompactSpace Y.M] (hX : X.IsHomogeneous) (hY : Y.IsHomogeneous) {o : Y.M} {x : X.M}
    (ho : Y.nk.nablaJ o ≠ 0) (hx : X.nk.nablaJ x ≠ 0) {Γ' Γ : E6 → E6 →L[ℝ] E6 →L[ℝ] E6}
    (G' : Geometry (chartAt E6 o).target (metricAt Y.nk o) (endoAt Y.nk o) Γ')
    (G : Geometry (chartAt E6 x).target (metricAt X.nk x) (endoAt X.nk x) Γ)
    {𝔸 𝔤 L : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸] [FiniteDimensional ℝ 𝔸] [LieRing 𝔤]
    [LieAlgebra ℝ 𝔤] [FiniteDimensional ℝ 𝔤] [LieRing L] [LieAlgebra ℝ L] [FiniteDimensional ℝ L]
    (i : 𝔤 →ₗ[ℝ] 𝔸) (hi : Function.Injective i) (br : ∀ a b, i ⁅a, b⁆ = i a * i b - i b * i a)
    {j' : 𝔤 →ₗ[ℝ] E6 × (E6 →L[ℝ] E6)} (hj' : IsAlgebraMap Y.nk o Γ' j')
    (inj' : Function.Injective j') (sur' : Function.Surjective fun a => (j' a).1)
    {j : L →ₗ[ℝ] E6 × (E6 →L[ℝ] E6)} (hj : IsAlgebraMap X.nk x Γ j) (inj : Function.Injective j)
    (sur : Function.Surjective fun a => (j a).1)
    (hd : 1 < finrank ℝ (LinearMap.ker (projTangent j')))
    (hdd : finrank ℝ (LinearMap.ker (projTangent j')) = finrank ℝ (LinearMap.ker (projTangent j))) :
    IsFiniteQuotientOf X Y := by
  obtain ⟨ι', Λ', h'⟩ := hj'.exists_pair ho G' inj' sur'
  obtain ⟨ι, Λ, h⟩ := hj.exists_pair hx G inj sur
  have h6 : finrank ℝ E6 = 6 := finrank_euclideanSpace_fin
  obtain ⟨φ, U, m, hm, h1, h2, h3⟩ := h'.unique h h6 h6 hd hdd
  refine isFiniteQuotientOf_of_algebra hX hY G' G i hi br hj'
    (j := j ∘ₗ φ.toLinearEquiv.toLinearMap)
    ⟨fun a => hj.mem _, fun a b => ?_⟩ sur' (U := U.toLinearMap) h1 hm (Or.inl rfl) h3
    fun v => (h2 v).trans (one_smul ℝ _).symm
  change j (φ ⁅a, b⁆) = _
  rw [LieEquiv.map_lie, hj.lie]
  rfl

end QOU.Eightfold.ButruilleNK
