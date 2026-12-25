import QOU.Transcendental.MassTheory.IdealGluingDeveloped.Atlas

/-!
# The glued space has a hyperbolic structure: `isHyperbolicAtlas_devAtlas`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `isHyperbolicAtlas_devAtlas`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

open QOU.HyperbolicVolume QOU.FluidDynamics

/-- **The charts of the glued space form a hyperbolic structure**, with or without the condition at the
cusps. -/
theorem isHyperbolicAtlas_devAtlas {n : ℕ} [NeZero n] {D : PlacedIdealGluing n}
    (hC : D.EdgeConditions) : IsHyperbolicAtlas (devAtlas hC) := by
  have hπ := devProj_isLocalHomeomorph hC
  have hd := (dev_isLocalHomeomorph D hC).1
  constructor
  · intro x
    obtain ⟨a, rfl⟩ : ∃ a, devProj hC a = x := by
      obtain ⟨⟨i, p⟩, rfl⟩ := Quot.exists_rep x
      obtain ⟨h, hr⟩ := hC.connected i
      exact ⟨_, devProj_devSec hC hr p⟩
    obtain ⟨e₁, h1, e1⟩ := hπ a
    obtain ⟨e₂, h2, e2⟩ := hd a
    refine ⟨(e₁.symm.trans e₂).trans vecHomeo.symm.toOpenPartialHomeomorph, ?_, ?_⟩
    · rintro x ⟨⟨hx1, hx2⟩, -⟩
      refine ⟨e₁.symm x, by rw [e1]; exact e₁.right_inv hx1, ?_⟩
      filter_upwards [e₁.open_source.mem_nhds (e₁.map_target hx1)] with b hb
      change vecHomeo.symm (e₂ (e₁.symm (devProj hC b))) = _
      rw [e1, e2, e₁.left_inv hb]
    · rw [e1]
      refine ⟨⟨e₁.map_source h1, ?_⟩, trivial⟩
      change e₁.symm (e₁ a) ∈ e₂.source
      rw [e₁.left_inv h1]
      exact h2
  · intro e he e' he' x hx hx'
    obtain ⟨a, rfl, ha⟩ := he x hx
    obtain ⟨a', h, ha'⟩ := he' _ hx'
    obtain ⟨γ, hγ, rfl⟩ := (devProj_eq_iff hC a a').1 h.symm
    refine ⟨_, isometry_poincareExt γ, fun z => ⟨vecHomeo.symm (slAct γ⁻¹ (vecHomeo z)), ?_⟩, ?_⟩
    · refine vecHomeo.injective (Subtype.ext ?_)
      simp only [Homeomorph.apply_symm_apply]
      exact poincareExt_apply_inv γ (vecHomeo z).2
    · rw [← hπ.map_nhds_eq a]
      refine Filter.eventually_map.2 ?_
      filter_upwards [ha, (continuous_devAct hC hγ).continuousAt.eventually ha'] with b hb hb'
      rw [← (devProj_eq_iff hC b (devAct hC hγ b)).2 ⟨γ, hγ, rfl⟩] at hb'
      rw [hb', hb]
      refine congrArg vecHomeo.symm (Subtype.ext ?_)
      simp only [Homeomorph.apply_symm_apply]
      obtain ⟨⟨⟨k, z⟩, hz⟩, rfl⟩ := Quotient.exists_rep b
      rfl

end QOU.Archimedean.IdealPoincareGlobalStep
