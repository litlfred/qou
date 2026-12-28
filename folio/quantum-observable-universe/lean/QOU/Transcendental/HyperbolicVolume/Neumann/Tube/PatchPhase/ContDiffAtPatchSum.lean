import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.Patch
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.LiftMulRotation
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftInvMul
import QOU.BraidsAndKnots.NeumannFrames.SameFrameInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection.TurnSectionIsOpenComplLink
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.PatchPhase.PatchSumSmul

/-!
# The phase of the section against finitely many patches: `contDiffAt_patchSum`

Archimedean step: T3 TurnSection.contDiffAt_patchSum
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Filter Topology MeasureTheory

open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C} {S : TurnSection Γ} {ι : Type*} [Fintype ι]

/-- **The sum is smooth** if the frame is smooth. -/
theorem TurnSection.contDiffAt_patchSum (P : ι → S.Patch) {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace)
    (hβ : ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) : ContDiffAt ℝ 2 (fun q => TurnSection.patchSum P (β q) q) p := by
  refine ContDiffAt.sum fun k _ => ?_
  by_cases h : p ∈ (P k).V
  · have h1 := ((IsLift.of_contDiffAt fun i j => (P k).b_smooth i j p h).inv_mul (IsLift.of_contDiffAt hβ)).contDiffAt 0 0
    exact (Complex.ofRealCLM.contDiff.contDiffAt.comp p (((P k).F_smooth p hp).contDiffAt (isOpen_upperHalfSpace.mem_nhds hp))).mul (h1.pow 2)
  · refine (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq ?_
    filter_upwards [(P k).F_zero p hp h] with q hq
    rw [hq]; simp

end QOU.HyperbolicVolume.Neumann
