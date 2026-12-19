/-
Copyright (c) 2026 litlfred. All rights reserved.

# μ–p residual: Wick-paired lifts of `6` move the slot down

Beans `qou-6gf9`, `qou-2002`, `qou-hebw`. Audit:
`docs/audits/2026-12-11-mu-p-wick-paired-lift.md`.
Probe: `computations/probes/mu_p_wick_paired_lift_probe.py`.
Companion to `QOU/BraidsAndKnots/MuPPositiveDressingNoGo.lean` (2026-12-05).

## Context

In `m_p/m_e = 2·(m_μ/m_e · F_Bor(q) − 6)` the `6` must move **down**, with
no linear term in `w := q + q⁻¹ − 2`, to close the 211 ppb μ–p gap. The
2026-12-05 file proves that a bar-even Laurent lift with non-negative
coefficients can only move it **up**. Signed lifts were left open.

Write `z = v − v⁻¹` (`v² = q`), the Hecke/HOMFLY skein variable, so `w = z²`.
The involution `z ↦ i z` sends `w ↦ −w`: it pairs the real-`q` side
(`w > 0`) with the unitary side (`w < 0`, `q = e^{iθ}`). For a lift `f` with
`f(0) = 6` the **Wick-paired lift** is `S` with `S² = f(w)·f(−w)`. It is even
in `w` by construction, so its linear `w` term vanishes for a structural
reason, independent of any measured value.

Every symmetric quantum integer factors over `w` into linear factors with
positive constants (literature, not formalised here):
`[n]² = ∏_{k=1}^{n-1} (w + 4 sin²(πk/n))`.
So the square of any product of quantum integers is `∏ (cᵢ + w)` with all
`cᵢ > 0`, and its Wick pair is `∏ (cᵢ + w)(cᵢ − w)`.

## What this file proves (sorry-free, any linearly ordered commutative ring)

1. `wickPair_even` — the paired product `∏ (cᵢ + w)(cᵢ − w)` is even in `w`.
2. `wickPair_le` — if `|w| ≤ cᵢ` for every factor, the paired product is at
   most its classical value `∏ cᵢ²`. Human statement: the Wick pair of a
   product of quantum integers lies at or below its `q = 1` value, so a
   Wick-paired lift of `6` can only move the `6` **down**, the direction the
   data needs (contrast `positiveDressing_ge_classical`).
3. `wickPair_lt` — strict when `w ≠ 0`, `|w| < cᵢ` for all factors and there
   is at least one factor.
4. `conway_trefoil_figureEight_pair` — `(1 + w)(1 − w) = 1 − w²`: with
   `∇(3₁)(z) = 1 + z²` and `∇(4₁)(z) = 1 − z² = ∇(3₁)(i z)`, the trefoil and
   the figure-eight are one Wick pair and `6·∇(3₁)·∇(4₁) = 6 − 6w²`.

## Scope

Sign only, **(b)** for the stated class (products of linear factors with
positive constants, paired under `w ↦ −w`). The size test of the natural
candidates is in the audit and is scope (a): none closes the gap. No
measured value enters any proof below.
-/
import Mathlib.Tactic

namespace QOU.BraidKnot.MuPWickPairedLift

open Finset

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- One linear factor paired with its Wick partner: `(c + w)(c − w) = c² − w²`. -/
theorem pair_factor (c w : K) : (c + w) * (c - w) = c ^ 2 - w ^ 2 := by ring

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The Wick-paired product is even in `w`. -/
theorem wickPair_even {ι : Type*} (s : Finset ι) (c : ι → K) (w : K) :
    ∏ i ∈ s, (c i + -w) * (c i - -w) = ∏ i ∈ s, (c i + w) * (c i - w) := by
  refine prod_congr rfl (fun i _ => ?_)
  ring

/-- Each paired factor lies in `[0, c²]` when `|w| ≤ c`. -/
theorem pair_factor_mem {c w : K} (h : |w| ≤ c) :
    0 ≤ (c + w) * (c - w) ∧ (c + w) * (c - w) ≤ c ^ 2 := by
  rw [pair_factor]
  have hw2 : w ^ 2 ≤ c ^ 2 := by
    have h0 : 0 ≤ |w| := abs_nonneg w
    have := pow_le_pow_left₀ h0 h 2
    simpa [sq_abs] using this
  exact ⟨by linarith, by nlinarith [sq_nonneg w]⟩

/-- **Sign theorem.** A Wick-paired product of linear factors with
constants `cᵢ ≥ |w|` is at most its classical value `∏ cᵢ²`. -/
theorem wickPair_le {ι : Type*} (s : Finset ι) (c : ι → K) (w : K)
    (hc : ∀ i ∈ s, |w| ≤ c i) :
    ∏ i ∈ s, (c i + w) * (c i - w) ≤ ∏ i ∈ s, c i ^ 2 :=
  prod_le_prod₀ (fun i hi => (pair_factor_mem (hc i hi)).1)
    (fun i hi => (pair_factor_mem (hc i hi)).2)

/-- Strict version: `w ≠ 0`, `|w| < cᵢ` and at least one factor. -/
theorem wickPair_lt {ι : Type*} (s : Finset ι) (hs : s.Nonempty) (c : ι → K)
    (w : K) (hw : w ≠ 0) (hc : ∀ i ∈ s, |w| < c i) :
    ∏ i ∈ s, (c i + w) * (c i - w) < ∏ i ∈ s, c i ^ 2 := by
  refine Finset.prod_lt_prod_of_nonempty₀ (fun i hi => ?_) (fun i hi => ?_) hs
  · rw [pair_factor]
    have h0 : 0 ≤ |w| := abs_nonneg w
    have := pow_lt_pow_left₀ (hc i hi) h0 (two_ne_zero)
    have : w ^ 2 < c i ^ 2 := by simpa [sq_abs] using this
    linarith
  · rw [pair_factor]
    have : 0 < w ^ 2 := lt_of_le_of_ne (sq_nonneg w) (Ne.symm (pow_ne_zero 2 hw))
    linarith

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The trefoil and the figure-eight are one Wick pair of Conway
polynomials: `(1 + w)(1 − w) = 1 − w²`, no linear term. -/
theorem conway_trefoil_figureEight_pair (w : K) :
    6 * ((1 + w) * (1 - w)) = 6 - 6 * w ^ 2 := by ring

end QOU.BraidKnot.MuPWickPairedLift
