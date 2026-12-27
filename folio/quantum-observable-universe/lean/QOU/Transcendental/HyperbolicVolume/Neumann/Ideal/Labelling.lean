import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.ExistsLabels
import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousCoordPt

/-!
# Labelled points for a section and its tube frame

Archimedean step: T1 exists_labelling
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- **Labelled points** for a section and a frame near its singular curves, with an action of the group. -/
structure Labelling {S : TurnSection Γ} (F : S.TubeFrame) (X : Type) [MulAction Γ X] where
  /-- The group in the other model. -/
  ψ : Γ →* SL2
  /-- The labels for the frame near the curves. -/
  L : LabelSystem F.b X
  /-- The labels for the section. -/
  L' : LabelSystem S.s X
  /-- The positions. -/
  e : X → H3
  hψ : ∀ γ, toSL2C (ψ γ) = γ
  pos : ∀ a, coordPt (e a) = L.pos a
  inj : Function.Injective e
  smul : ∀ (γ : Γ) a, e (γ • a) = smulH (ψ γ) (e a)
  pair : LabelSystem.IsPair F ψ L L'
  point : ∀ a, (L.pos a ∈ F.T → L.IsPoint F.T a) ∧ (L.pos a ∉ S.link → L'.IsPoint (upperHalfSpace \ S.link) a)
  dense : ∀ B : Set H3, IsOpen B → B.Nonempty → {a | e a ∈ B}.Infinite

/-- **Labelled points exist**, with linear forms that are independent of countably many given ones. -/
theorem exists_labelling [Countable Γ] (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {D : Set (Fin 3 → ℝ)}
    (h : IsFundamentalDomain Γ D hypVolume) {S : TurnSection Γ} (F : S.TubeFrame) {V : Set (Fin 2 → ℂ)} (hV : V.Countable) (hV0 : (0 : Fin 2 → ℂ) ∉ V)
    (hVg : ∀ (γ : Γ) (v w : Fin 2 → ℂ), w ∈ V → (∀ j, w 0 * (γ : SL2C) 0 j + w 1 * (γ : SL2C) 1 j = v j) → v ∈ V) :
    ∃ (X : Type) (_ : MulAction Γ X) (Q : Labelling F X), ∀ a, ∀ v ∈ V, v 0 * Q.L.x a 1 - v 1 * Q.L.x a 0 ≠ 0 := by
  obtain ⟨X, act, ψ, L, L', -, hXu, hψ, hs, hp, hpair, hpt, hd, hv⟩ := exists_labels hfree h F hV hV0 hVg
  choose e he using fun a : X => exists_coordPt (hXu a.2)
  have hci : Function.Injective coordPt := map_coordPt_vol.1.injective
  refine ⟨X, act, ⟨ψ, L, L', e, hψ, fun a => by rw [he, hp], fun a b h => Subtype.ext (by rw [← he a, ← he b, h]), fun γ a => hci ?_, hpair, fun a => ?_,
    fun B hB hne => ?_⟩, hv⟩
  · rw [he, hs, ← he a]
    show (γ : SL2C) • coordPt (e a) = _
    rw [← hψ]
    exact (mobiusSMul_of_mem (coordPt_mem _)).trans (poincareExt_smulH (ψ γ) _)
  · rw [hp]; exact hpt a
  · have hO : IsOpen (coordPt '' B) := (isOpen_upperHalfSpace.isOpenMap_subtype_val.comp vecHomeo.isOpenMap) B hB
    obtain ⟨y, hy⟩ := hne
    refine (hd (coordPt '' B) hO ⟨_, mem_image_of_mem _ hy⟩ (by rintro _ ⟨z, -, rfl⟩; exact coordPt_mem z)).mono fun a ha => ?_
    obtain ⟨z, hz, h1⟩ := ha
    have : z = e a := hci (h1.trans (he a).symm)
    show e a ∈ B
    rwa [← this]

end QOU.HyperbolicVolume.Neumann
