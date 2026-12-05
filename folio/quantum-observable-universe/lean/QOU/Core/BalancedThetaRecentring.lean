import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring

/-!
# QOU.Core.BalancedThetaRecentring — the exact algebra of the balanced theta limit

Algebraic part of `QOU.Transcendental.MassTheory.BalancedThetaLimit` (per-theorem
transcendental strangler, owner 2026-12-04). Everything here is rational q-shift
bookkeeping over a commutative ring, or a commutative group (the units of a ring, or the
nonzero elements of a field) for the integer powers:

* `recentring_exponent`, `balanced_E_absorption`: the `E`-shifted recentring
  `z = E w^{1−2n} u` cancels `E` identically, leaving the SW recentred monomial;
* `theta_index_base_change`, `defect_index_base_change`: the surviving exponents are
  Jacobi-triple-product indices at base `w²`;
* `dcoef`, `balanced_dcoef_ratio`: the balanced Newton-polygon corners, division-free;
* `swPsi_zero_at_inv_pow`: the finite SW normaliser vanishes at every negative index.

The `log_v`-class arithmetic (`logClass`, over `ℝ`) stays in the Transcendental file.

-- Ref: [leitner2026] docs/audits/2026-08-01-balanced-theta-limit.md; bean qou-r4ya.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.BalancedThetaRecentring

open Finset

/-! ## 1.  The `E`-shifted recentring: `E` cancels identically

The balanced Taylor coefficients of `D_bal(z)/z` have the normalised shape

    d_j = d₀ · (−1)^j · E^{−j} · w^{j²} · g_j ,      w = q̃⁻¹,

where `g_j` is the balanced normaliser (`g_j = 1/(w;w)_j` recovers the SW core).
The recentring substitution is `z = E w^{1−2n} u`: the `E` in the substitution
is exactly the `E^{−j}` in the coefficient, so the two cancel for *every* `j`,
and what is left is the SW recentring `j² + (1−2n)j = (n−n²) + k(k+1)`,
`k = j − n`.  This is the precise sense in which the `E`-shift is absorbed by
the recentring rather than deforming it. -/

/-- The exponent bookkeeping: `j² + (1−2n)j = (n − n²) + (j−n)(j−n+1)`.
Identical to the SW core's `recentring_exponent`; recorded here because it is
the exponent that survives the `E`-cancellation. -/
theorem recentring_exponent (j n : ℤ) :
    j ^ 2 + (1 - 2 * n) * j = (n - n ^ 2) + (j - n) * (j - n + 1) := by
  ring

/-- **The `E`-absorption.**  With `Ei` the inverse scale (`Ei = E⁻¹`), the
`j`-th normalised monomial of `D_bal` evaluated at the `E`-shifted recentring
point `z = E w^{1−2n} u` is exactly the SW recentred monomial:

    Ei^j · w^{j²} · (Ei⁻¹ · w^{1−2n})^j = w^{n−n²} · w^{(j−n)(j−n+1)} .

The `E`-dependence cancels identically — for every `j`, not asymptotically. -/
theorem balanced_E_absorption {G : Type*} [CommGroup G] (Ei w : G) (j n : ℤ) :
    Ei ^ j * w ^ (j ^ 2) * (Ei⁻¹ * w ^ (1 - 2 * n)) ^ j
      = w ^ (n - n ^ 2) * w ^ ((j - n) * (j - n + 1)) := by
  rw [mul_zpow, inv_zpow, ← zpow_mul, ← zpow_add,
    show n - n ^ 2 + (j - n) * (j - n + 1) = j ^ 2 + (1 - 2 * n) * j by ring, zpow_add]
  calc Ei ^ j * w ^ (j ^ 2) * ((Ei ^ j)⁻¹ * w ^ ((1 - 2 * n) * j))
      = (Ei ^ j * (Ei ^ j)⁻¹) * (w ^ (j ^ 2) * w ^ ((1 - 2 * n) * j)) := by ac_rfl
    _ = w ^ (j ^ 2) * w ^ ((1 - 2 * n) * j) := by rw [mul_inv_cancel, one_mul]

/-! ## 2.  The theta limit is the *same* theta: Jacobi-triple-product indices -/

/-- The recentred summand carries the exponent `k(k+1)`, which is a
Jacobi-triple-product index **at base `w²`**: `k(k+1) = k(k−1) + 2k`.  So the
limit `Σ_{k∈ℤ} (−1)^k w^{k(k+1)} u^k` is the theta function at base `p = w²`
with argument `w² u`, whose zero set is `u ∈ w^{2ℤ}` — the balanced tropical
lattice.  This is *the same theta function* as in the SW core; only the
prefactor (`g_∞` in place of `1/(w;w)_∞`) differs. -/
theorem theta_index_base_change (k : ℤ) : k * (k + 1) = k * (k - 1) + 2 * k := by
  ring

