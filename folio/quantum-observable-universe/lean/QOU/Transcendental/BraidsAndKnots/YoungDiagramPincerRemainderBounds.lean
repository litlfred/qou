/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.

Archimedean step: T3 `tiltLogMoment_zero_m`. The remaining 21 statement(s) of this file are one per module in the `YoungDiagramPincerRemainderBounds/` chain; import `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.KernelPincerLegsOfLeFourteen` for all of them.

-/
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
import QOU.Core.YoungDiagramPincerCertificate
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.IntervalCases

/-!
# Arbitrary-Tilt Mixed Cumulants, Quadratic Taylor Remainder, and Certified `KernelPincerLegs` (`qou-4wl1`)

Transcendental / analytic half (placed inside `QOU/Transcendental/` per `qou-dk7p`) of the
`qou-4wl1` Leg `[A3]` remainder-domination package for the Young-diagram covariance-kernel pincer:

1. **§1 — Exact First & Second Derivatives of `tiltedMean k` at Arbitrary Tilt `θ ∈ ℝ`:**
   Extends `YoungDiagramKernelPincer.hasDerivAt_tiltedMean_zero` from `θ = 0` to every `θ ∈ ℝ`,
   proving `HasDerivAt (tiltedMean k) (tiltedCov k θ) θ` and
   `HasDerivAt (tiltedCov k) (tiltedCumulant3 k θ) θ`, together with the exact centred
   third-cumulant representation
   `tiltedCumulant3 k θ = E_{2+θ}[(ln f - E_{2+θ}[ln f])² (ω₃ - g_k(θ))]`.

2. **§2 — Quadratic Mean-Value Remainder Sandwich & Endpoint Cumulant Reduction for Leg `[A3]`:**
   Proves via `monotoneOn_of_deriv_nonneg` on `Set.Icc 0 1` that if
   `m ≤ tiltedCumulant3 k θ ≤ M` for all `θ ∈ [0, 1]`, then
   `(1 / 2) * m ≤ tiltedMean k 1 - covLnF k ≤ (1 / 2) * M`. Consequently:
   - uniform cumulant bound `|tiltedCumulant3 k θ| ≤ -2 * covLnF k` on `[0, 1]` implies
     `KernelPincerLegs k` (`kernelPincerLegs_of_cumulant3_abs_bound`);
   - positivity plus endpoint dominance `0 ≤ tiltedCumulant3 k θ ≤ tiltedCumulant3 k 0 < -2 * covLnF k`
     on `[0, 1]` (observed across `4 ≤ k ≤ 35`) yields the strict sandwich
     `0 ≤ tiltedMean k 1 - covLnF k` and `|tiltedMean k 1 - covLnF k| < -covLnF k`.

3. **§3 — Unconditional Structural Binary-Log Certificate (`3 ≤ k ≤ 14`, `0 sorry`):**
   Defines a structural-recursion binary floor logarithm `binLogFloor` and uses `Real.log_two_gt_d9`
   to construct a kernel-decidable integer proposition `PincerCertProp Q fuel k`, proving
   unconditionally for all `3 ≤ k ≤ 14`:
   - `covLnF_neg_of_le_fourteen : covLnF k < 0` (strict Leg `[A2]`),
   - `leg_A3_strict_of_le_fourteen : |tiltedMean k 1 - covLnF k| < -(covLnF k)` (strict Leg `[A3]`),
   - `kernelPincerLegs_of_le_fourteen : KernelPincerLegs k` (the first `KernelPincerLegs` theorems
     certified over the real logarithm in Lean).

-- Ref: [sniady2006asymptotics] P. Śniady, Adv. Math. 206 (2006), 321–366.
-- Ref: [ivanov-olshanski2003] V. Ivanov and G. Olshanski, NATO Sci. Ser. II 2001 (arXiv:math/0304010).
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds

open QOU.BraidsAndKnots

open QOU.BraidsAndKnots.YoungDiagramKernel

open QOU.BraidsAndKnots.YoungDiagramTransposeBridge

open QOU.BraidsAndKnots.YoungDiagramKernelPincer

open QOU.BraidsAndKnots.SecondMomentKernelVanishes

open HeckeTemperleyLieb.MixedCumulantTiltBounds


/-! ## §1. Arbitrary-Tilt Mixed-Cumulant Derivatives of `tiltedMean` -/


/-- Unnormalised `m`-th log-dimension moment `Z_m(θ) = ∑_{λ ⊢ k} f^{2+θ} (ln f)^m`. -/
noncomputable def tiltLogMoment (k : ℕ) (θ : ℝ) (m : ℕ) : ℝ :=
  ((partsOf k).map (fun l => tilt θ (sytDim l) * Real.log (sytDim l) ^ m)).sum

/-- Unnormalised `m`-th mixed `(ln f)^m · ω₃` moment `W_m(θ) = ∑_{λ ⊢ k} f^{2+θ} (ln f)^m ω₃(λ)`. -/
noncomputable def tiltLogOmegaMoment (k : ℕ) (θ : ℝ) (m : ℕ) : ℝ :=
  ((partsOf k).map (fun l =>
    tilt θ (sytDim l) * Real.log (sytDim l) ^ m * (omega3 k l : ℝ))).sum

/-- At `m = 0`, `tiltLogMoment k θ 0` is `tiltNorm k θ`. -/
theorem tiltLogMoment_zero_m (k : ℕ) (θ : ℝ) :
    tiltLogMoment k θ 0 = tiltNorm k θ := by
  unfold tiltLogMoment tiltNorm
  refine congrArg List.sum (List.map_congr_left fun l _ => ?_)
  simp

/-! The integer certificate (`binLogFloor`, its power bounds, `factorial_lt_two_pow_sq`,
`sytDim_pow_lt_two_pow`, `log2UpperCoeff`, `covLnUpperNum`, `PincerCertProp` and the evaluated
case `3 ≤ k ≤ 14`) is in `QOU.Core.YoungDiagramPincerCertificate`. -/
export QOU.Core.YoungDiagramPincerCertificate (binLogFloor pow_binLogFloor_le lt_pow_binLogFloor_succ
  factorial_lt_two_pow_sq sytDim_pow_lt_two_pow log2UpperCoeff covLnUpperNum PincerCertProp
  pincerCertProp_eight_of_le_fourteen)

end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
