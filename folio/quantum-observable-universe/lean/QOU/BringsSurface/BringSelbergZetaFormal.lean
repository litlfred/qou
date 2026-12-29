/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.DividedPowers.Basic
import QOU.Core.QGammaTower
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Bring's Selberg zeta, written formally (pre-archimedean)

Companion to `QOU.BringsSurface.BringLengthSpectrum` (beans `qou-u81q`, `qou-sscx`; owner,
2026-12-07: "analytic continuation? written formally, pre-archimedean/categorically";
"divided powers?").

**The object.** For a compact hyperbolic surface, Selberg's zeta function is
`Z(s) = ∏_γ ∏_{k ≥ 0} (1 − N(γ)^{−s−k})`, the outer product over primitive closed geodesics,
`N(γ) = e^{ℓ(γ)}`. On Bring's surface `N(γ) = ε_γ²` where `ε_γ + ε_γ⁻¹ = t_γ` and `t_γ ∈ ℤ[φ]`
is an exact trace (`BringLengthSpectrum`). Write `q_γ = N(γ)^{−1}` and `x_γ = N(γ)^{−s}`.
Then the Euler factor of one geodesic is the q-Pochhammer symbol

    Z_γ = ∏_{k ≥ 0} (1 − x_γ q_γ^k) = (x_γ; q_γ)_∞,

so `Z` is a product of q-Pochhammer symbols, one per geodesic, at the algebraic unit
`q_γ = ε_γ^{−2}`. Everything below is the finite (truncated at `K` factors) algebra of that
statement, over an arbitrary commutative ring: no `ℝ`, no limit, no ordering.

* `eulerFactor q x K = ∏_{k<K} (1 − x q^k)` is `QGammaTower.cPoch q x K`.
* (shift) `eulerFactor_shift`: `E_{K+1}(x) = (1 − x) · E_K(q x)`. Under `x = N^{−s}`,
  `q x = N^{−(s+1)}`: this is the formal shadow of `Z_γ(s) = (1 − N^{−s}) Z_γ(s+1)`, the
  difference equation that, for the full product, the archimedean continuation has to respect.
* (log, divided powers) `logTerm hI m y = (m−1)! · y^{[m]}` is the coefficient `y^m/m` of
  `−log(1 − y)`, defined in any ring with divided powers on an ideal containing `y`
  (`logTerm_spec`: `m · logTerm m y = y^m`). For one Euler factor,
  `Σ_{k<K} logTerm m (q^k x) = [K]_{q^m} · logTerm m x` (`sum_logTerm_eulerFactor`), with the
  q-integer `[K]_{q^m}` of `QGammaTower`. So the `m`-th coefficient of `−log Z_γ` truncated at
  `K` is `[K]_{q^m} · (m−1)! · x^{[m]}`: integral given divided powers, with no `1/m`.
* (Bring) `systole_q`: for the systole, `ε² = tε − 1` with `t = 2 + 5φ` gives
  `q + q⁻¹ = t² − 2 = 27 + 45φ` for `q = ε^{−2}` (written `ε² + ε⁻²`), the trace of the
  square of the systole, which the probe finds as a trace of Bring's group.

**Not here (archimedean).** `K → ∞` (`[K]_{q^m} → 1/(1 − q^m)` needs `|q| < 1`), convergence of
the product over geodesics for `Re s > 1`, and the continuation of `Z` to `ℂ`, which goes
through Sarnak's determinant formula `Z(s) = det_ζ(Δ − s(1−s)) · (Barnes Γ₂-factor)^{6}`
(Sarnak 1987; Euler characteristic −6). Cited, not formalised.
-/

namespace QOU.BringSelbergZetaFormal

open Finset QOU.Core.QGammaTower

section Euler

variable {R : Type*} [CommRing R] (q : R)

/-- Truncated Selberg Euler factor of one geodesic: `∏_{k<K} (1 − x q^k)`,
`q = N(γ)^{−1}`, `x = N(γ)^{−s}`. -/
abbrev eulerFactor (x : R) (K : ℕ) : R := cPoch q x K

