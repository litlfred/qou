import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.EichlerQMF
import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.NoMaass
import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Resurgent

/-!
# McSpirit–Rolen, Corollary 1.6

-- Ref: [mcspirit-rolen2025] E. McSpirit, L. Rolen, *Quantum modular forms and resurgence*,
-- Corollary 1.6, p. 7.

The three clauses together, for the concrete notions `IsModularResurgent` and `IsMedianSum`. The
departures from the printed text are the errata (a) to (g) of `McSpiritRolenModularResurgence`.

Archimedean step: T2 mcSpirit_rolen_corollary_1_6
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex
open scoped Real

/-- **McSpirit–Rolen, Corollary 1.6.** The asymptotic series of
* (a) Eichler integrals of cusp forms of weight `m + ½` on `Γ₀(N)`, at every cusp `-d/c`,
* (b) periodic functions of Maass waveforms with `s = ½` on `SL₂(ℤ)`, at `0`; there are none,
  `MaassWaveformHalf.coeff_eq_zero`,
* (c) the periodic function of `E_{1/2}` without its singular part, at `0`,

are modular resurgent. The median sum of each is the function, which is a holomorphic quantum
modular form.

Cited result: arxiv-2505.00799v2#corollary:1.6 -/
-- Errata (a) to (g)
theorem mcSpirit_rolen_corollary_1_6 :
    (∀ (N m : ℕ) (F : HalfIntegralCuspForm N m), F.VanishesAtCusps →
      (∀ γ ∈ Gamma0 N, γ.c ≠ 0 → ∃ φ, IsAsymptoticAt F.eichler (-(γ.d / γ.c : ℝ)) φ ∧
        IsModularResurgent φ ∧
          ∀ z ∈ upperHalf, IsMedianSum φ (π / 2) (z + γ.d / γ.c) (F.eichler z)) ∧
      IsHolQMF F.eichler (2 - ((m : ℂ) + 1 / 2)) {γ ∈ Gamma0 N | 0 < γ.d} F.μ) ∧
    (∀ U : MaassWaveformHalf,
      (∃ φ, IsAsymptoticAt U.periodic 0 φ ∧ IsModularResurgent φ ∧
        ∀ z ∈ upperHalf, IsMedianSum φ (π / 2) z (U.periodic z)) ∧
      IsHolQMF U.periodic 1 Set.univ (fun _ => 1)) ∧
    (∃ φ, IsAsymptoticAt (fun z => type6 z - type6Singular z) 0 φ ∧ IsModularResurgent φ ∧
      ∀ z ∈ upperHalf, IsMedianSum φ (π / 2) z (type6 z - type6Singular z)) ∧
    IsHolQMF type6 1 Set.univ (fun _ => 1) :=
  ⟨fun _ _ F hF => mcSpirit_rolen_corollary_1_6_a F hF, mcSpirit_rolen_corollary_1_6_b,
    mcSpirit_rolen_corollary_1_6_c⟩

end QOU.MassTheory.McSpiritRolenModularResurgence
