import QOU.BraidsAndKnots.NeumannFrames.Transl
import QOU.Transcendental.HyperbolicVolume.Neumann.CompactCusps

/-!
# The group acts on the model `H3` by a free and discrete action

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 exists_kleinian
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume QOU.Core.SlTwoEntries
open Mat2 SLtwo

attribute [local instance] mobiusAction

/-- **The group acts on the model `H3`** by a free and discrete action. -/
theorem exists_kleinian {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) :
    ∃ φ : Γ →* SL2, (∀ γ, toSL2C (φ γ) = γ) ∧ Kleinian φ ∧ (∀ (g : SL2) y, toSL2C g • coordPt y = coordPt (smulH g y)) ∧
      ∀ (γ : Γ) y, γ • coordPt y = coordPt (smulH (φ γ) y) := by
  obtain ⟨φ, hφ⟩ := exists_hom_toSL2C Γ
  have hact : ∀ (g : SL2) y, toSL2C g • coordPt y = coordPt (smulH g y) := fun g y =>
    (mobiusSMul_of_mem (coordPt_mem y)).trans (poincareExt_smulH g y)
  have hactΓ : ∀ (γ : Γ) y, γ • coordPt y = coordPt (smulH (φ γ) y) := fun γ y => by
    rw [← hact, hφ]; rfl
  refine ⟨φ, hφ, ⟨fun γ y e => hfree γ _ (coordPt_mem y) (by rw [hactΓ, e]), fun R => ?_⟩, hact, hactΓ⟩
  refine (finite_smul_mem h ((isCompact_closedBall basePt (max R 0)).image continuous_coordPt) (by
    rintro _ ⟨y, -, rfl⟩; exact coordPt_mem y)).subset fun γ hγ => ?_
  exact ⟨coordPt basePt, mem_image_of_mem _ (mem_closedBall_self (le_max_right _ _)), _, by
    rw [mem_closedBall, dist_comm]; exact le_max_of_le_left hγ, (hactΓ γ _).symm⟩

end QOU.HyperbolicVolume.Neumann
