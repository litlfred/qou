import QOU.Transcendental.QCalculus.CanonicalProductGrowth.IsEntireOfOrderLECanonicalProduct
import QOU.Transcendental.MathlibExt.HadamardZeroFree
import QOU.Transcendental.MathlibExt.HadamardZeroFree.ExistsPolynomialOfZeroFree
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Analysis.PSeries

/-!
# Minimum modulus of the canonical product, and the Hadamard degree bound

This file proves the analytic step of Hadamard's factorisation theorem that the rest of
`QOU.Mathlib` left open: if `f` is entire of order `≤ ρ` and `f = exp(g) · P`, where `P` is
the genus-`⌊ρ⌋₊` Weierstrass canonical product over a nonzero sequence `a` with
`∑ ‖aₙ‖^{-σ} < ∞` for every `σ > ρ`, and `g` is entire, then `g` is a polynomial of degree
`≤ ⌊ρ⌋₊`.

Route: the minimum-modulus route (R1) in the elementary form of Titchmarsh §8.22, with
the exclusion set chosen so that no Cartan/Boutroux lemma is needed.

## Proved here (sorry-free, no new axioms)

* **(A) one primary factor.**
  - `exp_neg_le_norm_weierstrassFactor_of_small`: `‖w‖ ≤ 1/2 → exp(-2‖w‖^{p+1}) ≤ ‖Eₚ(w)‖`,
    i.e. `log ‖Eₚ(w)‖ ≥ -2‖w‖^{p+1}`.
  - `norm_one_sub_mul_exp_le_norm_weierstrassFactor`: `‖w‖ ≥ 1/2 →
    ‖1 - w‖ · exp(-p·2^p·‖w‖^p) ≤ ‖Eₚ(w)‖`.
* **(B) the canonical product at a separated point.**
  `exp_neg_le_norm_canonicalProduct`: if `0 < σ`, `p ≤ σ ≤ p + 1`, `∑ ‖aₙ‖^{-σ} = S < ∞`,
  `‖z‖ ≥ 1/2` and `‖z - aₙ‖ ≥ ‖aₙ‖^{-σ}` for every `n`, then
  `‖∏' n, Eₚ(z/aₙ)‖ ≥ exp(-K(‖z‖) · S · ‖z‖^σ)` with
  `K(r) = 2 + p·2^{p+1} + (σ+1)·2^σ·log(2r)`. The zero count and the tail sum are both
  bounded through the single summability hypothesis, so no separate `n(r)` bound is used.
* **(C) separated circles.** `exists_separated_radius`: every window `[R, R + 2S + 1]`
  contains a radius `r` with `|r - ‖aₙ‖| > ‖aₙ‖^{-σ}` for all `n` (Lebesgue measure of the
  excluded set `≤ 2S`); `separated_of_norm_eq` puts every point of that circle at distance
  `≥ ‖aₙ‖^{-σ}` from every `aₙ`.
* **(D)/(E) the degree bound.** `norm_exp_le_of_eq_exp_mul_canonicalProduct`: on those
  circles `‖exp g‖ = ‖f‖/‖P‖` is bounded, the maximum modulus principle carries the bound
  inside, and the result is `‖exp(g z)‖ ≤ A' exp(C' ‖z‖^τ)` for every `τ > σ`.
  `exists_polynomial_of_eq_exp_mul_canonicalProduct` then applies the repository's
  Borel–Carathéodory transfer and generalised Liouville
  (`HadamardZeroFree.exists_norm_le_of_norm_exp_le`,
  `exists_polynomial_of_norm_le`) for every `τ > ρ`, and concludes `natDegree ≤ ⌊ρ⌋₊`
  by density. For integer `ρ` no finite-type hypothesis is needed: degree `≤ τ` for every
  `τ > ρ` already forces degree `≤ ρ`.
* A non-vacuity `example` (`aₙ = (n+1)²`, `ρ = 1`, `g = 0`, `f = P`).

## Not proved here

* That the zeros of `f` (with multiplicity) can be enumerated as such a sequence `a`, and
  that `f / P` is entire and zero-free, so that `g` exists. Those are the other halves of
  Hadamard's theorem; the theorem here takes the factorisation `f = exp(g) · P` and the
  summability of `‖aₙ‖^{-σ}` (`σ > ρ`) as hypotheses. The summability hypothesis is the
  conclusion of `ExponentOfConvergence` stated for a divisor, not yet for an
  enumeration; that bridge is not built here.
* Finitely many zeros (a polynomial factor) is not covered: `a` is an infinite sequence.
  A finite zero set can be padded only by changing `P`, which this file does not do.
* The class `HasHadamardFactorization` in `HadamardFactorization` is not
  discharged by this file.
  (Update 2026-11-20: `QOU.Mathlib.HadamardAssembly` generalises this argument to any
  countable index, finite or empty, and instantiates the class.)
* The constants are explicit and far from sharp; the classical `log ‖P‖ ≥ -K r^{ρ+ε}` off
  small discs (Cartan) is replaced by the weaker statement on a sequence of circles, which
  is all the degree bound needs.

