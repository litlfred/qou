/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.

Archimedean step: T3 `tiltLogMoment_zero_m`. The remaining 21 statement(s) of this file are one per module in the `YoungDiagramPincerRemainderBounds/` chain; import `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds.KernelPincerLegsOfLeFourteen` for all of them.

-/
import BraidKnotOctonion.SecondMomentKernelVanishes
import QOU.Transcendental.BraidKnotOctonion.YoungDiagramKernelPincerReal
import HeckeTemperleyLieb.MixedCumulantTiltBounds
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

/-- Structural-recursion floor of `log₂ x` with fuel `fuel` (pure kernel `iota`-reducible). -/
def binLogFloor : ℕ → ℕ → ℕ
  | 0, _ => 0
  | _ + 1, 0 => 0
  | _ + 1, 1 => 0
  | fuel + 1, x => binLogFloor fuel (x / 2) + 1


/-- Lower power bound: `2 ^ binLogFloor fuel x ≤ x` for every `fuel` and `1 ≤ x`. -/
theorem pow_binLogFloor_le : ∀ (fuel x : ℕ), 1 ≤ x → 2 ^ binLogFloor fuel x ≤ x
  | 0, x, hx => by simp [binLogFloor, hx]
  | fuel + 1, 0, hx => by omega
  | fuel + 1, 1, _ => by simp [binLogFloor]
  | fuel + 1, x + 2, _ => by
      have hdiv : 1 ≤ (x + 2) / 2 := by omega
      have ih := pow_binLogFloor_le fuel ((x + 2) / 2) hdiv
      have hstep : binLogFloor (fuel + 1) (x + 2) = binLogFloor fuel ((x + 2) / 2) + 1 := rfl
      rw [hstep, Nat.pow_succ]
      omega


/-- Upper power bound: `x < 2 ^ (binLogFloor fuel x + 1)` whenever `x < 2 ^ (fuel + 1)`. -/
theorem lt_pow_binLogFloor_succ :
    ∀ (fuel x : ℕ), x < 2 ^ (fuel + 1) → x < 2 ^ (binLogFloor fuel x + 1)
  | 0, x, hx => by simpa [binLogFloor] using hx
  | fuel + 1, 0, _ => by simp [binLogFloor]
  | fuel + 1, 1, _ => by simp [binLogFloor]
  | fuel + 1, x + 2, hx => by
      have hpow : 2 ^ (fuel + 1 + 1) = 2 ^ (fuel + 1) * 2 := Nat.pow_succ 2 (fuel + 1)
      have hdiv_lt : (x + 2) / 2 < 2 ^ (fuel + 1) := by omega
      have ih := lt_pow_binLogFloor_succ fuel ((x + 2) / 2) hdiv_lt
      have hstep : binLogFloor (fuel + 1) (x + 2) = binLogFloor fuel ((x + 2) / 2) + 1 := rfl
      rw [hstep, Nat.pow_succ]
      omega


/-- Elementary factorial upper bound `n! < 2 ^ (n * n + 1)`. -/
theorem factorial_lt_two_pow_sq : ∀ n : ℕ, n.factorial < 2 ^ (n * n + 1)
  | 0 => by decide
  | n + 1 => by
      have ih := factorial_lt_two_pow_sq n
      have hn : n + 1 ≤ 2 ^ (n + 1) := le_of_lt (Nat.lt_two_pow_self)
      have hmul : (n + 1) * n.factorial < 2 ^ (n + 1) * 2 ^ (n * n + 1) :=
        Nat.mul_lt_mul_of_le_of_lt hn ih (Nat.pos_of_ne_zero (by positivity))
      have hexp : (n + 1) + (n * n + 1) ≤ (n + 1) * (n + 1) + 1 := by nlinarith
      have hpow : 2 ^ ((n + 1) + (n * n + 1)) ≤ 2 ^ ((n + 1) * (n + 1) + 1) :=
        Nat.pow_le_pow_right (by decide : 1 ≤ 2) hexp
      rw [← Nat.pow_add] at hmul
      rw [Nat.factorial_succ]
      exact lt_of_lt_of_le hmul hpow


/-- For any `l ∈ partsOf k`, `(sytDim l)^Q < 2 ^ (Q * (k * k + 1) + 1)`. -/
theorem sytDim_pow_lt_two_pow (Q k : ℕ) (l : List ℕ) (hl : l ∈ partsOf k) :
    sytDim l ^ Q < 2 ^ (Q * (k * k + 1) + 1) := by
  obtain ⟨hsum, _, _⟩ := partsOf_facts k l hl
  have hdim_le : sytDim l ≤ k.factorial := by
    unfold sytDim
    rw [hsum]
    exact Nat.div_le_self k.factorial (hookProd l)
  have hlt : sytDim l < 2 ^ (k * k + 1) := lt_of_le_of_lt hdim_le (factorial_lt_two_pow_sq k)
  by_cases hQ0 : Q = 0
  · subst hQ0
    simp
  · have hpow_lt : sytDim l ^ Q < (2 ^ (k * k + 1)) ^ Q :=
      Nat.pow_lt_pow_left hlt hQ0
    rw [← Nat.pow_mul, Nat.mul_comm] at hpow_lt
    exact lt_of_lt_of_le hpow_lt
      (Nat.pow_le_pow_right (by decide : 1 ≤ 2) (Nat.le_succ _))


/-- Branch-signed structural binary-logarithm numerator coefficient at fuel `fuel`. -/
def log2UpperCoeff (Q fuel f : ℕ) (w3 : ℤ) : ℕ :=
  if f ≤ 1 then 0
  else if 0 ≤ w3 then binLogFloor fuel (f ^ Q) + 1
  else binLogFloor fuel (f ^ Q)


/-- Computable integer upper-bound numerator for `Q · k! · covLnF k / ln 2` at fuel `Q * (k * k + 1)`. -/
def covLnUpperNum (Q k : ℕ) : ℤ :=
  let fuel := Q * (k * k + 1)
  ((partsOf k).map (fun l =>
    (sytDim l : ℤ) ^ 2 * omega3 k l
      * (log2UpperCoeff Q fuel (sytDim l) (omega3 k l) : ℤ))).sum


/-- Kernel-decidable pure-`ℤ` proposition certifying both strict pincer legs at resolution `Q`. -/
def PincerCertProp (Q k : ℕ) : Prop :=
  kernelValue k < 0 ∧ covLnUpperNum Q k < 0 ∧
    2 * covLnUpperNum Q k * 6931471803 * cubeSum k <
      kernelValue k * (Q : ℤ) * (k.factorial : ℤ) * 10000000000


/-- Decidability instance for `PincerCertProp Q k` (pure `ℤ` inequality conjunction). -/
instance instDecidablePincerCertProp (Q k : ℕ) : Decidable (PincerCertProp Q k) := by
  unfold PincerCertProp
  infer_instance


set_option maxRecDepth 1000000 in
set_option maxHeartbeats 16000000 in
/-- **Kernel-evaluated `Q = 8` binary-logarithm certificate across `3 ≤ k ≤ 14`.** -/
theorem pincerCertProp_eight_of_le_fourteen (k : ℕ) (hk3 : 3 ≤ k) (hk14 : k ≤ 14) :
    PincerCertProp 8 k := by
  interval_cases k <;> decide



end QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds
