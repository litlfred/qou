import QOU.StandardModel.Particles.Words

set_option autoImplicit false

/-!
# The muon word does not close to the figure-eight knot (bean `qou-694w`)

The CAL-2 relation `m_μ/m_e = Vol(4₁)/ℏ_q²` — the factor `Vol(4₁)` of the default proton pin
`m_p/m_e = 2·(Vol(4₁)/ℏ_q²)·F_Bor(q) − 12` — names the figure-eight knot `4₁`. The ruled muon
word is `σ₀⁴σ₁⁻¹ ∈ B₃` (`QOU.StandardModel.Particles.muonWord`, owner 2026-11-28), whose closure is
the torus link `T(2,4)`. This file proves the two closures are different links: the muon closes
to **two** components, the figure-eight word `(σ₀σ₁⁻¹)²` closes to **one**.

So the volume in the CAL-2 relation is not the volume of the muon's own closure. (That
`T(2,4)` is a torus link, hence Seifert-fibred with hyperbolic volume `0`, is cited, not proved
here.) No measured value enters this file; the statement is about words, not about `q`.

-- Ref: [kassel2008] Kassel & Turaev, Braid Groups, GTM 247, §2.2 (closure components are the
--      cycles of the braid permutation).
-- Ref: [livingston-moore-knotinfo] KnotInfo, 4_1: braid notation {1,-2,1,-2}, i.e. (σ₁σ₂⁻¹)².
-/

namespace QOU.MassTheory.MuonWordFigureEightMismatch

open QOU.BraidKnot QOU.Knot.BraidClosure QOU.StandardModel.Particles

/-- The figure-eight word `(σ₀σ₁⁻¹)² ∈ B₃`, i.e. `V²` for the chiral vertex `V = σ₀σ₁⁻¹`. -/
def figureEightWord : BraidWord 3 := [⟨0, true⟩, ⟨1, false⟩, ⟨0, true⟩, ⟨1, false⟩]

/-- The closure permutation of `(σ₀σ₁⁻¹)²` moves all three strands. -/
theorem figureEight_support_card : (closurePerm figureEightWord).support.card = 3 := by
  decide

/-- **The figure-eight word closes to a knot** (one component). -/
theorem components_figureEight : components figureEightWord = 1 := by
  have h3 : (closurePerm figureEightWord).IsThreeCycle :=
    card_support_eq_three_iff.mp figureEight_support_card
  simp [components, h3.cycleType, figureEight_support_card]

/-- **The muon word closes to a two-component link.** -/
theorem components_muon : components muonWord = 2 :=
  components_chargedLepton 1

/-- **Mismatch.** The muon's closure and the figure-eight knot have different component counts,
so they are different links: the `Vol(4₁)` of the CAL-2 relation is not the muon closure's. -/
theorem muon_closure_ne_figureEight :
    components muonWord ≠ components figureEightWord := by
  rw [components_muon, components_figureEight]; decide

end QOU.MassTheory.MuonWordFigureEightMismatch

#print axioms QOU.MassTheory.MuonWordFigureEightMismatch.components_figureEight
#print axioms QOU.MassTheory.MuonWordFigureEightMismatch.muon_closure_ne_figureEight
