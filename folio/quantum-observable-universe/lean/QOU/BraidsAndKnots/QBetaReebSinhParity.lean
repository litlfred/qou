import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import QOU.BraidsAndKnots.YLambdaQSchur

/-!
# QOU.BraidKnot.QBetaReebSinhParity

**Algebraic Laurent bar-parity invariant that prunes the Reeb-holonomy candidate class
for the Q_β c_3 source (`qou-dk7p`).**

In the algebraic Laurent variable `q` at a unit `q` of any commutative ring `K`,
with one half written `Ring.inverse 2` (only the last statements need `2` to be a unit),
the `k`-th Reeb holonomy components are `(q^k ± q^{-k}) / 2`, splitting by parity
under the bar involution `q ↦ q⁻¹`:

  - `reebCosh k q = (q^k + q^{-k}) / 2` is **bar-EVEN** (`reebCosh k q⁻¹ = reebCosh k q`)
    → sources bar-symmetric `c_k` (`c_2 = -1` ✓);
  - `reebSinh k q = (q^k - q^{-k}) / 2` is **bar-ODD** (`reebSinh k q⁻¹ = -reebSinh k q`)
    → the only parity-admissible source for the first bar-antisymmetric coefficient `c_3`.

The `ℝ` hyperbolic specialisation `q = exp η` (`Real.cosh`, `Real.sinh`) lives in
`QOU.Transcendental.BraidsAndKnots.QBetaReebSinhParityReal`.

LaTeX label: `prop:qbeta-reeb-sinh-parity`

## References
- Parity wall (even slice empty): PR #1866
- Odd reduction + recurrence data-block: PR #1880
- `P_m(h)` cosh avatar precedent: cheat-sheet §3
-/

namespace QOU.BraidKnot

open QOU.QInteger (ringZpow)
open QOU.BraidsAndKnots (ringZpow_inverse)

/-- Algebraic Reeb `cosh` component `(q^k + q^{-k}) / 2`. -/
noncomputable def reebCosh {K : Type*} [CommRing K] (k : ℤ) (q : K) : K :=
  (ringZpow q k + ringZpow q (-k)) * Ring.inverse 2

/-- Algebraic Reeb `sinh` component `(q^k - q^{-k}) / 2`. -/
noncomputable def reebSinh {K : Type*} [CommRing K] (k : ℤ) (q : K) : K :=
  (ringZpow q k - ringZpow q (-k)) * Ring.inverse 2

/-- **Reeb cosh component is bar-even.** `(q^k + q^{-k})/2` is invariant under the
bar involution `q ↦ q⁻¹`, hence sources only bar-symmetric coefficients
(the `c_2 = -1` rung). -/
theorem reeb_cosh_bar_even {K : Type*} [CommRing K] (k : ℤ) {q : K} (hq : IsUnit q) :
    reebCosh k (Ring.inverse q) = reebCosh k q := by
  unfold reebCosh
  rw [ringZpow_inverse hq, ringZpow_inverse hq, neg_neg]
  ring

/-- **Reeb sinh component is bar-odd.** `(q^k - q^{-k})/2` flips sign under the bar
involution `q ↦ q⁻¹`, making it the only parity-admissible source for a
bar-antisymmetric coefficient such as `c_3`. -/
theorem reeb_sinh_bar_odd {K : Type*} [CommRing K] (k : ℤ) {q : K} (hq : IsUnit q) :
    reebSinh k (Ring.inverse q) = -reebSinh k q := by
  unfold reebSinh
  rw [ringZpow_inverse hq, ringZpow_inverse hq, neg_neg]
  ring

/-- **Reeb-holonomy parity split.** Write a Reeb holonomy scalar as
`H(q) = a · reebCosh k q + b · reebSinh k q`. Its bar-conjugate `H(q⁻¹)` keeps
the `reebCosh` term and flips the `reebSinh` term, so the **bar-antisymmetric part**
`(H(q) − H(q⁻¹))/2 = b · reebSinh k q` is carried entirely by the `sinh` component. -/
theorem reeb_holonomy_bar_antisymmetric_part
    {K : Type*} [CommRing K] (h2 : IsUnit (2 : K)) (a b : K) (k : ℤ) {q : K} (hq : IsUnit q) :
    ((a * reebCosh k q + b * reebSinh k q)
       - (a * reebCosh k (Ring.inverse q) + b * reebSinh k (Ring.inverse q))) * Ring.inverse 2
      = b * reebSinh k q := by
  rw [reeb_cosh_bar_even k hq, reeb_sinh_bar_odd k hq]
  linear_combination b * reebSinh k q * Ring.mul_inverse_cancel _ h2

/-- **Corollary: a bar-symmetric (cosh-only) Reeb scalar has zero
bar-antisymmetric part.** -/
theorem reeb_cosh_only_no_bar_antisymmetric_part
    {K : Type*} [CommRing K] (a : K) (k : ℤ) {q : K} (hq : IsUnit q) :
    ((a * reebCosh k q) - (a * reebCosh k (Ring.inverse q))) * Ring.inverse 2 = 0 := by
  rw [reeb_cosh_bar_even k hq]
  ring

/-! ### Phase-series reframe (PR #1871 §3 ↔ the c_k ladder) -/

/-- **Phase ↔ (c_2, c_3) algebraic core** when `2` is a unit:
`1 − (Φ₁u + Φ₂u²)²/2 = 1 − (Φ₁²/2)·u² − (Φ₁·Φ₂)·u³ − (Φ₂²/2)·u⁴`. -/
theorem qbeta_phase_cos_truncation {K : Type*} [CommRing K] (h2 : IsUnit (2 : K)) (Φ₁ Φ₂ u : K) :
    1 - (Φ₁ * u + Φ₂ * u ^ 2) ^ 2 * Ring.inverse 2
      = 1 - (Φ₁ ^ 2 * Ring.inverse 2) * u ^ 2 - (Φ₁ * Φ₂) * u ^ 3 - (Φ₂ ^ 2 * Ring.inverse 2) * u ^ 4 := by
  linear_combination (-(Φ₁ * Φ₂ * u ^ 3)) * Ring.mul_inverse_cancel _ h2

/-- **`Φ₁² = 2` from `c_2 = −1`** when `2` is a unit. -/
theorem qbeta_phase_leading_sq_eq_two {K : Type*} [CommRing K]
    (h2 : IsUnit (2 : K)) (Φ₁ : K) (hc2 : -(Φ₁ ^ 2 * Ring.inverse 2) = -1) :
    Φ₁ ^ 2 = 2 := by
  linear_combination (-2) * hc2 - Φ₁ ^ 2 * Ring.mul_inverse_cancel _ h2

/-- Subtracting two from the squared leading phase coefficient yields zero when the quadratic coefficient is negative one. -/
theorem qbeta_phase_leading_sq_sub_two_eq_zero {K : Type*} [CommRing K]
    (h2 : IsUnit (2 : K)) (Φ₁ : K) (hc2 : -(Φ₁ ^ 2 * Ring.inverse 2) = -1) :
    Φ₁ ^ 2 - 2 = 0 := by
  rw [qbeta_phase_leading_sq_eq_two h2 Φ₁ hc2, sub_self]

end QOU.BraidKnot
