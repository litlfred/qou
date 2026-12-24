import QOU.Transcendental.MassTheory.IdealGluingDeveloped.ExistsInjOn
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.ContinuousDevSec
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevProjDevSec
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.ContinuousDevProj

/-!
# The developed space of an ideal gluing: `devProj_isLocalHomeomorph`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `devProj_isLocalHomeomorph`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The projection of the developed space to the glued space is a local homeomorphism.** -/
theorem devProj_isLocalHomeomorph {n : ℕ} [NeZero n] {D : PlacedIdealGluing n}
    (hC : D.EdgeConditions) : IsLocalHomeomorph (devProj hC) := by
  have hc := continuous_devProj hC
  choose h hr using hC.connected
  have hq : IsQuotientMap (devProj hC) := by
    refine IsQuotientMap.of_comp (f := fun a : Σ i, ClosedTet D i => devSec (hr a.1) a.2)
      (continuous_sigma fun i => continuous_devSec (hr i)) hc ?_
    rw [show (devProj hC ∘ fun a : Σ i, ClosedTet D i => devSec (hr a.1) a.2) =
      Quot.mk (faceRel D) from funext fun a => devProj_devSec hC (hr a.1) a.2]
    exact isQuotientMap_quot_mk
  have ho : IsOpenMap (devProj hC) := by
    intro V hV
    rw [← hq.isOpen_preimage]
    have : devProj hC ⁻¹' (devProj hC '' V) =
        ⋃ (γ : SL2C) (hγ : Reach D.toGluing D.pair 0 0 γ), devAct hC hγ ⁻¹' V := by
      ext x
      simp only [Set.mem_preimage, Set.mem_image, Set.mem_iUnion]
      constructor
      · rintro ⟨v, hv, e⟩
        obtain ⟨γ, hγ, rfl⟩ := (devProj_eq_iff hC x v).1 e.symm
        exact ⟨γ, hγ, hv⟩
      · rintro ⟨γ, hγ, hv⟩
        exact ⟨_, hv, ((devProj_eq_iff hC x _).2 ⟨γ, hγ, rfl⟩).symm⟩
    rw [this]
    exact isOpen_iUnion fun γ => isOpen_iUnion fun hγ => hV.preimage (continuous_devAct hC hγ)
  refine isLocalHomeomorph_iff_isOpenEmbedding_restrict.mpr fun x => ?_
  obtain ⟨V, hV, hxV, hinj⟩ := exists_injOn_devProj hC x
  exact ⟨V, hV.mem_nhds hxV, .of_continuous_injective_isOpenMap (hc.comp continuous_subtype_val)
    (fun u v huv => Subtype.ext (hinj u.2 v.2 huv)) (ho.comp hV.isOpenMap_subtype_val)⟩

end QOU.Archimedean.IdealPoincareGlobalStep
