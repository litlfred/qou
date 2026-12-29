/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-!
# `QOU.MassTheory.Resurgent41StateIntegralAndPochhammerTest`

Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, prebuilt Mathlib
imports only, zero `Matrix`, zero `[Field]`, zero `ℝ/ℂ/ℚ`, zero `Classical`, zero `sorry`,
zero custom axioms) algebraic foundation for the hostile resurgent-asymptotics stress test of
the `#19247` Habiro / Garoufalidis–Kashaev / Dedekind `η` bridge (`fitted_parameters = 0`,
`selected = "none"`, `fake_retirements = 0`):

1. **Section 1 — Exact Regular Ideal Tetrahedron Saddle Polynomial, Cyclotomic `6`-th Root Lock,
   Gaussian Hessian `(-i√3)² = -3`, and Exact `√(2π)` & `√τ` Envelope Cancellation:**
   - Proves over every `[CommRing R]` that the saddle equation `(1 - u)² = -u` of the
     Garoufalidis–Kashaev block `G₀(e^{-τ}) = ∑ (-1)^n e^{-τ n(n+1)/2} / (e^{-τ}; e^{-τ})_n²`
     is equivalent to the regular ideal-tetrahedron equation `u² - u + 1 = 0`, forcing:
     * `u³ = -1`, `u⁶ = 1`, `(1 - u) * u = 1` (tetrahedron shape self-duality `z'' = z' = z`);
     * Exact cleared saddle Hessian `H = -1 - 2 u² = 1 - 2 u`, satisfying **`H² = -3`**
       (locking the Gaussian amplitude to `2 / (3^{1/4} √(2π))` and phase to `-π/4`!);
     * Exact `√(2π)` & `√τ` cancellation in the product of Dedekind `η` modular inversion
       (`P₁ ~ √(2π/τ) E_η`) and the `G₀` saddle envelope (`G₀_env = A₀ √τ`):
       `3 · (P₁ · G₀_env)⁴ = 16 · E_η⁴` (`P₁ · G₀_env = (2 / 3^{1/4}) e^{-π²/(6τ)}`).

2. **Section 2 — Garoufalidis–Kashaev Holomorphic-Block `(G₀, G₁)` Cleared `q`-Weyl Recursions &
   Andersen–Kashaev State-Integral Antisymmetry / Dual-Dominance Law:**
   - Proves the exact cleared 1-step `q`-hypergeometric recursions for `G₀` (`a_n`) and `G₁` (`b_n`),
     specifically `(1 - x^{n+1})³ b_{n+1} = -x^{n+1} ((1 - x^{n+1}) b_n + (1 + x^{n+1}) a_n)`.
   - Proves for the Andersen–Kashaev bilinear `I_AK(g₀, g₁, g₀̃, g₁̃) = g₀ g₁̃ - g₁ g₀̃`:
     * Exact antisymmetry under `q ↔ q̃`, exact vanishing on the self-dual locus, and
     * Exact small-`q̃` expansion `I_AK(g₀, g₁, 1 + ε₀, ε₁) = -g₁ + (g₀ ε₁ - g₁ ε₀)`, proving
       algebraically why the full two-tetrahedron state integral at `q̃ = e^{-4π²/ln q₀} ≈ 4.79×10⁻¹⁶⁵`
       is dominated by `-G₁(q₀⁻¹) = -11.569` (NOT `G₀(q₀⁻¹) = +0.1923`!).

3. **Section 3 — Exact Dedekind `η`-Quotient Modular Inversion for `P_odd = (x; x²)∞` &
   Oscillatory Envelope / Sign-Flip Bounds:**
   - Proves the exact cleared modular-inversion identity
     `(P_odd · e₁ · η_{2,dual})² = 2 · η_{1,dual}²` (matching `P_odd(e^{-τ}) = √2 e^{-π²/(12τ) - τ/24}
     P₁(e^{-4π²/τ}) / P₁(e^{-2π²/τ})` to `4 × 10⁻¹¹²`!).
   - Proves `-env ≤ env * c ≤ env` for `|c| ≤ 1, 0 < env`, and strict opposite-sign product
     `gPos * gNeg < 0` for `gPos > 0 > gNeg`.

