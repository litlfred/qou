/-
Copyright (c) 2026 litlfred. All rights reserved.

# μ–p residual: positive bar-even dressings can only push a slot up

Beans `qou-6gf9`, `qou-2002`. Audit:
`docs/audits/2026-12-05-mu-p-positive-dressing-no-go.md`.
Probe: `computations/probes/mu_p_positive_dressing_probe.py`.

## Context

The pair of identities

  `m_μ/m_e = Vol(4₁)/ℏ_q²`,   `m_p/m_e = 2·(m_μ/m_e · F_Bor(q) − 6)`

is overdetermined: they pin `q` 11.6 ppb apart. The 2026-11-29 audit
(`docs/audits/2026-11-29-closing-the-muon-carrier-gap.md`) left a q-lift of
the `6 = |S₃|` (its Route 3) and dressings of the carrier open. The probe
measures the direction each slot must move (the measured facts are in the
audit, not in this file):

* the muon factor `Vol/ℏ_q²` must go **down** (relative `−2.11e-7` at the
  proton pin);
* the `6` must go **down** (to `6 − 2.24e-4` at the muon pin);
* `F_Bor` must go **up**, but only by relative `2.42e-7`.

Every lift built from Hecke, Poincaré-polynomial, quantum-integer or
Kazhdan–Lusztig data has the shape of a bar-even Laurent polynomial with
**non-negative** coefficients in the basis `{1} ∪ {q^k + q^{−k}}`. This file
proves the structural fact that settles that whole family.

## What this file proves (sorry-free, any ordered field)

1. `two_le_pair` — `2 ≤ x + x⁻¹` for `0 < x` (AM–GM).
2. `positiveDressing_ge_classical` — a non-negative bar-even Laurent
   dressing `c₀ + Σ cᵢ (q^{eᵢ} + q^{−eᵢ})` is at least its classical value
   `c₀ + 2 Σ cᵢ` for every `q > 0`, for **arbitrary** exponents `eᵢ`. So a
   positive lift of `6` or a positive multiplicative dressing of the muon
   factor (normalised to its `q = 1` value) can only move that slot **up**.
3. `pair_mono` — for `1 ≤ q` and `1 ≤ k`: `q + q⁻¹ ≤ q^k + q^{−k}`.
4. `positiveDressing_excess_ge` — for `1 ≤ q` and all exponents `≥ 1`, the
   excess over the classical value is at least `(Σ cᵢ)·w`,
   `w := q + q⁻¹ − 2`.
5. `offConstant_weight_le` (capstone for the `F_Bor` slot) — if a normalised
   positive dressing `g` (classical value `N > 0`) moves its slot by at most
   `t`, i.e. `g − 1 ≤ t`, then its off-constant weight fraction
   `ρ := 2 Σ cᵢ / N` satisfies `ρ · w ≤ 2 t`. At the pin
   (`w ≈ 0.0109`, `t ≈ 2.42e-7`) that is `ρ ≤ 4.4e-5`: the dressing would
   have to be the constant `1` up to a weight of 1 part in 22 500.

## Scope of the negative

**(b)**, structural, relative to the stated class: bar-even Laurent
polynomials with non-negative coefficients and integer exponents, used as a
lift of `6`, a multiplicative dressing of `Vol/ℏ_q²`, or a multiplicative
dressing of `F_Bor`. The named invariant is **positivity plus AM–GM**
(`x + x⁻¹ ≥ 2`). Half-integer exponents reduce to this file by `q ↦ q^{1/2}`
(the bound becomes `ρ · w_{1/2} ≤ 2t`, `w_{1/2} = q^{1/2} + q^{−1/2} − 2 ≈ w/4`).
Untouched: **signed** lifts (sign characters, antisymmetrisers, alternating
sums), non-Laurent functions of `q`, and corrections that are not a dressing
of one slot. Those stay open (owner 2026-11-29: keep all routes open).

No measured value enters any proof below; the windows and directions are
hypotheses or are stated only in the audit.
-/
import Mathlib.Tactic

namespace QOU.BraidKnot.MuPPositiveDressingNoGo

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- AM–GM on a bar pair: `2 ≤ x + x⁻¹` for `0 < x`. -/
theorem two_le_pair {x : K} (hx : 0 < x) : 2 ≤ x + x⁻¹ := by
  have hxne : x ≠ 0 := ne_of_gt hx
  have key : x + x⁻¹ - 2 = (x - 1) ^ 2 / x := by
    field_simp
    ring
  have : 0 ≤ (x - 1) ^ 2 / x := div_nonneg (sq_nonneg _) hx.le
  linarith

/-- **Positive bar-even dressings are bounded below by their classical value.**
For non-negative coefficients `c i` and arbitrary exponents `e i`,
`c₀ + 2 Σ cᵢ ≤ c₀ + Σ cᵢ (q^{eᵢ} + q^{−eᵢ})` at every `q > 0`. -/
theorem positiveDressing_ge_classical {ι : Type*} (s : Finset ι) (c : ι → K)
    (e : ι → ℕ) (c₀ : K) {q : K} (hq : 0 < q) (hc : ∀ i ∈ s, 0 ≤ c i) :
    c₀ + 2 * ∑ i ∈ s, c i ≤ c₀ + ∑ i ∈ s, c i * (q ^ e i + (q ^ e i)⁻¹) := by
  have hterm : ∀ i ∈ s, 2 * c i ≤ c i * (q ^ e i + (q ^ e i)⁻¹) := by
    intro i hi
    have h2 := two_le_pair (pow_pos hq (e i))
    nlinarith [hc i hi]
  have hsum := Finset.sum_le_sum hterm
  rw [← Finset.mul_sum] at hsum
  linarith

