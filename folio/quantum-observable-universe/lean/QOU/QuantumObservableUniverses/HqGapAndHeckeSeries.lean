import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# QOU.QuantumObservableUniverses.HqGapAndHeckeSeries

Companion to `docs/audits/2026-12-06-hq-gap-and-hecke-series.md` (Conditional, never Derived).
Generic over a field (rule 7c); no measured value occurs; no instance of any conjecture class.

Proved here:
* Gibbs per-mode factors: `(1/2)/p₊ = 1/(1+o)`, `(1/2)/p₋ = 1/(1-o)` with `p₊ = q²/(q²+1)`,
  `p₋ = 1/(q²+1)`; the matching Fock fugacities are `t₊ = -o/q`, `t₋ = o q`
  (`gibbs_up`, `gibbs_down`, `fock_up`, `fock_down`).
* `fugacity_gap`: `t₊ - t₋ = -(q - q⁻¹)`; `no_common_fugacity`: they agree only if `q² = 1`.
  So the Gibbs per-vertex factors are not the Fock mode factors of one grand-canonical weight
  at `q ≠ 1`.
* The Hecke-eigenvalue series `H_σ = 1/(1 + h o - o²)`: `hsEval_factor`, `hsEval_bar` (bar-even),
  `hsEval_not_function_of_o`, `hsEval_sub_one` (vanishes to order 2 at `q = 1`),
  `hsEval_first_order_gap`, and exact rational inequalities against `H_q`, `(1+o)^-2`.
-/

namespace QOU.QuantumObservableUniverses.HQGap

variable {K : Type*} [Field K]

/-- `o = (q²-1)/(q²+1)`. -/
def oo (q : K) : K := (q ^ 2 - 1) / (q ^ 2 + 1)

/-- `H_q` denominator at evaluation: `1 + h + o²`. -/
def hEval (q : K) : K := 1 + (q - q⁻¹) + oo q ^ 2

/-- Hecke-eigenvalue series denominator at `t = -o`: `1 + h o - o²`. -/
def hsEval (q : K) : K := 1 + (q - q⁻¹) * oo q - oo q ^ 2

theorem oo_neg (q : K) : oo (-q) = oo q := by simp [oo]

