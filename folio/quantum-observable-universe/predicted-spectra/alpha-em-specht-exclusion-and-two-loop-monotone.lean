/-
Copyright (c) 2026 Quantum Observable Universe. All rights reserved.
Licensed under CC BY 4.0.
-/
import QOU.StandardModel.AlphaEmFormBMonotonicityAndTwoLoop

set_option autoImplicit false

/-!
# Sibling Lean Witness for `prop:alpha-em-specht-exclusion-and-two-loop-monotone`

Re-exports the bundled `[CommRing R]` / `ℚ` theorem statement for
[`prop:alpha-em-specht-exclusion-and-two-loop-monotone`](alpha-em-specht-exclusion-and-two-loop-monotone.md)
from [`QOU.StandardModel.AlphaEmFormBMonotonicityAndTwoLoop`](../lean/QOU/StandardModel/AlphaEmFormBMonotonicityAndTwoLoop.lean)
with zero transcendental imports.

-- Ref: [leitner2026] prop:alpha-em-specht-exclusion-and-two-loop-monotone — content block
-/

namespace QOU.StandardModel.AlphaEmSpechtAndTwoLoopBlock

open QOU.StandardModel.AlphaEmSpechtHookExclusion90
open QOU.StandardModel.AlphaEmFormBMonotonicityAndTwoLoop

/-- Bundled witness for `prop:alpha-em-specht-exclusion-and-two-loop-monotone`. -/
theorem prop_alpha_em_specht_exclusion_and_two_loop_monotone
    {R : Type*} [CommRing R] (q : Rˣ) (T0 q2 h μ₁ δ A : R) :
    ((∀ lam : List ℕ, IsPartition 9 lam → spechtDim 9 lam ≠ 90) ∧
      (∀ lam : List ℕ, IsPartition 10 lam →
        (spechtDim 10 lam = 90 ↔ (lam = [6, 4] ∨ lam = [2, 2, 2, 2, 1, 1]))) ∧
      qFactBalU q 10 = qFactBalU q 8 * (qIntBalU q 9 * qIntBalU q 10) ∧
      qIntBalU q 2 * qBigonTenU q = qIntBalU q 9 * qIntBalU q 10) ∧
    (qIntBalU q 9 * qIntBalU q 10 =
        9 * symmChordPow q 1 + 8 * symmChordPow q 3 + 7 * symmChordPow q 5 +
        6 * symmChordPow q 7 + 5 * symmChordPow q 9 + 4 * symmChordPow q 11 +
        3 * symmChordPow q 13 + 2 * symmChordPow q 15 + symmChordPow q 17 ∧
      748 < emTreeLaurentDeriv qBandLo) ∧
    (∀ (q₁ q₂ : ℚˣ) (z0 μ₁q A₁ A₂ : ℚ),
      (110 : ℚ) / 100 ≤ (q₁ : ℚ) → (q₁ : ℚ) < (q₂ : ℚ) → (q₂ : ℚ) ≤ 112 / 100 →
      z0 ≤ 1 → 0 ≤ μ₁q → 3 * μ₁q ≤ 1 → 125 ≤ A₁ → 125 ≤ A₂ →
      formBCleared q₁ z0 μ₁q A₁ = 0 → formBCleared q₂ z0 μ₁q A₂ = 0 → A₁ < A₂) ∧
    (IsAlgebraicTwoLoopBringRoot T0 q2 h μ₁ δ A ↔
      q2 * μ₁ ^ 2 * δ = emClearedCubic T0 (q2 * μ₁) (q2 * μ₁ * h ^ 2) A) :=
  alpha_em_specht_and_two_loop_monotone_package q T0 q2 h μ₁ δ A

end QOU.StandardModel.AlphaEmSpechtAndTwoLoopBlock
