/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import ToricConicOpt.FusionResonance

/-!
# Content-Block Formalisation: `prop:collision-fusion-bond-gaps`

Conjunction witness packaging compound formation barriers, mirror exit-channel gap symmetry,
vanishing `2 → 2` open-chain Q-values, and the proper 3-edge-colouring stability gaps at `A = 5`
and `A = 8` from `ToricConicOpt.FusionResonance`.
-/

set_option autoImplicit false

namespace QOU.Confinement

open QOU.Optimization.CollisionBarrier
open ToricConicOpt.FusionResonance

/-- **Compound formation thresholds, mirror branching equality, and proper 3-edge-colouring
stability gaps (`prop:collision-fusion-bond-gaps`).** -/
theorem collision_fusion_bond_gaps :
    (∀ {S : Type*} {Adj : S → S → Prop} {h : S → ℕ} {Confined : S → Prop}
       (_hsymm : ∀ x y, Adj x y → Adj y x) {a c : S}
       (hac : ∃ E, Allowed Adj h Confined E a c) (hca : ∃ E, Allowed Adj h Confined E c a),
      h a ≤ h c → gap a c hac = (h c - h a) + gap c a hca) ∧
    (∀ {S : Type*} {Adj : S → S → Prop} {h : S → ℕ} {Confined : S → Prop}
       (σ τ : LandscapeMap Adj h Confined) {c b₁ b₂ : S},
      σ.toFun c = c → σ.toFun b₁ = b₂ → τ.toFun c = c → τ.toFun b₂ = b₁ →
      (h1 : ∃ E, Allowed Adj h Confined E c b₁) →
      (h2 : ∃ E, Allowed Adj h Confined E c b₂) →
      gap c b₁ h1 = gap c b₂ h2) ∧
    (∀ (reac prod : List ℕ), (∀ A ∈ reac, 1 ≤ A) → (∀ A ∈ prod, 1 ≤ A) →
      reac.sum = prod.sum → bondQ nChain reac prod = reac.length - prod.length) ∧
    (∀ (a b c d : ℕ), 1 ≤ a → 1 ≤ b → 1 ≤ c → 1 ≤ d → a + b = c + d →
      bondQ nChain [a, b] [c, d] = 0) ∧
    (∀ A, nTait A = min (A.choose 2) (3 * (A / 2))) ∧
    ([nTait 1, nTait 2, nTait 3, nTait 4, nTait 5, nTait 6, nTait 7, nTait 8, nTait 9,
      nTait 10, nTait 11, nTait 12] = [0, 1, 3, 6, 6, 9, 9, 12, 12, 15, 15, 18]) ∧
    (nTait 5 = nTait 4 + nTait 1 ∧
      nTait 8 = nTait 4 + nTait 4 ∧
      nTait 6 = nTait 4 + nTait 2 + 2 ∧
      nTait 12 = nTait 4 + nTait 4 + nTait 4 ∧
      bondQ nTait [2, 3] [4, 1] = 2 ∧
      bondQ nTait [3, 3] [4, 1, 1] = 0) := by
  refine ⟨?_, ?_, fun reac prod hr hp hA => chainQ_eq reac prod hr hp hA, ?_, nTait_eq_choose,
    nTait_values, ?_⟩
  · intro S Adj h Confined hsymm a c hac hca hle
    exact gap_formation_eq hsymm hac hca hle
  · intro S Adj h Confined σ τ c b₁ b₂ hσc hσb hτc hτb h1 h2
    exact gap_branch_symm σ τ hσc hσb hτc hτb h1 h2
  · intro a b c d ha hb hc hd hA
    exact chainQ_two_two a b c d ha hb hc hd hA
  · exact ⟨tait_five_gap, tait_eight_gap, tait_six, tait_twelve, by decide, by decide⟩

end QOU.Confinement
