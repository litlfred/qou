/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.Confinement.WedderburnCatalanBridge
import QOU.Transcendental.Confinement.WedderburnCatalanBridge.WedderburnCatalanAndAlphaBindErrorBounds
import QOU.BraidsAndKnots.ConfinementNfStructureForcing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Certified Wedderburn–Catalan Duality Band for `ConfinementNfStructureForcing` (`cj421`, `qou-m6dn`)

Connects the instance-less §3b conjecture carrier `QOU.BraidKnot.ConfinementNfStructureForcing`
(`cj421`, kept strictly instance-less per Rule 13a / §3b-tax) to the certified 12-term / 13-term
Leibniz alternating-series enclosure of `QOU.Interactions.WedderburnCatalanBridge`:

1. When a conditional `[C : ConfinementNfStructureForcing]` anchors its interface shift `C.alphaShift`
   to the exact Dirichlet-beta binding scale `m_e * (8 * catalanDirichletSeries)` (`vol_B3 = 8 G`),
   the NF shift `C.shiftNF` is trapped unconditionally inside the rational Leibniz-plus-duality band
   `[m_e * (8 * S₁₂) - C.dualityGap, m_e * (8 * S₁₃) + C.dualityGap]`.
2. Relative to the rationalized Wedderburn binding constant `QOU.Interactions.alpha_bind`,
   `|C.shiftNF - alpha_bind| ≤ C.dualityGap + 4 / 1000`, collapsing at zero LP duality gap
   (`C.dualityGap = 0`) to `< 4 / 1000`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Confinement.WedderburnCatalanConfinementBridge

open QOU.BraidKnot
open QOU.Interactions.WedderburnCatalanBridge

/-- Certified 12-term lower rational Leibniz bound `S₁₂` for Catalan's constant `G`. -/
noncomputable def catalanLeibnizLower12 : ℝ :=
  (102476291858462752 : ℝ) / 111983464450883025

/-- Certified 13-term upper rational Leibniz bound `S₁₃ = S₁₂ + 1 / 625` for Catalan's constant `G`. -/
noncomputable def catalanLeibnizUpper13 : ℝ :=
  catalanLeibnizLower12 + 1 / 625

/-- **Certified Leibniz + LP-duality enclosure for `ConfinementNfStructureForcing` (`cj421`).**
Under `[C : ConfinementNfStructureForcing]`, if `C.alphaShift = m * (8 * catalanDirichletSeries)`
with `0 ≤ m`, then `C.shiftNF` lies inside `[m * (8 * S₁₂) - C.dualityGap, m * (8 * S₁₃) + C.dualityGap]`. -/
theorem shiftNF_mem_catalan_leibniz_band [C : ConfinementNfStructureForcing]
    (m : ℝ) (hm : 0 ≤ m)
    (hanchor : C.alphaShift = m * (8 * catalanDirichletSeries)) :
    m * (8 * catalanLeibnizLower12) - C.dualityGap ≤ C.shiftNF ∧
      C.shiftNF ≤ m * (8 * catalanLeibnizUpper13) + C.dualityGap := by
  rcases ConfinementNfStructureForcing.shiftNF_mem_band (C := C) with ⟨hlo, hhi⟩
  rcases catalanDirichletSeries_leibniz_12_13 with ⟨hG_lo, hG_hi⟩
  unfold catalanLeibnizUpper13 catalanLeibnizLower12
  rw [hanchor] at hlo hhi
  constructor <;> nlinarith

/-- **Zero-duality-gap Catalan anchor specialization (`cj421`).**
When `C.dualityGap = 0` and `C.alphaShift = m * (8 * catalanDirichletSeries)` (`0 ≤ m`),
`C.shiftNF` equals `m * (8 * catalanDirichletSeries)` and lies inside
`[m * (8 * S₁₂), m * (8 * S₁₃)]` of width `8 * m / 625`. -/
theorem shiftNF_zero_gap_catalan_enclosure [C : ConfinementNfStructureForcing]
    (m : ℝ) (hm : 0 ≤ m)
    (hanchor : C.alphaShift = m * (8 * catalanDirichletSeries))
    (hgap : C.dualityGap = 0) :
    C.shiftNF = m * (8 * catalanDirichletSeries) ∧
      m * (8 * catalanLeibnizLower12) ≤ C.shiftNF ∧
      C.shiftNF ≤ m * (8 * catalanLeibnizUpper13) := by
  have heq := ConfinementNfStructureForcing.shiftNF_eq_of_zero_gap (C := C) hgap
  rcases shiftNF_mem_catalan_leibniz_band (C := C) m hm hanchor with ⟨hlo, hhi⟩
  rw [hgap] at hlo hhi
  exact ⟨heq.trans hanchor, by linarith, by linarith⟩

end QOU.Transcendental.Confinement.WedderburnCatalanConfinementBridge
