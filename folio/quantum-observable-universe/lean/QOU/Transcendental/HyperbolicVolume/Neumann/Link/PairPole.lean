import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PairField
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleOfTurn

/-!
# The poles of the comparison form of two sections

Archimedean step: T3 TurnSection.exists_poleChart
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- **The poles along the curves of the first section.** -/
theorem TurnSection.exists_poleChart [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume) (S S' : TurnSection Γ)
    (hd : Disjoint S.link S'.link) {ψ : ℝ → ℝ} (hψ : ContDiff ℝ 1 ψ) (hodd : ∀ t, ψ (-t) = -ψ t) {k : SL2C} (hk : IsUnitary k)
    {Λ : Set (Fin 3 → ℝ)} (hΛ : ∀ p, p ∈ Λ ↔ p ∈ S.link ∨ p ∈ S'.link) {W : (Fin 3 → ℝ) → Fin 3 → ℂ}
    (hW : ∀ p ∈ upperHalfSpace \ Λ, ∀ β σ, IsLift S.s p β → IsLift S'.s p σ → ∀ᶠ q in 𝓝 p, W q = poleField ψ k β σ q)
    (j : Fin S.r) {G : ℝ → SL2C} (hG : S.IsPath S' j G) (x : ℝ) :
    Nonempty (PoleChart W Λ (fun x => S.E j x • origin) (pathResidue ψ (S.E j) fun x => k * G x) x) := by
  obtain ⟨C⟩ := S.chart j x
  have hC : C.Ψ ![x, 0, 0] = S.E j x • origin := by
    rw [← C.base _ C.mem]
    rcases C.curve x C.mem with e | e
    · rw [e]
    · rw [e, neg_smul_origin]
  have hm : S.E j x • origin ∈ upperHalfSpace \ S'.link :=
    ⟨TurnSection.point_mem _, fun h => Set.disjoint_left.1 hd (S.curve_mem_link j x) h⟩
  obtain ⟨σ, hσ⟩ := S'.lift _ hm
  obtain ⟨O, hO1, hO, hO2⟩ := mem_nhds_iff.1 (hσ.eventually.and ((S'.isOpen_compl_link h).mem_nhds hm))
  have hl : ∀ p ∈ O, IsLift S'.s p σ := fun p hp => (hO1 hp).1
  have hU : ∀ p ∈ O, p ∈ upperHalfSpace \ S'.link := fun p hp => (hO1 hp).2
  refine QOU.HyperbolicVolume.Neumann.exists_poleChart hψ hodd hk C S.base (fun p hp => S.lift p ⟨hp.1, fun h1 => hp.2 ((hΛ p).2 (Or.inl h1))⟩) hO
    (by rw [hC]; exact hO2) (fun p hp => (hΛ p).trans (or_iff_left (hU p hp).2)) (σ := σ)
    (fun a b p hp => ((hl p hp).contDiffAt a b).contDiffWithinAt) (fun p hp => ?_) (fun p hp hp' β hβ => hW p hp' β σ hβ (hl p hp))
    (fun a b => (S.smooth j a b).continuous) (fun a b => (contDiff_mul_left k hG.smooth a b).continuous) fun y hy =>
      ((hG.same y).trans ((hl _ hy).same.self_of_nhds.inv_mul (Or.inl rfl))).mul_left k
  have h1 := S'.base p (hU p hp).1
  rcases (hl p hp).same.self_of_nhds with e | e
  · rwa [e] at h1
  · rwa [e, neg_smul_origin] at h1

end QOU.HyperbolicVolume.Neumann
