import QOU.EightfoldWay.DressedMassFromSubstrateSplit

/-!
# Backing: dressed-quark mass splitting from the aether split
(`prop:flavor-dressed-mass-from-aether-split`)

Conditional on `ident:flavor-split-aether-mass` (the hypothesis class
`FlavorSplitSubstrateMass`, which carries only the conjectured nucleon split and `q > 1`)
and on the nucleon form of the pair Skein formula (`PairSkeinNucleonSplit`, itself derived
from the pair Skein formula by `pairSkeinNucleonSplit_of_nucleonMassD`): both displays of
the proposition, the second in the factored form `(M_N/3) ħ_q² h_q [2]_q κ⁻¹`.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/flavor-dressed-mass-from-substrate-split.md
-/

namespace QOU.MassTheory.Backing.FlavorDressedMassFromSubstrateSplit

open QOU.FlavorDressing

/-- **`prop:flavor-dressed-mass-from-aether-split`.** -/
theorem flavor_dressed_mass_from_substrate_split
    (F : FlavorDressingFunctor) (m_p m_n q : ℝ)
    [h : FlavorSplitSubstrateMass m_p m_n q]
    (h_skein : PairSkeinNucleonSplit F m_p m_n q) :
    F.μ Flavor.down - F.μ Flavor.up
        = (m_p + m_n) / 2 * ((q - 1) ^ 2 * (1 - q ^ (-4 : ℤ)) / 3 *
            (q * (q ^ 2 + 1) / (q ^ 4 + 1))) ∧
    F.μ Flavor.down - F.μ Flavor.up
        = (m_p + m_n) / 2 / 3 * (1 - q⁻¹) ^ 2 * (q - q⁻¹) * (q + q⁻¹) *
            ((q ^ 4 + 1) / (q * (q ^ 2 + 1)))⁻¹ ∧
    F.μ Flavor.down
        = F.μ Flavor.up + (m_p + m_n) / 2 * aether_split_factor q := by
  obtain ⟨h1, h2⟩ := dressed_mass_from_substrate_split F m_p m_n q h_skein
  have hq0 : q ≠ 0 := (lt_trans one_pos h.q_gt_one).ne'
  refine ⟨h1, ?_, h2⟩
  rw [h1]
  unfold aether_split_factor
  have hu : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  rw [zpow_neg, zpow_ofNat, inv_div, ← inv_pow]
  -- `(q - 1)²(1 - q⁻⁴) - (1 - q⁻¹)²(q² - q⁻²)` is a multiple of `q q⁻¹ - 1`
  linear_combination (m_p + m_n) / 2 / 3 * (q * (q ^ 2 + 1) / (q ^ 4 + 1)) *
    (-q * q⁻¹ ^ 3 - q * q⁻¹ + 2 * q + 2 * q⁻¹ ^ 3 - q⁻¹ ^ 2 - 1) * hu

end QOU.MassTheory.Backing.FlavorDressedMassFromSubstrateSplit
