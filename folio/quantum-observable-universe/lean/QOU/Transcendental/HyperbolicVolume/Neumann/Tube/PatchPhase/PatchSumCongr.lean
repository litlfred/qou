import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.Patch
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.LiftMulRotation
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftInvMul
import QOU.BraidsAndKnots.NeumannFrames.SameFrameInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection.TurnSectionIsOpenComplLink

/-!
# The phase of the section against finitely many patches: `patchSum_congr`

Archimedean step: T3 TurnSection.patchSum_congr
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Filter Topology MeasureTheory

open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C} {S : TurnSection Γ} {ι : Type*} [Fintype ι]

/-- The sum of the squares of the first entries of `g⁻¹ b_k`, with the weights of the patches. -/
noncomputable def TurnSection.patchSum (P : ι → S.Patch) (g : SL2C) (p : Fin 3 → ℝ) : ℂ :=
  ∑ k, ((P k).F p : ℂ) * ((g⁻¹ * (P k).b p) 0 0) ^ 2

theorem TurnSection.patchSum_congr (P : ι → S.Patch) {g g' : SL2C} (h : SameFrame g g') (p : Fin 3 → ℝ) :
    TurnSection.patchSum P g p = TurnSection.patchSum P g' p := by
  refine Finset.sum_congr rfl fun k _ => ?_
  rcases h.inv_mul (Or.inl rfl : SameFrame ((P k).b p) ((P k).b p)) with e | e <;> rw [e]
  simp

end QOU.HyperbolicVolume.Neumann
