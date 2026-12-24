import QOU.Core.BaezDuarteTower
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import Mathlib.NumberTheory.LSeries.Nonvanishing
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# QOU.Transcendental.Bridges.Periods.BaezDuarte — RH as coefficient decay at 1/π²

Owner, 2026-12-04 (Carl, 21:33Z): a formulation of RH "not contrived but
natural to the problem", "in growth of coefficients". Family `Bridges/Periods/`.

## Human-readable statements

* `inv_riemannZeta_two_mul`: for `m ≥ 1`,
  `1/ζ(2m) = invZetaCoeff m · (π²)^{−m}` (from Mathlib's
  `riemannZeta_two_mul_nat`, Euler's formula with Bernoulli numbers).
* `baezDuarteC k = Σ_{j ≤ k} (−1)^j C(k,j) / ζ(2j+2)` (complex, Mathlib ζ), and
  `baezDuarteC_eq`: `c_k = bdPoly k (1/π²)`, a rational polynomial evaluated at
  the transcendental point `1/π²`.
* `BaezDuarteCriterion` (L. Báez-Duarte 2005, cited, a named hypothesis, never
  an axiom): RH iff for every `ε > 0` there is `C` with
  `|c_k| ≤ C k^{−3/4+ε}` for all `k ≥ 1`.
* `rh_iff_bdTower_decay`: given the criterion, **RH iff the rational polynomial
  tower `bdPoly k`, evaluated at `1/π²`, decays like `k^{−3/4+ε}`.**

Archimedean step: T2 baezDuarteC_eq

No `sorry`, no axiom, no empirical input.

Archimedean step: T3 `inv_riemannZeta_two_mul`. The remaining 2 statement(s) of this file are one per module in the `BaezDuarte/` chain; import `QOU.Transcendental.Bridges.Periods.BaezDuarte.RhIffBdTowerDecay` for all of them.

-/

namespace QOU.Transcendental.Bridges.Periods.BaezDuarte

open QOU.Core.BaezDuarteTower Polynomial Real

/-- Euler's formula, inverted: `1/ζ(2m) = invZetaCoeff m · (π²)^{−m}`. -/
theorem inv_riemannZeta_two_mul {m : ℕ} (hm : m ≠ 0) :
    1 / riemannZeta (2 * m) = (invZetaCoeff m : ℂ) * (((π : ℂ) ^ 2)⁻¹) ^ m := by
  have hz := riemannZeta_two_mul_nat hm
  have hne : riemannZeta (2 * m) ≠ 0 := by
    apply riemannZeta_ne_zero_of_one_lt_re
    have : (1 : ℝ) < 2 * m := by
      have : (1 : ℝ) ≤ m := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hm
      linarith
    simpa using this
  have hB : (bernoulli (2 * m) : ℂ) ≠ 0 := by
    intro h0
    apply hne
    rw [hz, h0]; simp
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  rw [hz, invZetaCoeff]
  push_cast
  have h2 : (2 : ℂ) ^ (2 * m - 1) ≠ 0 := pow_ne_zero _ two_ne_zero
  have hf : ((2 * m).factorial : ℂ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero _
  rw [inv_pow, ← pow_mul]
  field_simp

/-- The Báez-Duarte coefficients, with Mathlib's `riemannZeta`. -/
noncomputable def baezDuarteC (k : ℕ) : ℂ :=
  ∑ j ∈ Finset.range (k + 1), (-1) ^ j * (k.choose j : ℂ) / riemannZeta (2 * j + 2)


end QOU.Transcendental.Bridges.Periods.BaezDuarte
