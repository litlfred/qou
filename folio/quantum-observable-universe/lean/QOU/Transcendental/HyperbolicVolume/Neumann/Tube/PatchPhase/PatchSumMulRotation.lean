import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.Patch
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.LiftMulRotation
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftInvMul
import QOU.BraidsAndKnots.NeumannFrames.SameFrameInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection.TurnSectionIsOpenComplLink
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.PatchPhase.PatchSumCongr

/-!
# The phase of the section against finitely many patches: `patchSum_mul_rotation`

Archimedean step: T3 TurnSection.patchSum_mul_rotation
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Filter Topology MeasureTheory

open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C} {S : TurnSection Γ} {ι : Type*} [Fintype ι]

theorem TurnSection.patchSum_mul_rotation (P : ι → S.Patch) (g : SL2C) (u : Circle) (p : Fin 3 → ℝ) :
    TurnSection.patchSum P (g * rotation u) p = star (u : ℂ) ^ 2 * TurnSection.patchSum P g p := by
  simp only [TurnSection.patchSum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  have h : ((g * rotation u)⁻¹ * (P k).b p) 0 0 = star (u : ℂ) * (g⁻¹ * (P k).b p) 0 0 := by
    obtain ⟨a, b, c, d⟩ := rotation_entries u
    obtain ⟨a', b', -, -⟩ := inv_entries (rotation u)
    rw [mul_inv_rev, mul_assoc, mul_entry (rotation u)⁻¹, a', b', b, d]
    ring
  rw [h]; ring

end QOU.HyperbolicVolume.Neumann
