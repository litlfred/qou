/-
# `Real.rpow` and `Real.sqrt` helpers

Moved from `MathlibExt/Core.lean` §4 behind the transcendental boundary (owner ruling 2026-11-27,
bean `qou-dk7p`).  Names and namespace are unchanged.
-/
import QOU.Transcendental.RpowSqrtHelpers.SqrtAddInvGeTwo
import MathlibExt.Core
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!

This file is split into a chain under `RpowSqrtHelpers/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

Archimedean step: T3 q_half_denom
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

/-- The QOU "denominator" `q^(1/2) + q^(-1/2)` equals
    `sqrt q + 1 / sqrt q`. -/
theorem q_half_denom (q : ℝ) (hq : 0 < q) :
    q ^ (1/2 : ℝ) + q ^ (-(1/2 : ℝ)) = Real.sqrt q + 1 / Real.sqrt q := by
  rw [Real.rpow_half_eq_sqrt q, Real.rpow_neg_half_eq q hq]

/-- For `x > 0`, the function `t ↦ t + 1/t` evaluated at
    `t = Real.sqrt x` is non-negative and admits a clean
    cross-multiplication identity:
    `(Real.sqrt x) · ((Real.sqrt x) + 1 / (Real.sqrt x))
       = x + 1`,
    i.e. multiplying the QOU half-denominator by `sqrt x` clears
    the inverse, yielding a closed-form polynomial in `x`. -/
theorem sqrt_mul_half_denom (x : ℝ) (hx : 0 < x) :
    Real.sqrt x * (Real.sqrt x + 1 / Real.sqrt x) = x + 1 := by
  have hsqrt_pos : 0 < Real.sqrt x := Real.sqrt_pos.mpr hx
  have hsqrt_ne : Real.sqrt x ≠ 0 := ne_of_gt hsqrt_pos
  have hsq : Real.sqrt x * Real.sqrt x = x :=
    Real.mul_self_sqrt hx.le
  field_simp
  linarith [hsq]
end QOU.MathlibExt
