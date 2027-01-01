import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.NoMaass.MaassWaveformHalfCoeffEqZero

/-!
# There is no Maass waveform with `s = ½` on `SL₂(ℤ)`

-- Ref: [mcspirit-rolen2025] Corollary 1.6 (b), Type 5 of Theorem 1.5.

The fundamental domain has height at least `√3 / 2`. There the Fourier–Whittaker expansion bounds
`|u|` by `⅔` of its supremum, so `u = 0`.

Archimedean step: T2 mcSpirit_rolen_corollary_1_6_b
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MeasureTheory
open scoped Real

variable (U : MaassWaveformHalf)

/-- **McSpirit–Rolen, Corollary 1.6 (b)**, for the concrete notions. The class of forms is empty,
`MaassWaveformHalf.coeff_eq_zero`, so the clause holds, and says nothing. -/
-- Erratum (b)
theorem mcSpirit_rolen_corollary_1_6_b (U : MaassWaveformHalf) :
    (∃ φ, IsAsymptoticAt U.periodic 0 φ ∧ IsModularResurgent φ ∧
      ∀ z ∈ upperHalf, IsMedianSum φ (π / 2) z (U.periodic z)) ∧
    IsHolQMF U.periodic 1 Set.univ (fun _ => 1) :=
  let ⟨_, hn, h⟩ := U.nontrivial
  absurd (U.coeff_eq_zero hn) h

end QOU.MassTheory.McSpiritRolenModularResurgence