/-- **(shift)** `E_{K+1}(x) = (1 − x) · E_K(q x)`: the formal
`Z_γ(s) = (1 − N^{−s}) Z_γ(s+1)`. -/
theorem eulerFactor_shift (x : R) (K : ℕ) :
    eulerFactor q x (K + 1) = (1 - x) * eulerFactor q (q * x) K := by
  simp only [eulerFactor, cPoch]
  rw [Finset.prod_range_succ']
  simp only [pow_zero, mul_one]
  rw [mul_comm]
  congr 1
  refine Finset.prod_congr rfl fun k _ => ?_
  ring

/-- The `K`-truncated factor divides the `(K+1)`-truncated one (more factors). -/
theorem eulerFactor_succ (x : R) (K : ℕ) :
    eulerFactor q x (K + 1) = eulerFactor q x K * (1 - x * q ^ K) :=
  cPoch_succ q x K

end Euler

section DividedPowers

variable {A : Type*} [CommRing A] {I : Ideal A} (hI : DividedPowers I)

/-- `(m−1)! · y^{[m]}`: the coefficient `y^m / m` of `−log(1 − y)`, without dividing by `m`. -/
def logTerm (m : ℕ) (y : A) : A := ((m - 1).factorial : A) * hI.dpow m y

/-- `m · logTerm m y = y^m` for `m ≥ 1`, `y ∈ I`. -/
theorem logTerm_spec {m : ℕ} (hm : 1 ≤ m) {y : A} (hy : y ∈ I) :
    (m : A) * logTerm hI m y = y ^ m := by
  unfold logTerm
  rw [← hI.factorial_mul_dpow_eq_pow hy, ← mul_assoc]
  congr 1
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  simp [Nat.factorial_succ, mul_comm]

/-- `logTerm m (c · y) = c^m · logTerm m y`. -/
theorem logTerm_mul (m : ℕ) (c : A) {y : A} (hy : y ∈ I) :
    logTerm hI m (c * y) = c ^ m * logTerm hI m y := by
  unfold logTerm
  rw [hI.dpow_mul hy]
  ring

/-- **(log)** The `m`-th coefficient of `−log ∏_{k<K}(1 − q^k x)` is
`Σ_{k<K} logTerm m (q^k x) = [K]_{q^m} · logTerm m x`. -/
theorem sum_logTerm_eulerFactor (m K : ℕ) (q : A) {x : A} (hx : x ∈ I) :
    ∑ k ∈ range K, logTerm hI m (q ^ k * x) = qInt (q ^ m) K * logTerm hI m x := by
  simp only [logTerm_mul hI m _ hx, qInt, Finset.sum_mul]
  refine Finset.sum_congr rfl fun k _ => ?_
  ring

end DividedPowers

section Bring

variable {R : Type*} [CommRing R]

/-- **(Bring)** If `ε` is a unit with `ε² = t ε − 1` (`ε + ε⁻¹ = t`), then
`ε² + ε⁻² = t² − 2`. With `t = 2 + 5φ` (`φ² = φ + 1`) this is `27 + 45φ`: the norm
`N = ε²` of the systole has `N + N⁻¹ = 27 + 45φ`. -/
theorem systole_q (φ ε εi : R) (hφ : φ ^ 2 = φ + 1) (hinv : ε * εi = 1)
    (hε : ε ^ 2 = (2 + 5 * φ) * ε - 1) :
    ε ^ 2 + εi ^ 2 = 27 + 45 * φ := by
  have hsum : ε + εi = 2 + 5 * φ := by
    linear_combination εi * hε - (ε - (2 + 5 * φ)) * hinv
  linear_combination (ε + εi + (2 + 5 * φ)) * hsum - 2 * hinv + 25 * hφ

end Bring

/-- **The formal part of Selberg's zeta function on Bring's surface**: the shift of the truncated
Euler factor, its logarithm with divided powers, and the trace of the square of the systole. -/
theorem bring_selberg_zeta_formal (R : Type*) [CommRing R] :
    (∀ (q x : R) (K : ℕ), ∏ k ∈ range (K + 1), (1 - x * q ^ k) =
      (1 - x) * ∏ k ∈ range K, (1 - q * x * q ^ k)) ∧
    (∀ (I : Ideal R) (hI : DividedPowers I) (x : R), x ∈ I →
      (∀ m : ℕ, 1 ≤ m → (m : R) * (((m - 1).factorial : R) * hI.dpow m x) = x ^ m) ∧
      ∀ (q : R) (m K : ℕ), ∑ k ∈ range K, ((m - 1).factorial : R) * hI.dpow m (q ^ k * x) =
        (∑ k ∈ range K, (q ^ m) ^ k) * (((m - 1).factorial : R) * hI.dpow m x)) ∧
    ∀ (φ : R) (ε : Rˣ), φ ^ 2 = φ + 1 → (ε : R) ^ 2 = (2 + 5 * φ) * ε - 1 →
      (ε : R) ^ 2 + ((ε⁻¹ : Rˣ) : R) ^ 2 = 27 + 45 * φ :=
  ⟨fun q x K => eulerFactor_shift q x K,
    fun _ hI _ hx => ⟨fun _ hm => logTerm_spec hI hm hx,
      fun q m K => sum_logTerm_eulerFactor hI m K q hx⟩,
    fun φ ε hφ hε => systole_q φ ε _ hφ ε.mul_inv hε⟩

end QOU.BringSelbergZetaFormal
