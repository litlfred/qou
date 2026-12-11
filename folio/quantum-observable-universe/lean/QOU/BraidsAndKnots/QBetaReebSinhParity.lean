import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# QOU.BraidKnot.QBetaReebSinhParity

**Algebraic Laurent bar-parity invariant that prunes the Reeb-holonomy candidate class
for the Q_β c_3 source (`qou-dk7p`).**

In the algebraic Laurent variable `q` over any characteristic-zero field `K`,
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

/-- Algebraic Reeb `cosh` component `(q^k + q^{-k}) / 2` over a field `K`. -/
def reebCosh {K : Type*} [Field K] (k : ℤ) (q : K) : K :=
  (q ^ k + q ^ (-k)) / 2

/-- Algebraic Reeb `sinh` component `(q^k - q^{-k}) / 2` over a field `K`. -/
def reebSinh {K : Type*} [Field K] (k : ℤ) (q : K) : K :=
  (q ^ k - q ^ (-k)) / 2

/-- **Reeb cosh component is bar-even.** `(q^k + q^{-k})/2` is invariant under the
bar involution `q ↦ q⁻¹`, hence sources only bar-symmetric coefficients
(the `c_2 = -1` rung). -/
theorem reeb_cosh_bar_even {K : Type*} [Field K] (k : ℤ) (q : K) :
    reebCosh k q⁻¹ = reebCosh k q := by
  unfold reebCosh
  rw [inv_zpow, inv_zpow, ← zpow_neg, ← zpow_neg, neg_neg]
  ring

/-- **Reeb sinh component is bar-odd.** `(q^k - q^{-k})/2` flips sign under the bar
involution `q ↦ q⁻¹`, making it the only parity-admissible source for a
bar-antisymmetric coefficient such as `c_3`. -/
theorem reeb_sinh_bar_odd {K : Type*} [Field K] (k : ℤ) (q : K) :
    reebSinh k q⁻¹ = -reebSinh k q := by
  unfold reebSinh
  rw [inv_zpow, inv_zpow, ← zpow_neg, ← zpow_neg, neg_neg]
  ring

/-- **Reeb-holonomy parity split.** Write a Reeb holonomy scalar as
`H(q) = a · reebCosh k q + b · reebSinh k q`. Its bar-conjugate `H(q⁻¹)` keeps
the `reebCosh` term and flips the `reebSinh` term, so the **bar-antisymmetric part**
`(H(q) − H(q⁻¹))/2 = b · reebSinh k q` is carried entirely by the `sinh` component. -/
theorem reeb_holonomy_bar_antisymmetric_part
    {K : Type*} [Field K] [CharZero K] (a b : K) (k : ℤ) (q : K) :
    ((a * reebCosh k q + b * reebSinh k q)
       - (a * reebCosh k q⁻¹ + b * reebSinh k q⁻¹)) / 2
      = b * reebSinh k q := by
  rw [reeb_cosh_bar_even, reeb_sinh_bar_odd]
  have h2 : (2 : K) ≠ 0 := by norm_num
  field_simp
  ring

/-- **Corollary: a bar-symmetric (cosh-only) Reeb scalar has zero
bar-antisymmetric part.** -/
theorem reeb_cosh_only_no_bar_antisymmetric_part
    {K : Type*} [Field K] (a : K) (k : ℤ) (q : K) :
    ((a * reebCosh k q) - (a * reebCosh k q⁻¹)) / 2 = 0 := by
  rw [reeb_cosh_bar_even]
  ring

/-! ### Phase-series reframe (PR #1871 §3 ↔ the c_k ladder) -/

/-- **Phase ↔ (c_2, c_3) algebraic core** over any characteristic-zero field `K`:
`1 − (Φ₁u + Φ₂u²)²/2 = 1 − (Φ₁²/2)·u² − (Φ₁·Φ₂)·u³ − (Φ₂²/2)·u⁴`. -/
theorem qbeta_phase_cos_truncation {K : Type*} [Field K] [CharZero K] (Φ₁ Φ₂ u : K) :
    1 - (Φ₁ * u + Φ₂ * u ^ 2) ^ 2 / 2
      = 1 - (Φ₁ ^ 2 / 2) * u ^ 2 - (Φ₁ * Φ₂) * u ^ 3 - (Φ₂ ^ 2 / 2) * u ^ 4 := by
  have h2 : (2 : K) ≠ 0 := by norm_num
  field_simp
  ring

/-- **`Φ₁² = 2` from `c_2 = −1`** over any characteristic-zero field `K`. -/
theorem qbeta_phase_leading_sq_eq_two {K : Type*} [Field K] [CharZero K]
    (Φ₁ : K) (hc2 : -(Φ₁ ^ 2 / 2) = -1) :
    Φ₁ ^ 2 = 2 := by
  have h2 : (2 : K) ≠ 0 := by norm_num
  field_simp at hc2
  exact neg_inj.mp hc2

/-- Subtracting two from the squared leading phase coefficient yields zero when the quadratic coefficient is negative one. -/
theorem qbeta_phase_leading_sq_sub_two_eq_zero {K : Type*} [Field K] [CharZero K]
    (Φ₁ : K) (hc2 : -(Φ₁ ^ 2 / 2) = -1) :
    Φ₁ ^ 2 - 2 = 0 := by
  rw [qbeta_phase_leading_sq_eq_two Φ₁ hc2, sub_self]

end QOU.BraidKnot