theorem oo_inv {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) : oo q⁻¹ = - oo q := by
  unfold oo
  have : (q⁻¹) ^ 2 + 1 ≠ 0 := by
    have : (q⁻¹) ^ 2 + 1 = (1 + q ^ 2) / q ^ 2 := by field_simp
    rw [this]; exact div_ne_zero (by rwa [add_comm]) (pow_ne_zero 2 hq)
  rw [neg_div', div_eq_div_iff this h1]
  field_simp
  ring

theorem two_mul_oo {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    (q + q⁻¹) * oo q = q - q⁻¹ := by
  unfold oo; field_simp

theorem oo_eq_zero_iff {q : K} (h1 : q ^ 2 + 1 ≠ 0) : oo q = 0 ↔ q ^ 2 = 1 := by
  unfold oo
  rw [div_eq_zero_iff]
  constructor
  · rintro (h | h)
    · linear_combination h
    · exact absurd h h1
  · intro h; left; linear_combination h

/-! ### Part 1: Gibbs per-mode factors versus Fock mode factors -/

theorem one_add_oo {q : K} (h1 : q ^ 2 + 1 ≠ 0) : 1 + oo q = 2 * q ^ 2 / (q ^ 2 + 1) := by
  unfold oo; field_simp; ring

theorem one_sub_oo {q : K} (h1 : q ^ 2 + 1 ≠ 0) : 1 - oo q = 2 / (q ^ 2 + 1) := by
  unfold oo; field_simp; ring

/-- Up-mode Gibbs weight `p₊ = q²/(q²+1)`: `(1/2)/p₊ = 1/(1+o)`. -/
theorem gibbs_up {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) (h2 : (2 : K) ≠ 0) :
    (1 / 2) / (q ^ 2 / (q ^ 2 + 1)) = 1 / (1 + oo q) := by
  rw [one_add_oo h1]
  field_simp

/-- Down-mode Gibbs weight `p₋ = 1/(q²+1)`: `(1/2)/p₋ = 1/(1-o)`. -/
theorem gibbs_down {q : K} (h1 : q ^ 2 + 1 ≠ 0) (h2 : (2 : K) ≠ 0) :
    (1 / 2) / (1 / (q ^ 2 + 1)) = 1 / (1 - oo q) := by
  rw [one_sub_oo h1]
  field_simp

/-- The Fock mode factor of the up mode at fugacity `t₊ = -o/q` is `1+o`. -/
theorem fock_up {q : K} (hq : q ≠ 0) : 1 - q * (-(oo q / q)) = 1 + oo q := by
  field_simp; ring

/-- The Fock mode factor of the down mode (weight `q⁻¹`) at `t₋ = o q` is `1-o`. -/
theorem fock_down {q : K} (hq : q ≠ 0) : 1 - q⁻¹ * (oo q * q) = 1 - oo q := by
  field_simp

/-- The two Gibbs-matching fugacities differ by exactly `h`. -/
theorem fugacity_gap {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    (-(oo q / q)) - oo q * q = -(q - q⁻¹) := by
  have := two_mul_oo hq h1
  have e : (-(oo q / q)) - oo q * q = -((q + q⁻¹) * oo q) := by field_simp; ring
  rw [e, this]

/-- **Negative.** One fugacity cannot reproduce both Gibbs mode factors unless `q² = 1`. -/
theorem no_common_fugacity {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0)
    (heq : -(oo q / q) = oo q * q) : q ^ 2 = 1 := by
  have h3 := fugacity_gap hq h1
  rw [heq] at h3
  have hh : q - q⁻¹ = 0 := by linear_combination h3
  field_simp at hh
  linear_combination hh

/-- `1 + h + o² = (1 + q o)(1 + o/q)`, the Fock product of the two K-modes at `t = -o`. -/
theorem hEval_factor {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    hEval q = (1 + q * oo q) * (1 + oo q / q) := by
  have := two_mul_oo hq h1
  unfold hEval
  have e : (1 + q * oo q) * (1 + oo q / q) = 1 + (q + q⁻¹) * oo q + oo q ^ 2 := by
    field_simp; ring
  rw [e, this]

/-! ### Part 2: the Hecke-eigenvalue series -/

/-- `1 + h o - o² = (1 + q o)(1 - o/q)`: Fock product over the sigma-eigenvalues `q, -1/q`. -/
theorem hsEval_factor {q : K} (hq : q ≠ 0) :
    hsEval q = (1 + q * oo q) * (1 - oo q / q) := by
  unfold hsEval; field_simp; ring

/-- **H_σ is bar-even pointwise at the evaluation point** (`h ↦ -h`, `o ↦ -o`). -/
theorem hsEval_bar {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) : hsEval q⁻¹ = hsEval q := by
  unfold hsEval
  rw [oo_inv hq h1, inv_inv]
  ring

/-- The left twin of `H_q` (bar image) is `hEval (-q)`; the bar image of `H_σ` is itself. -/
theorem hEval_bar {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    hEval q⁻¹ = 1 - (q - q⁻¹) + oo q ^ 2 := by
  unfold hEval
  rw [oo_inv hq h1, inv_inv]
  ring

theorem hEval_bar_eq_neg {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    hEval q⁻¹ = hEval (-q) := by
  rw [hEval_bar hq h1]; unfold hEval; rw [oo_neg, inv_neg]; ring

/-- **Negative.** `H_σ` is not a function of `o` alone: `o(-q) = o(q)` but `H_σ` changes by `-2 h o`. -/
theorem hsEval_not_function_of_o {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0)
    (h2 : (2 : K) ≠ 0) (hq1 : q ^ 2 ≠ 1) :
    oo (-q) = oo q ∧ hsEval (-q) ≠ hsEval q := by
  refine ⟨oo_neg q, ?_⟩
  intro h
  unfold hsEval at h
  rw [oo_neg, inv_neg] at h
  have h3 : (2 : K) * ((q - q⁻¹) * oo q) = 0 := by linear_combination -h
  have h4 : (q - q⁻¹) * oo q = 0 := (mul_eq_zero.mp h3).resolve_left h2
  rcases mul_eq_zero.mp h4 with h5 | h5
  · apply hq1
    field_simp at h5
    linear_combination h5
  · exact hq1 ((oo_eq_zero_iff h1).mp h5)

/-- `H_σ` denominator minus one is `h²([2]-1)/[2]²`: it vanishes to second order at `q = 1`,
so there is no first-order term. -/
theorem hsEval_sub_one {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    hsEval q - 1 = (q - q⁻¹) ^ 2 * ((q + q⁻¹) - 1) / (q + q⁻¹) ^ 2 := by
  have h2 : q + q⁻¹ ≠ 0 := by
    have : q + q⁻¹ = (q ^ 2 + 1) / q := by field_simp
    rw [this]; exact div_ne_zero h1 hq
  have ho := two_mul_oo hq h1
  have hoo : oo q = (q - q⁻¹) / (q + q⁻¹) := by
    rw [eq_div_iff h2, mul_comm]; exact ho
  unfold hsEval
  rw [hoo]
  field_simp
  ring

/-- By contrast `H_q` denominator minus one is `h + o²`, with a genuine first-order term `h`. -/
theorem hEval_sub_one (q : K) : hEval q - 1 = (q - q⁻¹) + oo q ^ 2 := by
  unfold hEval; ring

/-- First-order mismatch against the Gibbs vertex-count weight: `(1+o)² - D_σ = 2o + o(2o - h)`,
so the leading `2o` survives (`D_σ` has no linear term in `o`, while `(1+o)²` has `2o`). -/
theorem hsEval_first_order_gap (q : K) :
    (1 + oo q) ^ 2 - hsEval q = 2 * oo q + oo q * (2 * oo q - (q - q⁻¹)) := by
  unfold hsEval; ring

/-! ### Exact rational inequalities at `q = 2` (`o = 3/5`, `h = 3/2`) -/

theorem oo_two : oo (2 : ℚ) = 3 / 5 := by norm_num [oo]

theorem hsEval_two : hsEval (2 : ℚ) = 77 / 50 := by norm_num [hsEval, oo]

theorem hEval_two : hEval (2 : ℚ) = 143 / 50 := by norm_num [hEval, oo]

theorem hsEval_ne_hEval : hsEval (2 : ℚ) ≠ hEval 2 := by
  rw [hsEval_two, hEval_two]; norm_num

theorem hsEval_ne_one_add_oo_sq : hsEval (2 : ℚ) ≠ (1 + oo 2) ^ 2 := by
  rw [hsEval_two, oo_two]; norm_num

theorem hEval_ne_gibbs_two_mode : hEval (2 : ℚ) ≠ 1 / (1 - oo 2 ^ 2) := by
  rw [hEval_two, oo_two]; norm_num

theorem hEval_ne_one_add_oo_sq : hEval (2 : ℚ) ≠ (1 + oo 2) ^ 2 := by
  rw [hEval_two, oo_two]; norm_num

end QOU.QuantumObservableUniverses.HQGap