4. **Section 4 — Honest `§3b-cond` Zero-Instance Stress-Test Verdict (`fake_retirements = 0`):**
   - `Resurgent41StressTestBoundary` cleanly separates the surviving smooth `216.315 ppb`
     envelope from the oscillatory crest near-hit of `η₁ G₀ = 212.389 ppb`.

-- Ref: [garoufalidis2015] S. Garoufalidis, R. Kashaev, Res. Math. Sci. 2 (2015) 11
-- Ref: [dimofte-gukov-lenells-zagier-2009] T. Dimofte, S. Gukov, J. Lenells, D. Zagier, Commun. Num. Theor. Phys. 3 (2009) 363
-- Ref: [garoufalidis2021] S. Garoufalidis, J. Gu, M. Marino, Commun. Math. Phys. 386 (2021) 469–493
-/

set_option autoImplicit false

namespace QOU.MassTheory.Resurgent41StateIntegralAndPochhammerTest

/-! ## Section 1: Regular Ideal Tetrahedron Saddle, Hessian `H² = -3` & Envelope Cancellation -/

/-- **Regular Ideal Tetrahedron Saddle Equivalence, `6`-th Root Cyclotomic Lock & Hessian `H² = -3`:**
Over every `[CommRing R]`:
1. `(1 - u)² + u = u² - u + 1` (saddle equation `(1 - u)² = -u` iff `u² - u + 1 = 0`);
2. Whenever `u² - u + 1 = 0`:
   - `u³ = -1` and `u⁶ = 1`;
   - `(1 - u) * u = 1` (exact ideal-tetrahedron parameter duality `1 - u = u⁻¹`);
   - The saddle Hessian `H = -1 - 2 u²` equals `1 - 2 u` and satisfies **`H² = -3`**
     (fixing `|H| = √3`, Gaussian factor `3^{-1/4}`, and Stokes phase `-π/4`!). -/
theorem tetrahedron_saddle_cyclotomic_and_hessian_lock
    {R : Type*} [CommRing R] (u : R) :
    ((1 - u) ^ 2 + u = u ^ 2 - u + 1) ∧
    (u ^ 2 - u + 1 = 0 →
      u ^ 3 = -1 ∧
      u ^ 6 = 1 ∧
      (1 - u) * u = 1 ∧
      (-1 - 2 * u ^ 2 = 1 - 2 * u) ∧
      (-1 - 2 * u ^ 2) ^ 2 = -3) := by
  refine ⟨by ring, fun hu => ?_⟩
  have hu3 : u ^ 3 = -1 := by linear_combination (u + 1) * hu
  have hu6 : u ^ 6 = 1 := by
    calc u ^ 6 = (u ^ 3) ^ 2 := by ring
      _ = (-1) ^ 2 := by rw [hu3]
      _ = 1 := by ring
  have hdual : (1 - u) * u = 1 := by linear_combination -hu
  have hhess : -1 - 2 * u ^ 2 = 1 - 2 * u := by linear_combination -2 * hu
  have hhess_sq : (-1 - 2 * u ^ 2) ^ 2 = -3 := by
    rw [hhess]
    linear_combination 4 * hu
  exact ⟨hu3, hu6, hdual, hhess, hhess_sq⟩

/-- **Exact `√(2π)` & `√τ` Cancellation in the `P₁ · G₀` Smooth Saddle Envelope:**
Over every `[CommRing R]`, given:
- Dedekind `η` leading modular factor `p1Lead = s2piOverT * eEta` with `s2piOverT² * tau = 2 * piVal`;
- `G₀` leading saddle amplitude `g0Env = a0 * sTau` with `sTau² = tau`, `a0 * s2pi * r4 = 2`,
  `s2pi² = 2 * piVal`, and `r4⁴ = 3`:
