import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.Patch
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.LiftMulRotation
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftInvMul
import QOU.BraidsAndKnots.NeumannFrames.SameFrameInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection.TurnSectionIsOpenComplLink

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

/-- The sum of the squares of the first entries of `g⁻¹ b_k`, with the weights of the patches. -/
noncomputable def TurnSection.patchSum (P : ι → S.Patch) (g : SL2C) (p : Fin 3 → ℝ) : ℂ :=
  ∑ k, ((P k).F p : ℂ) * ((g⁻¹ * (P k).b p) 0 0) ^ 2

theorem TurnSection.patchSum_congr (P : ι → S.Patch) {g g' : SL2C} (h : SameFrame g g') (p : Fin 3 → ℝ) :
    TurnSection.patchSum P g p = TurnSection.patchSum P g' p := by
  refine Finset.sum_congr rfl fun k _ => ?_
  rcases h.inv_mul (Or.inl rfl : SameFrame ((P k).b p) ((P k).b p)) with e | e <;> rw [e]
  simp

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

theorem TurnSection.patchSum_smul (P : ι → S.Patch) (γ : Γ) (g : SL2C) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    TurnSection.patchSum P (γ * g) (γ • p) = TurnSection.patchSum P g p := by
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [(P k).F_smul]
  by_cases h : p ∈ (P k).V
  · rw [(P k).b_smul γ p h, mul_inv_rev, mul_assoc, inv_mul_cancel_left]
  · rw [((P k).F_zero p hp h).self_of_nhds]; simp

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
