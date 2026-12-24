import QOU.Transcendental.QCalculus.FaddeevQuantumDilogarithm
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic

/-!
# `FaddeevRatioPeriodic`, step 1 of 9: `ratio_shift_b`

Split from `QOU.Transcendental.QCalculus.FaddeevRatioPeriodic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FaddeevRatioPeriodic.lean`.

Archimedean step: T1 ratio_shift_b
-/

namespace QOU.Mathlib.FaddeevRatioPeriodic

open Complex QOU.MathlibExt.FaddeevQuantumDilogarithm

variable {b : ℂ} {Φ Ψ : ℂ → ℂ}

/-! ### 1. The prefactor cancels: `hper` is algebra off the prefactor zeros -/

/-- The ratio of two `FaddeevPhi b` solutions is invariant under the compact
`ib`-shift wherever the shared prefactor is nonzero.

The whole content is that both shift equations carry the SAME prefactor, so it
cancels from the ratio. Note this needs nothing about the zeros of `Φ`: at a
point where `Φ` vanishes both sides are `0`, and `mul_div_mul_left` covers it. -/
theorem ratio_shift_b (hΦ : FaddeevPhi b Φ) (hΨ : FaddeevPhi b Ψ) (z : ℂ)
    (hA : 1 + Complex.exp (2 * (Real.pi : ℂ) * b * z) ≠ 0) :
    Ψ (z - I * (b / 2)) / Φ (z - I * (b / 2))
      = Ψ (z + I * (b / 2)) / Φ (z + I * (b / 2)) := by
  rw [hΦ.shift_b z, hΨ.shift_b z]
  exact mul_div_mul_left _ _ hA

end QOU.Mathlib.FaddeevRatioPeriodic