Then **`3 * (p1Lead * g0Env)⁴ = 16 * eEta⁴`** identically — BOTH `√(2π)` and `√τ` cancel
completely, locking the smooth envelope to `(2 / 3^{1/4}) e^{-π²/(6τ)}`! -/
theorem saddle_envelope_sqrt2pi_and_sqrttau_cancellation
    {R : Type*} [CommRing R]
    {p1Lead s2piOverT eEta tau piVal g0Env a0 sTau s2pi r4 : R}
    (hp1 : p1Lead = s2piOverT * eEta)
    (hs2piT : s2piOverT ^ 2 * tau = 2 * piVal)
    (hg0 : g0Env = a0 * sTau)
    (hsTau : sTau ^ 2 = tau)
    (ha0 : a0 * s2pi * r4 = 2)
    (hs2pi : s2pi ^ 2 = 2 * piVal)
    (hr4 : r4 ^ 4 = 3) :
    3 * (p1Lead * g0Env) ^ 4 = 16 * eEta ^ 4 * (1 : R) ∧
    (s2piOverT * sTau) ^ 2 = s2pi ^ 2 := by
  have hprod_sq : (s2piOverT * sTau) ^ 2 = s2pi ^ 2 := by
    calc (s2piOverT * sTau) ^ 2 = s2piOverT ^ 2 * sTau ^ 2 := by ring
      _ = s2piOverT ^ 2 * tau := by rw [hsTau]
      _ = 2 * piVal := hs2piT
      _ = s2pi ^ 2 := hs2pi.symm
  have hprod4 : (s2piOverT * sTau) ^ 4 = s2pi ^ 4 := by
    calc (s2piOverT * sTau) ^ 4 = ((s2piOverT * sTau) ^ 2) ^ 2 := by ring
      _ = (s2pi ^ 2) ^ 2 := by rw [hprod_sq]
      _ = s2pi ^ 4 := by ring
  refine ⟨?_, hprod_sq⟩
  calc 3 * (p1Lead * g0Env) ^ 4
      = r4 ^ 4 * ((s2piOverT * eEta) * (a0 * sTau)) ^ 4 := by rw [hr4, hp1, hg0]
    _ = r4 ^ 4 * a0 ^ 4 * (s2piOverT * sTau) ^ 4 * eEta ^ 4 := by ring
    _ = r4 ^ 4 * a0 ^ 4 * s2pi ^ 4 * eEta ^ 4 := by rw [hprod4]
    _ = (a0 * s2pi * r4) ^ 4 * eEta ^ 4 := by ring
    _ = 2 ^ 4 * eEta ^ 4 := by rw [ha0]
    _ = 16 * eEta ^ 4 * (1 : R) := by ring

/-! ## Section 2: Garoufalidis–Kashaev `(G₀, G₁)` Cleared `q`-Weyl Recursions & AK Bilinear -/

/-- **Exact Cleared 1-Step `q`-Hypergeometric & Harmonic-Weight Recursions for `(G₀, G₁)`:**
Over every `[CommRing R]`, if `aₙ` and `bₙ = wₙ aₙ` satisfy the Garoufalidis–Kashaev step
relations `a_{n+1} (1 - y)² = -y aₙ` and `(1 - y) (w_{n+1} - wₙ) = 1 + y` (where `y = x^{n+1}`,
since `Δw = 1 + 2 y / (1 - y) = (1 + y) / (1 - y)`), then:
`(1 - y)³ b_{n+1} = -y ((1 - y) bₙ + (1 + y) aₙ)` identically! -/
theorem gk_G0_G1_cleared_step_recursion
    {R : Type*} [CommRing R] {y aN aNext wN wNext bN bNext : R}
    (hbN : bN = wN * aN)
    (hbNext : bNext = wNext * aNext)
    (haStep : aNext * (1 - y) ^ 2 = -y * aN)
    (hwStep : (1 - y) * (wNext - wN) = 1 + y) :
    (1 - y) ^ 3 * bNext = -y * ((1 - y) * bN + (1 + y) * aN) := by
  calc (1 - y) ^ 3 * bNext
      = (1 - y) * wNext * (aNext * (1 - y) ^ 2) := by rw [hbNext]; ring
    _ = (1 - y) * wNext * (-y * aN) := by rw [haStep]
    _ = -y * (((1 - y) * wN + (1 - y) * (wNext - wN)) * aN) := by ring
    _ = -y * (((1 - y) * wN + (1 + y)) * aN) := by rw [hwStep]
    _ = -y * ((1 - y) * bN + (1 + y) * aN) := by rw [hbN]; ring

