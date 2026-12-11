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

/-- **The archimedean step.** `c_k = bdPoly k (1/π²)`. -/
theorem baezDuarteC_eq (k : ℕ) :
    baezDuarteC k = ((aeval ((π ^ 2)⁻¹ : ℝ) (bdPoly k) : ℝ) : ℂ) := by
  have h := bdTower_eq_sum ((π ^ 2)⁻¹ : ℝ) k
  simp only [bdTower] at h
  rw [h, baezDuarteC]
  push_cast
  refine Finset.sum_congr rfl fun j _ => ?_
  have e : (2 * (j : ℂ) + 2) = 2 * ((j + 1 : ℕ) : ℂ) := by push_cast; ring
  rw [e, div_eq_mul_one_div, inv_riemannZeta_two_mul (m := j + 1) (Nat.add_one_ne_zero j)]
  simp only [eq_ratCast]
  push_cast
  ring

/-- **Báez-Duarte (2005)**, cited, a named hypothesis: RH iff
`c_k = O(k^{−3/4+ε})` for every `ε > 0`. -/
def BaezDuarteCriterion : Prop :=
  RiemannHypothesis ↔ ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ k : ℕ, 1 ≤ k →
    ‖baezDuarteC k‖ ≤ C * (k : ℝ) ^ (-(3 / 4 : ℝ) + ε)

/-- **RH as decay of a rational polynomial tower at `1/π²`** (given the cited
criterion). -/
theorem rh_iff_bdTower_decay (h : BaezDuarteCriterion) :
    RiemannHypothesis ↔ ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ k : ℕ, 1 ≤ k →
      |aeval ((π ^ 2)⁻¹ : ℝ) (bdPoly k)| ≤ C * (k : ℝ) ^ (-(3 / 4 : ℝ) + ε) := by
  unfold BaezDuarteCriterion at h
  rw [h]
  simp only [baezDuarteC_eq, Complex.norm_real, Real.norm_eq_abs]

end QOU.Transcendental.Bridges.Periods.BaezDuarte
