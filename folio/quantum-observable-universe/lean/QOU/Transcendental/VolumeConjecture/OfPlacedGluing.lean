import QOU.Transcendental.HyperbolicVolume.Angled.QuotientVolume
import QOU.Transcendental.MassTheory.IdealGluingQuotient.PlacedFree
import QOU.Transcendental.VolumeConjecture.OfFundamentalDomain

/-!
# A gluing of ideal tetrahedra gives a hyperbolic volume

* `hasHyperbolicVolume_of_placed`: let `D` be a gluing of ideal tetrahedra that satisfies the hypotheses of Poincaré's theorem. A quotient of `ℍ³` by the group of
  its face pairings has a hyperbolic volume.

Archimedean step: T3 `hasHyperbolicVolume_of_placed`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open Set QOU.FluidDynamics QOU.Core.DevelopedTets QOU.HyperbolicVolume.Neumann QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.QuaternionPoincare QOU.Core.MobiusDivisionRing QOU.Core.TetTileGroup
open QOU.Archimedean.PlacedIdealTetHalfSpaces

attribute [local instance] mobiusAction

/-- **The quotient by the group of a gluing of ideal tetrahedra has a hyperbolic volume.** -/
theorem hasHyperbolicVolume_of_placed {X : Type} [TopologicalSpace X] {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions)
    {Γ : Subgroup SL2C} (hΓ : D.pairGroup = Γ) {q : ↥(upperHalf : Set (Fin 3 → ℝ)) → X} (hq : Topology.IsQuotientMap q)
    (orb : ∀ x y, q x = q y ↔ ∃ γ ∈ Γ, poincareExt (γ : SL2C) x.1 = y.1) {v : ℝ} (v0 : 0 ≤ v)
    (hv : quotientVolume Γ = ENNReal.ofReal v) : HasHyperbolicVolume X v := by
  subst hΓ
  haveI : Countable D.pairGroup := by
    have hr : (D.pairGroup : Set SL2C) ⊆ Prod.snd '' {x : Fin n × SL2C | D.Reach 0 x.1 x.2} := fun h hh =>
      ⟨(0, h), (reach_iff_mem_closure hC.wellFormed hC.pair_partner hC.consistent hC.connected 0 h).2 hh, rfl⟩
    exact (((countable_reach 0).image Prod.snd).mono hr).to_subtype
  have hup : ∀ i, D.region i ⊆ upperHalfSpace := fun i x hx => by
    rw [PlacedIdealGluing.region, placedIdealTet_eq_halfSpaces _ (hC.α_pos i) (hC.β_pos i) (hC.γ_pos i) (hC.angle_sum i)] at hx
    exact hx.1
  exact hasHyperbolicVolume_of_isFundamentalDomain (iUnion_subset hup) (placed_fundamental_domain D hC).2
    (fun γ p hp hγ => Subtype.ext (placed_free D hC γ.2 hp ((mobiusSMul_of_mem hp).symm.trans hγ))) hq orb v0 hv

end QOU.HyperbolicVolume
