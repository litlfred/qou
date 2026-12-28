import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.Patch
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.LiftMulRotation
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftInvMul
import QOU.BraidsAndKnots.NeumannFrames.SameFrameInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection.TurnSectionIsOpenComplLink
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.PatchPhase.PatchSumMulRotation

/-!
# The phase of the section against finitely many patches: `patchSum_smul`

Archimedean step: T3 TurnSection.patchSum_smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Filter Topology MeasureTheory

open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C} {S : TurnSection Γ} {ι : Type*} [Fintype ι]

theorem TurnSection.patchSum_smul (P : ι → S.Patch) (γ : Γ) (g : SL2C) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    TurnSection.patchSum P (γ * g) (γ • p) = TurnSection.patchSum P g p := by
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [(P k).F_smul]
  by_cases h : p ∈ (P k).V
  · rw [(P k).b_smul γ p h, mul_inv_rev, mul_assoc, inv_mul_cancel_left]
  · rw [((P k).F_zero p hp h).self_of_nhds]; simp

end QOU.HyperbolicVolume.Neumann