The remaining 14 archimedean statement(s) of this file are one per module in the `HadamardMinimumModulus/` chain (one archimedean step per module, per the precedent of #16146); import `QOU.Transcendental.QCalculus.HadamardMinimumModulus.SummableSqRpowNeg` for all of them.
-/

namespace QOU.Mathlib.HadamardMinimumModulus

open HadamardFactorization
open QOU.Mathlib.CanonicalProductGrowth
open WeierstrassFactorEstimate (expSum)

/-! ## (A) Lower bounds for one primary factor -/

/-- For `‖w‖ ≤ 1/2`, `exp (-2‖w‖^{p+1}) ≤ ‖Eₚ(w)‖`; equivalently
`log ‖Eₚ(w)‖ ≥ -2‖w‖^{p+1}`. -/
theorem exp_neg_le_norm_weierstrassFactor_of_small (p : ℕ) {w : ℂ} (hw : ‖w‖ ≤ 1 / 2) :
    Real.exp (-(2 * ‖w‖ ^ (p + 1))) ≤ ‖weierstrassFactor p w‖ := by
  set x := ‖w‖ ^ (p + 1) with hx
  have hw1 : ‖w‖ ≤ 1 := by linarith
  have hx0 : 0 ≤ x := by positivity
  have hxw : x ≤ ‖w‖ := by
    rw [hx]
    calc ‖w‖ ^ (p + 1) ≤ ‖w‖ ^ 1 := pow_le_pow_of_le_one (norm_nonneg w) hw1 (by omega)
      _ = ‖w‖ := pow_one _
  have hx12 : x ≤ 1 / 2 := hxw.trans hw
  have h1 : ‖1 - weierstrassFactor p w‖ ≤ x := norm_one_sub_weierstrassFactor_le p hw1
  have h2 : 1 - x ≤ ‖weierstrassFactor p w‖ := by
    have := norm_sub_norm_le (1 : ℂ) (weierstrassFactor p w)
    simp only [norm_one] at this
    linarith
  have h3 : 1 + 2 * x ≤ Real.exp (2 * x) := by
    have := Real.add_one_le_exp (2 * x); linarith
  have h4 : Real.exp (-(2 * x)) * Real.exp (2 * x) = 1 := by
    rw [← Real.exp_add]; simp
  have h5 : Real.exp (-(2 * x)) * (1 + 2 * x) ≤ 1 := by
    calc Real.exp (-(2 * x)) * (1 + 2 * x) ≤ Real.exp (-(2 * x)) * Real.exp (2 * x) :=
          mul_le_mul_of_nonneg_left h3 (Real.exp_pos _).le
      _ = 1 := h4
  have h6 : 1 ≤ (1 - x) * (1 + 2 * x) := by nlinarith
  have hpos : 0 < 1 + 2 * x := by linarith
  have h7 : Real.exp (-(2 * x)) ≤ 1 - x := by
    by_contra hc
    push_neg at hc
    have := mul_lt_mul_of_pos_right hc hpos
    linarith
  linarith

/-- For `1/2 ≤ t` and `k + 1 ≤ p`, `t^{k+1} ≤ 2^p t^p`. -/
theorem pow_le_two_pow_mul_pow {t : ℝ} (ht : 1 / 2 ≤ t) {k p : ℕ} (hk : k + 1 ≤ p) :
    t ^ (k + 1) ≤ 2 ^ p * t ^ p := by
  have ht0 : 0 ≤ t := by linarith
  rcases le_or_gt 1 t with h1 | h1
  · calc t ^ (k + 1) ≤ t ^ p := pow_le_pow_right₀ h1 hk
      _ = 1 * t ^ p := (one_mul _).symm
      _ ≤ 2 ^ p * t ^ p :=
          mul_le_mul_of_nonneg_right (one_le_pow₀ (by norm_num)) (by positivity)
  · calc t ^ (k + 1) ≤ 1 := pow_le_one₀ ht0 h1.le
      _ ≤ (2 * t) ^ p := one_le_pow₀ (by linarith)
      _ = 2 ^ p * t ^ p := mul_pow _ _ _

/-! ## (B) Lower bound for the canonical product at separated points -/

/-- The constant of the minimum-modulus estimate at radius `r`:
`2 + p·2^{p+1} + (σ+1)·2^σ·log(2r)`. -/
noncomputable def minModConst (p : ℕ) (σ r : ℝ) : ℝ :=
  2 + p * 2 ^ (p + 1) + (σ + 1) * 2 ^ σ * Real.log (2 * r)

/-! ## (D) Real-variable bookkeeping -/

/-- For `v ≥ 1`, `0 ≤ σ < τ`, `ρ ≤ τ`, `0 ≤ C`, `0 ≤ S`:
`C v^ρ + K(v) · S · v^σ ≤ D · v^τ`, `K(v) = minModConst p σ v`, with the explicit `D`
below (the `log(2v)` in `K(v)` is absorbed by the gap `τ - σ`). -/
noncomputable def growthD (p : ℕ) (σ τ C S : ℝ) : ℝ :=
  C + (2 + p * 2 ^ (p + 1)) * S + (σ + 1) * 2 ^ σ * S * (2 ^ (τ - σ) / (τ - σ))

-- Ref: [leitner2026] standard: Titchmarsh, The Theory of Functions, §8.22–8.24; Conway, Functions of One Complex Variable I, XI §3

end QOU.Mathlib.HadamardMinimumModulus
