import QOU.Transcendental.HyperbolicVolume.Angled.CriticalComplete
import QOU.Transcendental.HyperbolicVolume.Angled.QuotientVolume
import QOU.Transcendental.MassTheory.IdealGluingQuotient.ExistsQuotientMapGluedTets
import QOU.Transcendental.MassTheory.IdealGluingQuotient.PlacedWandering
import QOU.Transcendental.MassTheory.IdealTetSimplex.GluedTetsHomeomorph

/-!
# The volume at a critical point is the volume of the manifold

Archimedean step: T3 exists_quotient_of_isCritical

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Theorem 1.2.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare
open QOU.Core.SimplexGluing QOU.Core.QuaternionPoincare QOU.Archimedean.IdealPoincareGlobalStep
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

/-- **The manifold of a critical point.** At a critical point `p` of the volume, the glued
tetrahedra without their vertices are the quotient `ℍ³/Γ` by a group `Γ ⊆ SL₂(ℂ)` of isometries,
every point of `ℍ³` has a neighbourhood that no element of `Γ` other than `1` moves to a set
meeting it, and the volume of `ℍ³/Γ` is the volume of `p`. -/
theorem exists_quotient_of_isCritical {n : ℕ} [NeZero n] {G : Gluing n} (h : G.WellFormed)
    (hc : ∀ i j : Fin n, Relation.ReflTransGen (fun a b => ∃ k, (G.partner a k).1 = b) i j)
    (hr : NoReversedEdge G) {p : Fin n × Fin 3 → ℝ} (hp : IsAngled G Real.pi p)
    (hcrit : IsCritical G p) :
    ∃ (Γ : Subgroup SL2C)
      (q : ↥(upperHalf : Set (Fin 3 → ℝ)) → Glue.Space (Glue.ofGluing G) ℝ 2),
      Topology.IsQuotientMap q ∧
      (∀ x y, q x = q y ↔ ∃ γ ∈ Γ, poincareExt (γ : SL2C) x.1 = y.1) ∧
      (∀ x ∈ (upperHalf : Set (Fin 3 → ℝ)), ∃ U : Set (Fin 3 → ℝ), IsOpen U ∧ x ∈ U ∧
        ∀ γ ∈ Γ, γ ≠ 1 → ∀ y ∈ U, y ∈ upperHalf → poincareExt (γ : SL2C) y ∉ U) ∧
      quotientVolume Γ = ENNReal.ofReal (volume p) := by
  obtain ⟨D, rfl, rfl, hC⟩ := (isCritical_iff_complete h hc hr hp).1 hcrit
  obtain ⟨q, hq, orb, -⟩ := exists_quotientMap_gluedTets D hC
  obtain ⟨e, -⟩ := gluedTets_homeomorph D hC
  exact ⟨D.pairGroup, e.symm ∘ q, e.symm.isQuotientMap.comp hq,
    fun x y => e.symm.injective.eq_iff.trans (orb x y), placed_wandering D hC,
    quotientVolume_eq_volume D hC⟩

end QOU.HyperbolicVolume.Angled