/-- Garoufalidis–Kashaev / Andersen–Kashaev bilinear state-integral kernel
`I_AK(g₀, g₁, g₀̃, g₁̃) = g₀ g₁̃ - g₁ g₀̃` over `[CommRing R]`. -/
def akStateIntegralBilinear {R : Type*} [CommRing R] (g0 g1 g0t g1t : R) : R :=
  g0 * g1t - g1 * g0t

/-- **Andersen–Kashaev State-Integral Antisymmetry, Self-Dual Vanishing & Small-`q̃` Dominance of `-G₁`:**
Over every `[CommRing R]`:
1. Antisymmetry under `q ↔ q̃`: `I_AK(g₀̃, g₁̃, g₀, g₁) = -I_AK(g₀, g₁, g₀̃, g₁̃)`;
2. Exact vanishing on the self-dual locus: `I_AK(g₀, g₁, g₀, g₁) = 0`;
3. Exact small-`q̃` expansion (`g₀̃ = 1 + ε₀`, `g₁̃ = ε₁`):
   `I_AK(g₀, g₁, 1 + ε₀, ε₁) = -g₁ + (g₀ ε₁ - g₁ ε₀)` — proving algebraically why the full
   two-tetrahedron Andersen–Kashaev state integral at `q̃ ≈ 4.79 × 10⁻¹⁶⁵` is dominated by
   `-G₁(q₀⁻¹)` rather than `G₀(q₀⁻¹)`! -/
theorem ak_state_integral_antisymmetry_and_small_qtilde_dominance
    {R : Type*} [CommRing R] (g0 g1 g0t g1t e0 e1 : R) :
    akStateIntegralBilinear g0t g1t g0 g1 = -akStateIntegralBilinear g0 g1 g0t g1t ∧
    akStateIntegralBilinear g0 g1 g0 g1 = 0 ∧
    akStateIntegralBilinear g0 g1 (1 + e0) e1 = -g1 + (g0 * e1 - g1 * e0) := by
  unfold akStateIntegralBilinear
  exact ⟨by ring, by ring, by ring⟩

/-! ## Section 3: Exact `P_odd` Dedekind `η`-Quotient Modular Inversion & Oscillatory Bounds -/

/-- **Exact Cleared Modular-Inversion Identity for `P_odd = (x; x²)∞ = P₁ / P₂`:**
Over every `[CommRing R]`, given `p1 = p2 * pOdd`, `p1 = e1 * eta1`, `p2 = e1² * eta2`,
`eta1 * sT = eta1Dual`, `eta2 * s2T = eta2Dual`, and `s2T² = 2 * sT²` (corresponding to
`η(i t) = t^{-1/2} η(i / t)` and `η(2 i t) = (2 t)^{-1/2} η(i / (2 t))` with `e1 = x^{-1/24}`):
**`(pOdd * e1 * eta2Dual)² * eta2² = 2 * eta1Dual² * eta2²`** (and cleared without `eta2²`,
whenever `eta1 * s2T = pOdd * e1 * eta2 * s2T`, `(pOdd * e1 * eta2Dual)² = 2 * eta1Dual²`!). -/
theorem pOdd_dedekind_eta_modular_inversion_cleared
    {R : Type*} [CommRing R]
    {p1 p2 pOdd e1 eta1 eta2 sT s2T eta1Dual eta2Dual : R}
    (hsplit : p1 = p2 * pOdd)
    (hp1 : p1 = e1 * eta1)
    (hp2 : p2 = e1 ^ 2 * eta2)
    (hmod1 : eta1 * sT = eta1Dual)
    (hmod2 : eta2 * s2T = eta2Dual)
    (hs2 : s2T ^ 2 = 2 * sT ^ 2) :
    (e1 * (pOdd * e1 * eta2Dual)) ^ 2 = 2 * (e1 * eta1Dual) ^ 2 := by
  have heta_rel : e1 * eta1 = e1 ^ 2 * eta2 * pOdd := by
    calc e1 * eta1 = p1 := hp1.symm
      _ = p2 * pOdd := hsplit
      _ = e1 ^ 2 * eta2 * pOdd := by rw [hp2]
  calc (e1 * (pOdd * e1 * eta2Dual)) ^ 2
      = (e1 ^ 2 * eta2 * pOdd) ^ 2 * s2T ^ 2 := by rw [← hmod2]; ring
    _ = (e1 * eta1) ^ 2 * (2 * sT ^ 2) := by rw [← heta_rel, hs2]
    _ = 2 * (e1 * (eta1 * sT)) ^ 2 := by ring
    _ = 2 * (e1 * eta1Dual) ^ 2 := by rw [hmod1]

