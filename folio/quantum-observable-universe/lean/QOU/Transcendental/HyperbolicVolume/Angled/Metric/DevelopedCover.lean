import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompleteAtlas
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevAtlasIsHyperbolic
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.ConditionsIff
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevDevAct
import QOU.Transcendental.MassTheory.IdealGluingQuotient.IsHyperbolicCoverOfQuotient
import QOU.Transcendental.MassTheory.IdealGluingQuotient.PlacedWandering

/-!
# The developing map of a complete gluing

Under the conditions of Poincaré's theorem the developing map is a homeomorphism to `ℍ³`. Its inverse
followed by the projection of the developed space covers the glued space, and in the charts of the glued
space it is an isometry.

Archimedean step: T3 isCompleteAtlas_devAtlas
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics
open QOU.Core.QuaternionPoincare QOU.Core.TetHolonomy QOU.Core.TetTileGroup QOU.Core.DevelopedTets Topology
open QOU.Archimedean.IdealPoincare.PlacedIdealGluing
open QOU.Core

/-- **The hyperbolic structure of a gluing is complete under the conditions of Poincaré's theorem.** -/
theorem isCompleteAtlas_devAtlas {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.Conditions) :
    IsCompleteAtlas (devAtlas hC.toEdgeConditions) := by
  have hE := hC.toEdgeConditions
  have hreach : ∀ h, IdealGluingCycles.Reach D.toGluing D.pair 0 0 h ↔ h ∈ D.pairGroup := fun h =>
    reach_iff_mem_closure hC.wellFormed hC.pair_partner hC.consistent hC.connected 0 h
  let d : DevSpace D ≃ₜ ↥(upperHalf : Set (Fin 3 → ℝ)) :=
    (dev_isLocalHomeomorph D hE).1.toHomeomorph_of_bijective ((conditions_iff_bijective_dev hE).1 hC)
  have hd : ∀ x, d x = dev D x := fun _ => rfl
  have hsurj : Function.Surjective (devProj hE) := fun x => by
    obtain ⟨⟨i, p⟩, rfl⟩ := Quot.exists_rep x
    obtain ⟨h, hr⟩ := hE.connected i
    exact ⟨_, devProj_devSec hE hr p⟩
  have hπ := devProj_isLocalHomeomorph hE
  have hq : IsQuotientMap (devProj hE ∘ d.symm) :=
    (hπ.isOpenMap.isQuotientMap hπ.continuous hsurj).comp d.symm.isQuotientMap
  have hact : ∀ {γ : SL2C} (hγ : IdealGluingCycles.Reach D.toGluing D.pair 0 0 γ) y,
      devAct hE hγ (d.symm y) = d.symm (slAct γ y) := fun hγ y =>
    d.injective (by rw [Homeomorph.apply_symm_apply, hd, dev_devAct, ← hd, Homeomorph.apply_symm_apply])
  have orb : ∀ x y, (devProj hE ∘ d.symm) x = (devProj hE ∘ d.symm) y ↔
      ∃ γ ∈ D.pairGroup, poincareExt (γ : SL2C) x.1 = y.1 := fun x y => by
    refine (devProj_eq_iff hE _ _).trans ⟨?_, ?_⟩
    · rintro ⟨γ, hγ, h⟩
      rw [hact] at h
      exact ⟨γ, (hreach γ).1 hγ, congrArg Subtype.val (d.symm.injective h)⟩
    · rintro ⟨γ, hγ, h⟩
      exact ⟨γ, (hreach γ).2 hγ, by rw [hact]; exact congrArg _ (Subtype.ext h)⟩
  refine ⟨(devProj hE ∘ d.symm) ∘ vecHomeo,
    isHyperbolicCover_of_quotient D.pairGroup (placed_wandering D hC) hq orb, fun e he y hy => ?_⟩
  obtain ⟨a, ha, h1⟩ := he _ hy
  obtain ⟨γ, hγ, h2⟩ := (devProj_eq_iff hE (d.symm (vecHomeo y)) a).1 ha.symm
  refine ⟨_, isometry_poincareExt γ, ?_⟩
  have hc : Continuous fun z => devAct hE hγ (d.symm (vecHomeo z)) :=
    (continuous_devAct hE hγ).comp (d.symm.continuous.comp vecHomeo.continuous)
  have h3 : ∀ᶠ z in 𝓝 y, e (devProj hE (devAct hE hγ (d.symm (vecHomeo z)))) =
      vecHomeo.symm (dev D (devAct hE hγ (d.symm (vecHomeo z)))) :=
    hc.continuousAt.eventually (by rw [← h2] at h1; exact h1)
  filter_upwards [h3] with z hz
  have h4 : devProj hE (d.symm (vecHomeo z)) = devProj hE (devAct hE hγ (d.symm (vecHomeo z))) :=
    (devProj_eq_iff hE _ _).2 ⟨γ, hγ, rfl⟩
  change e (devProj hE (d.symm (vecHomeo z))) = _
  rw [h4, hz, dev_devAct, ← hd, Homeomorph.apply_symm_apply]
  rfl

end QOU.HyperbolicVolume.Angled
