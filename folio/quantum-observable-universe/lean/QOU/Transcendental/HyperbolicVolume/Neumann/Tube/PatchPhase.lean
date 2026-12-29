import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.Patch
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.LiftMulRotation
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftInvMul
import QOU.BraidsAndKnots.NeumannFrames.SameFrameInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection.TurnSectionIsOpenComplLink
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.PatchPhase.ContDiffAtPatchSum

/-!
# The phase of the section against finitely many patches

Archimedean step: T3 TurnSection.contDiffAt_patchSum
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Filter Topology MeasureTheory

open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C} {S : TurnSection Γ} {ι : Type*} [Fintype ι]

/-- On the curves the sum for the frame of the curve is the sum of the weights. -/
theorem TurnSection.patchSum_curve (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (P : ι → S.Patch) {g : SL2C} {p : Fin 3 → ℝ}
    (hp : p ∈ S.link) (hg : S.IsCurveFrame p g) (hu : p ∈ upperHalfSpace) : TurnSection.patchSum P g p = ((∑ k, (P k).F p : ℝ) : ℂ) := by
  rw [TurnSection.patchSum, Complex.ofReal_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  by_cases h : p ∈ (P k).V
  · have h1 := hg.sameFrame hfree ((P k).curve p h hp)
    have h2 := SameFrame.inv_mul (g := g) (Or.inl rfl) h1.symm
    rw [inv_mul_cancel] at h2
    rcases h2 with e | e <;> rw [e] <;> simp
  · rw [((P k).F_zero p hu h).self_of_nhds]; simp

end QOU.HyperbolicVolume.Neumann