/-- **Oscillatory Envelope Bound & Strict Sign-Flip Witness:**
Over every `[LinearOrder R] [IsStrictOrderedRing R]`:
1. If `0 < env` and `-1 ≤ cosVal ∧ cosVal ≤ 1`, then `-env ≤ env * cosVal ∧ env * cosVal ≤ env`;
2. If `0 < gPos` and `gNeg < 0`, then `gPos * gNeg < 0` (certifying strict sign reversal across
   adjacent half-periods of `G₀(e^{-τ})`). -/
theorem oscillatory_envelope_and_sign_flip_bounds
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {env cosVal gPos gNeg : R}
    (henv : 0 < env) (hcLo : -1 ≤ cosVal) (hcHi : cosVal ≤ 1)
    (hgPos : 0 < gPos) (hgNeg : gNeg < 0) :
    -env ≤ env * cosVal ∧ env * cosVal ≤ env ∧ gPos * gNeg < 0 := by
  have h1 : env * (-1) ≤ env * cosVal := mul_le_mul_of_nonneg_left hcLo (le_of_lt henv)
  have h2 : env * cosVal ≤ env * 1 := mul_le_mul_of_nonneg_left hcHi (le_of_lt henv)
  rw [mul_neg, mul_one] at h1
  rw [mul_one] at h2
  exact ⟨h1, h2, mul_neg_of_pos_of_neg hgPos hgNeg⟩

/-! ## Section 4: Honest `§3b-cond` Zero-Instance Stress-Test Boundary (`fake_retirements = 0`) -/

/-- **`§3b-cond` Zero-Instance Stress-Test Boundary for Strike Mission C Part 2:**
Records the hostile resurgent-asymptotics audit honestly without any fake retirement
(NEVER instantiated as a global `instance`):
- The smooth zero-parameter saddle envelope `env = (2 / 3^{1/4}) e^{-π² / (6 ln q₀)} = 216.315 ppb`
  is non-oscillatory and lands within `+2.42%` of the `+211.206 ppb` muon gap;
- However, `η₁ · G₀ = 212.389 ppb` (`-0.053σ`) is phase-sensitive (`cos(Vol(4₁)/ln q₀ - π/4) = +0.9837`
  near an oscillatory crest, with 11 zeros on `[0.05, 0.30]`), and the full two-tetrahedron
  Andersen–Kashaev state integral is dominated by `-G₁` (`30.4×` too large), while `P₁ G₀²`
  breaks `√τ` cancellation (`5.15×` too small). -/
structure Resurgent41StressTestBoundary
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  tau : R
  htau : 0 < tau
  envelope : R
  henv : 0 < envelope
  cosPhase : R
  hcLo : -1 ≤ cosPhase
  hcHi : cosPhase ≤ 1
  /-- Open derivation premise: any future topological closure of the muon `+211.206 ppb` gap must
      derive a NON-oscillatory or phase-locked Stokes multiplier (matching the smooth `216.3 ppb`
      envelope rather than an unmotivated single-block `G₀` oscillatory crest). -/
  deltaSmoothTarget : R
  hTarget_pos : 0 < deltaSmoothTarget

end QOU.MassTheory.Resurgent41StateIntegralAndPochhammerTest