/-- For `1 ≤ q` and `1 ≤ k`, the bar pair grows with the exponent:
`q + q⁻¹ ≤ q^k + q^{−k}`. -/
theorem pair_mono {q : K} (hq : 1 ≤ q) {k : ℕ} (hk : 1 ≤ k) :
    q + q⁻¹ ≤ q ^ k + (q ^ k)⁻¹ := by
  have hq0 : 0 < q := lt_of_lt_of_le zero_lt_one hq
  set x := q ^ k with hxdef
  have hqx : q ≤ x := by
    have := pow_le_pow_right₀ hq hk
    simpa [hxdef] using this
  have hx0 : 0 < x := lt_of_lt_of_le hq0 hqx
  have hxq1 : 1 ≤ x * q := by nlinarith
  have key : x + x⁻¹ - (q + q⁻¹) = (x - q) * (x * q - 1) / (x * q) := by
    field_simp
    ring
  have : 0 ≤ (x - q) * (x * q - 1) / (x * q) :=
    div_nonneg (mul_nonneg (by linarith) (by linarith)) (by positivity)
  linarith

/-- **Excess bound.** For `1 ≤ q` and every exponent `≥ 1`, a non-negative
dressing exceeds its classical value by at least `(Σ cᵢ) · w`,
`w = q + q⁻¹ − 2`. -/
theorem positiveDressing_excess_ge {ι : Type*} (s : Finset ι) (c : ι → K)
    (e : ι → ℕ) {q : K} (hq : 1 ≤ q) (hc : ∀ i ∈ s, 0 ≤ c i)
    (he : ∀ i ∈ s, 1 ≤ e i) :
    (∑ i ∈ s, c i) * (q + q⁻¹ - 2)
      ≤ ∑ i ∈ s, c i * (q ^ e i + (q ^ e i)⁻¹) - 2 * ∑ i ∈ s, c i := by
  have hterm : ∀ i ∈ s, c i * (q + q⁻¹ - 2) ≤
      c i * (q ^ e i + (q ^ e i)⁻¹) - 2 * c i := by
    intro i hi
    have h := pair_mono hq (he i hi)
    nlinarith [hc i hi]
  have hsum := Finset.sum_le_sum hterm
  rw [← Finset.sum_mul, Finset.sum_sub_distrib, ← Finset.mul_sum] at hsum
  exact hsum

/-- **Capstone for a multiplicative slot.** Let a non-negative dressing with
constant term `c₀` have classical value `N = c₀ + 2 Σ cᵢ > 0`, so that the
normalised dressing is `g = D / N` with `g = 1` at `q = 1`. If `g − 1 ≤ t`
at some `q ≥ 1`, then the off-constant weight fraction `ρ = 2 Σ cᵢ / N`
obeys `ρ · w ≤ 2 t`, `w = q + q⁻¹ − 2`. -/
theorem offConstant_weight_le {ι : Type*} (s : Finset ι) (c : ι → K)
    (e : ι → ℕ) (c₀ : K) {q t : K} (hq : 1 ≤ q) (hc : ∀ i ∈ s, 0 ≤ c i)
    (he : ∀ i ∈ s, 1 ≤ e i) (hN : 0 < c₀ + 2 * ∑ i ∈ s, c i)
    (hmove : (c₀ + ∑ i ∈ s, c i * (q ^ e i + (q ^ e i)⁻¹)) /
        (c₀ + 2 * ∑ i ∈ s, c i) - 1 ≤ t) :
    (2 * ∑ i ∈ s, c i) / (c₀ + 2 * ∑ i ∈ s, c i) * (q + q⁻¹ - 2) ≤ 2 * t := by
  set N := c₀ + 2 * ∑ i ∈ s, c i with hNdef
  set S := ∑ i ∈ s, c i with hSdef
  set D := ∑ i ∈ s, c i * (q ^ e i + (q ^ e i)⁻¹) with hDdef
  have hex := positiveDressing_excess_ge s c e hq hc he
  rw [← hSdef, ← hDdef] at hex
  -- `(c₀ + D)/N − 1 = (D − 2S)/N`
  have hrw : (c₀ + D) / N - 1 = (D - 2 * S) / N := by
    rw [div_sub_one hN.ne']
    congr 1
    rw [hNdef]
    ring
  rw [hrw] at hmove
  have h1 : S * (q + q⁻¹ - 2) / N ≤ (D - 2 * S) / N :=
    div_le_div_of_nonneg_right hex hN.le
  have h2 : (2 * S) / N * (q + q⁻¹ - 2) = 2 * (S * (q + q⁻¹ - 2) / N) := by
    field_simp
  rw [h2]
  linarith

end QOU.BraidKnot.MuPPositiveDressingNoGo
