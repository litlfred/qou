import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.EichlerQMF.HalfIntegralCuspFormEichlerIsHolQMF

/-!
# The Eichler integral is a holomorphic quantum modular form

Archimedean step: T2 mcSpirit_rolen_corollary_1_6_a
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- **McSpirit–Rolen, Corollary 1.6 (a)**, for the concrete notions: at every cusp `-d/c` the
Eichler integral of a cusp form of weight `m + ½` has an asymptotic series, the series is modular
resurgent, its median sum is the Eichler integral, and the Eichler integral is a holomorphic
quantum modular form of weight `2 - k`, for `γ` with `d > 0`. -/
-- Errata (e), (f), (g)
theorem mcSpirit_rolen_corollary_1_6_a (hF : F.VanishesAtCusps) :
    (∀ γ ∈ Gamma0 N, γ.c ≠ 0 → ∃ φ, IsAsymptoticAt F.eichler (-(γ.d / γ.c : ℝ)) φ ∧
      IsModularResurgent φ ∧
        ∀ z ∈ upperHalf, IsMedianSum φ (π / 2) (z + γ.d / γ.c) (F.eichler z)) ∧
    IsHolQMF F.eichler (2 - ((m : ℂ) + 1 / 2)) {γ ∈ Gamma0 N | 0 < γ.d} F.μ :=
  ⟨fun _ hγ hc => ⟨_, F.isAsymptoticAt_series hγ hc,
    F.eichler_modularResurgent hF hγ hc (F.isAsymptoticAt_series hγ hc)⟩, F.eichler_isHolQMF⟩

end QOU.MassTheory.McSpiritRolenModularResurgence
