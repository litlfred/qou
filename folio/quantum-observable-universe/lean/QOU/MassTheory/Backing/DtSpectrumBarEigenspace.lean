import QOU.Nuclear.FiveTwoDTSpectrumSplit

/-!
# Backing: the bar-eigenspace grading of the `5₂` DT pair (`prop:dt-spectrum-bar-eigenspace`)

Bundles the general facts about the swap involution `τ(a, b) = (b, a)` on `ℤ × ℤ`
(even part fixed, odd part negated, faithful reconstruction `2a = even + odd`,
`2b = even − odd`, every `τ`-symmetric reading blind to the odd part) with their
values on the cited `5₂` pair `(4, 3)` (`(7, 1)`, chiral) and on the amphichiral `4₁`
pair `(3, 3)` (odd part `0`, `τ`-fixed). The input constants `4, 3` are the cited
entries of the `q → 0` Stokes matrices, as in the narrative.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/dt-spectrum-bar-eigenspace.md
-/

namespace QOU.MassTheory.Backing.DtSpectrumBarEigenspace

open QOU.QBeta.FiveTwoDTSpectrumSplit

/-- **`prop:dt-spectrum-bar-eigenspace`.** -/
theorem dt_spectrum_bar_eigenspace :
    -- the grading, for every ordered pair
    (∀ p : Int × Int, barSwap (barSwap p) = p ∧
      barEvenPair (barSwap p) = barEvenPair p ∧
      barOddPair (barSwap p) = - barOddPair p ∧
      2 * p.1 = barEvenPair p + barOddPair p ∧
      2 * p.2 = barEvenPair p - barOddPair p) ∧
    -- the 5₂ pair (4, 3): values, chirality, and scalar blindness
    dtPair52 = (4, 3) ∧
    (barEvenPair dtPair52, barOddPair dtPair52) = (7, 1) ∧
    barSwap dtPair52 ≠ dtPair52 ∧
    (∀ g : Int → Int → Int, (∀ a b, g a b = g b a) →
      g dtPair52.1 dtPair52.2 = g (barSwap dtPair52).1 (barSwap dtPair52).2) ∧
    -- the amphichiral 4₁ pair (3, 3): odd part vanishes, τ-fixed, single constant
    (barOddPair (Splus0_41 0 1, Splus0_41 0 1) = 0 ∧
      barSwap (Splus0_41 0 1, Splus0_41 0 1) = (Splus0_41 0 1, Splus0_41 0 1) ∧
      barEvenPair (Splus0_41 0 1, Splus0_41 0 1) = 2 * 3) := by
  refine ⟨fun p => ⟨barSwap_involutive p, barEvenPair_fixed p, barOddPair_negated p,
      (barGrading_faithful p).1, (barGrading_faithful p).2⟩,
    by decide, dtPair52_grading, dtPair52_chiral,
    fun g hg => (symmetric_scalar_blind_to_chirality g hg).1, by decide, rfl, by decide⟩

end QOU.MassTheory.Backing.DtSpectrumBarEigenspace
