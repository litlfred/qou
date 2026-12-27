import QOU.BraidsAndKnots.NeumannFrames.Stabilizer
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathLift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleOfTurn
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection
import QOU.BraidsAndKnots.NeumannFrames.SameFrameInvMul

/-!
# `TurnSection.exists_path`

The path in the rotation group that compares the frame along a curve of `S` with the section `S'`.

Archimedean step: T1 TurnSection.exists_path
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C} (S S' : TurnSection Γ)

/-- **The path in the rotation group** that compares the frame along a curve of `S` with the section `S'`. -/
theorem TurnSection.exists_path (hd : Disjoint S.link S'.link) (j : Fin S.r) : ∃ G : ℝ → SL2C, (∀ a b, ContDiff ℝ 2 fun x => G x a b) ∧
    (∀ x, SameFrame (G x) ((S'.s (S.E j x • origin))⁻¹ * S.E j x)) ∧ (∀ x, IsUnitary (G x)) ∧ ∀ x, SameFrame (G (x + 1)) (G x) := by
  have hc := contDiff_smul_origin (S.smooth j)
  have hm : ∀ x, S.E j x • origin ∈ upperHalfSpace \ S'.link := fun x =>
    ⟨TurnSection.point_mem _, fun h => Set.disjoint_left.1 hd (S.curve_mem_link j x) h⟩
  obtain ⟨G, h1, h2⟩ := exists_path_lift (f := fun x => (S'.s (S.E j x • origin))⁻¹ * S.E j x) fun x => by
    obtain ⟨β, hβ⟩ := S'.lift _ (hm x)
    refine ⟨fun y => (β (S.E j y • origin))⁻¹ * S.E j y, fun a b => ?_, ?_⟩
    · have e : ∀ a b, ContDiffAt ℝ 2 (fun y => β (S.E j y • origin) a b) x := fun a b => ContDiffAt.comp (g := fun p => β p a b) x (hβ.contDiffAt a b) hc.contDiffAt
      have h3 : ∀ a b, ContDiffAt ℝ 2 (fun y => (β (S.E j y • origin))⁻¹ a b) x := fun a b => by
        have h4 : ∀ i : Fin 2, i = 0 ∨ i = 1 := by decide
        rcases h4 a with rfl | rfl <;> rcases h4 b with rfl | rfl <;> simp only [inv_entries]
        exacts [e 1 1, (e 0 1).neg, (e 1 0).neg, e 0 0]
      simp only [mul_entry]
      exact ((h3 a 0).mul (S.smooth j 0 b).contDiffAt).add ((h3 a 1).mul (S.smooth j 1 b).contDiffAt)
    · filter_upwards [hc.continuous.continuousAt.eventually hβ.same] with y hy using hy.inv_mul (Or.inl rfl)
  refine ⟨G, h1, fun x => (h2 x).symm, fun x => ?_, fun x => ?_⟩
  · exact (isUnitary_inv_mul (S'.base _ (hm x).1) rfl).of_sameFrame (h2 x).symm
  · refine SameFrame.trans (h2 _).symm (SameFrame.trans ?_ (h2 x))
    show SameFrame ((S'.s (S.E j (x + 1) • origin))⁻¹ * S.E j (x + 1)) _
    have e : S.E j (x + 1) • origin = S.deck j • (S.E j x • origin) := S.point_add_one j x
    rw [e]
    have h3 := (S'.equivariant _ (S.deck_mem j) _ (hm x)).inv_mul (S.closed j x)
    rwa [mul_inv_rev, mul_assoc, inv_mul_cancel_left] at h3

end QOU.HyperbolicVolume.Neumann