/-- The `j`-th defect term of the SW argument carries the exponent
`k(k+1) + jk`, again a triple-product index at base `w²`, now with argument
`w^{j+2} u`: `k(k+1) + j·k = k(k−1) + (j+2)·k`.  Under hypothesis (H) of the
audit the balanced defect has *literally this* expansion, with the SW
coefficients `(−1)^{j+1} w^{j(j+1)/2}/(w;w)_j` replaced by the Taylor
coefficients of the balanced normaliser. -/
theorem defect_index_base_change (j k : ℤ) :
    k * (k + 1) + j * k = k * (k - 1) + (j + 2) * k := by
  ring

/-! ## 3.  The balanced tropical (Newton-polygon) corners -/

/-- The normalised balanced Taylor coefficient
`d_j = d₀ (−1)^j Ei^j w^{j²} g_j` (with `Ei = E⁻¹`). -/
def dcoef {K : Type*} [CommRing K] (d₀ Ei w : K) (g : ℕ → K) (j : ℕ) : K :=
  d₀ * (-1) ^ j * Ei ^ j * w ^ (j ^ 2) * g j

/-- **The balanced coefficient ratio, division-free.**  Equivalent to
`−d_j / d_{j+1} = E · w^{−(2j+1)} · g_j / g_{j+1}`: the `j`-th tropical corner
of `D_bal` is `E w^{−(2j+1)}` times the normaliser ratio.  With `w = q̃⁻¹` the
corner is `E q̃^{2j+1} (g_j/g_{j+1})`, so — once `g_j/g_{j+1} → 1` — the corners
lie on the `E`-shifted `q`-lattice whose `log_q̃`-class is `frac(log_q̃ E) = φ₁`
(§4).  Stated over a generic `CommRing`; no inverses appear. -/
theorem balanced_dcoef_ratio {K : Type*} [CommRing K] (d₀ Ei w : K)
    (g : ℕ → K) (j : ℕ) :
    dcoef d₀ Ei w g j * (w ^ (2 * j + 1) * g (j + 1) * Ei)
      + dcoef d₀ Ei w g (j + 1) * g j = 0 := by
  have hpow : w ^ ((j + 1) ^ 2) = w ^ (j ^ 2) * w ^ (2 * j + 1) := by
    rw [← pow_add]
    congr 1
    ring
  simp only [dcoef]
  rw [hpow, pow_succ (-1 : K) j, pow_succ Ei j]
  ring

/-! ## 5.  What the SW normaliser has and the balanced one is not known to have

The SW defect expansion runs over **all** `k ∈ ℤ`, not merely `k ≥ −n`, because
the SW normaliser `g_m = 1/(w;w)_m` is `g_∞ · Ψ_SW(w^m)` with
`Ψ_SW(x) = (w x; w)_∞` an ENTIRE function that **vanishes at every negative
index** `x = (w^m)⁻¹`, `m ≥ 1`.  That is exactly the convention `g_m = 0` for
`m < 0`, realised analytically — and it is what lets the SW argument treat the
truncated series as a full bilateral theta series.

The balanced normaliser's analytic continuation `Ψ_bal` is measured to exist
(hypothesis (H) of the audit) but is *not* known to be entire, and the
numerically-extracted Taylor coefficients decay slower than the SW ones.  This
is the precise residual: the finite-order statement below is the SW half of a
contrast, not a balanced result. -/

/-- `Ψ_SW(x) = ∏_{i<N} (1 − w^{i+1} x)` vanishes at `x = (w^m)⁻¹` (`Ring.inverse`) whenever
`1 ≤ m ≤ N`: the SW normaliser's continuation kills every negative index. -/
theorem swPsi_zero_at_inv_pow {R : Type*} [CommRing R] {w : R} (hw : IsUnit w) {m N : ℕ}
    (hm : 1 ≤ m) (hmN : m ≤ N) :
    ∏ i ∈ range N, (1 - w ^ (i + 1) * Ring.inverse (w ^ m)) = 0 := by
  refine Finset.prod_eq_zero (i := m - 1) (mem_range.2 ?_) ?_
  · omega
  · have hmm : m - 1 + 1 = m := by omega
    rw [hmm, Ring.mul_inverse_cancel _ (hw.pow m), sub_self]

end QOU.Core.BalancedThetaRecentring
