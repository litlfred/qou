/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Core.AlphaEmFormBFormCAlgebra
import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal
import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal.UnifiedGaugeFixedPointCubicAndPiFreeRatio

/-!
# Comparison with the QED β-function (2026-12-04 follow-up)

Split out of `AlphaEmFormBFormCExclusive` by the per-theorem strangler (issue #12311).

For one unit-charge Dirac fermion, QED gives `μ d(1/α)/dμ = −2/(3π) − α/(2π²) + O(α²)`. The Form B
zero mode `2/(3π)` is the one-loop coefficient. The Form B one-loop factor `H = (q + q⁻¹)/(8π)` is
not the two-loop coefficient: at `q = 1` it is `1/(4π)`, and `1/(4π) = 1/(2π²)` would force `π = 2`.

The step from `H(1) = 1/(4p)` and `H(1) = 1/(2p²)` to `p = 2` is generic algebra
over the period symbol `p` (`QOU.Core.AlphaEmFormBFormCAlgebra.period_eq_two`: `H · 8p = 2` and
`H · 2p² = 1` force `p = 2`). The archimedean step here is `π ≠ 2` (`Real.pi_gt_three`).
-/

set_option autoImplicit false

namespace QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive

open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Core.AlphaEmFormBFormCAlgebra (period_eq_two)

/-- The Form B one-loop factor at `q = 1` is not the QED two-loop β coefficient `1/(2π²)`. -/
theorem habiroNorm_one_ne_qed_two_loop : habiroNorm 1 ≠ 1 / (2 * Real.pi ^ 2) := by
  intro h
  have hp : Real.pi ≠ 0 := Real.pi_ne_zero
  have h₁ : habiroNorm 1 * (8 * Real.pi) = 2 := by
    unfold habiroNorm
    field_simp
    norm_num
  have h₂ : habiroNorm 1 * (2 * Real.pi ^ 2) = 1 := by
    rw [h]
    field_simp
  have := period_eq_two h₁ h₂
  have h3 := Real.pi_gt_three
  linarith

end QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive
