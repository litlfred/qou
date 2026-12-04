import QOU.Transcendental.MassTheory.ChainTraceFactorReal
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.Core.FreeEnergyReadingIsSigned

/-!
# The free-energy reading has no energy spectrum: the archimedean step

The algebraic part of this module lives in `QOU.Core.FreeEnergyReadingIsSigned` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters once: no real energy $E$ has $e^{-E}$ equal to the negative eigenvalue $-q^{-1} + d$, because the exponential tower is positive. The block eigenvalues and their signs are algebraic and live in Core.

Archimedean step: T2 no_real_energy_for_minus_block
-/

namespace QOU.Mass.FreeEnergySigned

open QOU.Mass.ChainTraceFactor

/-- **No real energy.** `exp` is positive; the `(1,1)` factor is not. So the
block carries no `E_-`, and the Legendre structure `F = U - TS` is absent. -/
theorem no_real_energy_for_minus_block {q d : ℝ} (hq : 0 < q) (hd : d ≤ 0) :
    ¬ ∃ E : ℝ, Real.exp (-E) = -q⁻¹ + d := by
  rintro ⟨E, hE⟩
  have hpos := Real.exp_pos (-E)
  rw [hE] at hpos
  exact absurd hpos (not_lt.mpr (minusFactor_neg hq hd).le)

end QOU.Mass.FreeEnergySigned
