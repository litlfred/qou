import Mathlib.Algebra.Ring.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# QOU.QuantumObservableUniverses.HqGapAndHeckeSeries

Companion to `docs/audits/2026-12-06-hq-gap-and-hecke-series.md` (Conditional, never Derived).
Generic over a commutative ring `R` (rule 7c), with `q⁻¹ = qi` (`hq : q * qi = 1`) and
`(q²+1)⁻¹ = ui` (`hu : (q²+1) * ui = 1`) explicit; no measured value occurs; no instance of any conjecture class.

Proved here:
* Gibbs per-mode factors: `(1/2)/p₊ = 1/(1+o)`, `(1/2)/p₋ = 1/(1-o)` (stated division-free as
  `(1/2)(1+o) = p₊`, `(1/2)(1-o) = p₋` with `hf` the inverse of `2`) with `p₊ = q²/(q²+1)`,
  `p₋ = 1/(q²+1)`; the matching Fock fugacities are `t₊ = -o/q`, `t₋ = o q`
  (`gibbs_up`, `gibbs_down`, `fock_up`, `fock_down`).
* `fugacity_gap`: `t₊ - t₋ = -(q - q⁻¹)`; `no_common_fugacity`: they agree only if `q² = 1`.
  So the Gibbs per-vertex factors are not the Fock mode factors of one grand-canonical weight
  at `q ≠ 1`.
* The Hecke-eigenvalue series `H_σ = 1/(1 + h o - o²)`: `hsEval_factor`, `hsEval_bar` (bar-even),
  `hsEval_not_function_of_o`, `hsEval_sub_one` (vanishes to order 2 at `q = 1`),
  `hsEval_first_order_gap`, and exact rational inequalities against `H_q`, `(1+o)^-2`.
-/

set_option autoImplicit false

namespace QOU.QuantumObservableUniverses.HQGap

variable {R : Type*} [CommRing R]

/-- `o = (q²-1)/(q²+1)`, with `ui` standing for `(q²+1)⁻¹`. -/
def oo (q ui : R) : R := (q ^ 2 - 1) * ui

/-- `H_q` denominator at evaluation: `1 + h + o²`, `h = q - qi`. -/
def hEval (q qi ui : R) : R := 1 + (q - qi) + oo q ui ^ 2

/-- Hecke-eigenvalue series denominator at `t = -o`: `1 + h o - o²`. -/
def hsEval (q qi ui : R) : R := 1 + (q - qi) * oo q ui - oo q ui ^ 2

theorem oo_neg (q ui : R) : oo (-q) ui = oo q ui := by simp [oo]

/-- Bar flip `o(1/q) = -o(q)`; `ui'` is the inverse of `qi² + 1`. -/
theorem oo_inv {q qi ui ui' : R} (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1)
    (hu' : (qi ^ 2 + 1) * ui' = 1) : oo qi ui' = - oo q ui := by
  have e : ui' = q ^ 2 * ui := by
    linear_combination (-ui') * hu + (ui * q ^ 2) * hu' - (ui * ui' * (1 + q * qi)) * hq
  unfold oo
  rw [e]
  linear_combination (ui * (q * qi + 1)) * hq

theorem two_mul_oo {q qi ui : R} (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1) :
    (q + qi) * oo q ui = q - qi := by
  unfold oo
  linear_combination (2 * q * ui) * hq + (q - qi) * hu

theorem oo_eq_zero_iff {q ui : R} (hu : (q ^ 2 + 1) * ui = 1) : oo q ui = 0 ↔ q ^ 2 = 1 := by
  unfold oo
  constructor
  · intro h
    linear_combination (q ^ 2 + 1) * h - (q ^ 2 - 1) * hu
  · intro h
    have : q ^ 2 - 1 = 0 := by linear_combination h
    rw [this, zero_mul]

/-! ### Part 1: Gibbs per-mode factors versus Fock mode factors -/

theorem one_add_oo {q ui : R} (hu : (q ^ 2 + 1) * ui = 1) : 1 + oo q ui = 2 * q ^ 2 * ui := by
  unfold oo; linear_combination (-1) * hu

theorem one_sub_oo {q ui : R} (hu : (q ^ 2 + 1) * ui = 1) : 1 - oo q ui = 2 * ui := by
  unfold oo; linear_combination (-1) * hu

/-- Up-mode Gibbs weight `p₊ = q²/(q²+1) = q² ui`: `(1/2)/p₊ = 1/(1+o)`, i.e.
`(1/2)(1+o) = p₊` (`hf` is the inverse of `2`). -/
theorem gibbs_up {q ui hf : R} (hu : (q ^ 2 + 1) * ui = 1) (h2 : 2 * hf = 1) :
    hf * (1 + oo q ui) = q ^ 2 * ui := by
  rw [one_add_oo hu]
  linear_combination (q ^ 2 * ui) * h2

/-- Down-mode Gibbs weight `p₋ = 1/(q²+1) = ui`: `(1/2)/p₋ = 1/(1-o)`, i.e.
`(1/2)(1-o) = p₋`. -/
theorem gibbs_down {q ui hf : R} (hu : (q ^ 2 + 1) * ui = 1) (h2 : 2 * hf = 1) :
    hf * (1 - oo q ui) = ui := by
  rw [one_sub_oo hu]
  linear_combination ui * h2

/-- The Fock mode factor of the up mode at fugacity `t₊ = -o/q` is `1+o`. -/
theorem fock_up {q qi : R} (o : R) (hq : q * qi = 1) : 1 - q * (-(o * qi)) = 1 + o := by
  linear_combination o * hq

/-- The Fock mode factor of the down mode (weight `qi`) at `t₋ = o q` is `1-o`. -/
theorem fock_down {q qi : R} (o : R) (hq : q * qi = 1) : 1 - qi * (o * q) = 1 - o := by
  linear_combination (-o) * hq

/-- The two Gibbs-matching fugacities differ by exactly `h`. -/
theorem fugacity_gap {q qi ui : R} (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1) :
    (-(oo q ui * qi)) - oo q ui * q = -(q - qi) := by
  have := two_mul_oo hq hu
  linear_combination (-1) * this

/-- **Negative.** One fugacity cannot reproduce both Gibbs mode factors unless `q² = 1`. -/
theorem no_common_fugacity {q qi ui : R} (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1)
    (heq : -(oo q ui * qi) = oo q ui * q) : q ^ 2 = 1 := by
  have h3 := fugacity_gap hq hu
  have hh : q - qi = 0 := by linear_combination h3 - heq
  linear_combination q * hh + hq

/-- `1 + h + o² = (1 + q o)(1 + o/q)`, the Fock product of the two K-modes at `t = -o`. -/
theorem hEval_factor {q qi ui : R} (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1) :
    hEval q qi ui = (1 + q * oo q ui) * (1 + oo q ui * qi) := by
  have := two_mul_oo hq hu
  unfold hEval
  linear_combination (-1) * this - (oo q ui) ^ 2 * hq

/-! ### Part 2: the Hecke-eigenvalue series -/

/-- `1 + h o - o² = (1 + q o)(1 - o/q)`: Fock product over the sigma-eigenvalues `q, -1/q`. -/
theorem hsEval_factor {q qi ui : R} (hq : q * qi = 1) :
    hsEval q qi ui = (1 + q * oo q ui) * (1 - oo q ui * qi) := by
  unfold hsEval
  linear_combination (oo q ui) ^ 2 * hq

/-- **H_σ is bar-even pointwise at the evaluation point** (`h ↦ -h`, `o ↦ -o`). -/
theorem hsEval_bar {q qi ui ui' : R} (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1)
    (hu' : (qi ^ 2 + 1) * ui' = 1) : hsEval qi q ui' = hsEval q qi ui := by
  unfold hsEval
  rw [oo_inv hq hu hu']
  ring

/-- The left twin of `H_q` (bar image) is `hEval (-q)`; the bar image of `H_σ` is itself. -/
theorem hEval_bar {q qi ui ui' : R} (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1)
    (hu' : (qi ^ 2 + 1) * ui' = 1) :
    hEval qi q ui' = 1 - (q - qi) + oo q ui ^ 2 := by
  unfold hEval
  rw [oo_inv hq hu hu']
  ring

theorem hEval_bar_eq_neg {q qi ui ui' : R} (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1)
    (hu' : (qi ^ 2 + 1) * ui' = 1) :
    hEval qi q ui' = hEval (-q) (-qi) ui := by
  rw [hEval_bar hq hu hu']; unfold hEval; rw [oo_neg]; ring

/-- **Negative.** `H_σ` is not a function of `o` alone: `o(-q) = o(q)` but `H_σ` changes by `-2 h o`. -/
theorem hsEval_not_function_of_o [IsDomain R] {q qi ui : R} (hq : q * qi = 1)
    (hu : (q ^ 2 + 1) * ui = 1) (h2 : (2 : R) ≠ 0) (hq1 : q ^ 2 ≠ 1) :
    oo (-q) ui = oo q ui ∧ hsEval (-q) (-qi) ui ≠ hsEval q qi ui := by
  refine ⟨oo_neg q ui, ?_⟩
  intro h
  unfold hsEval at h
  rw [oo_neg] at h
  have h3 : (2 : R) * ((q - qi) * oo q ui) = 0 := by linear_combination -h
  have h4 : (q - qi) * oo q ui = 0 := (mul_eq_zero.mp h3).resolve_left h2
  rcases mul_eq_zero.mp h4 with h5 | h5
  · apply hq1
    linear_combination q * h5 + hq
  · exact hq1 ((oo_eq_zero_iff hu).mp h5)

/-- `H_σ` denominator minus one is `h²([2]-1)/[2]²`: it vanishes to second order at `q = 1`,
so there is no first-order term. Stated division-free: `[2]²(H_σ - 1) = h²([2]-1)`. -/
theorem hsEval_sub_one {q qi ui : R} (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1) :
    (q + qi) ^ 2 * (hsEval q qi ui - 1) = (q - qi) ^ 2 * ((q + qi) - 1) := by
  have ho := two_mul_oo hq hu
  unfold hsEval
  linear_combination ((q + qi) * (q - qi) - (q + qi) * oo q ui - (q - qi)) * ho

/-- By contrast `H_q` denominator minus one is `h + o²`, with a genuine first-order term `h`. -/
theorem hEval_sub_one (q qi ui : R) : hEval q qi ui - 1 = (q - qi) + oo q ui ^ 2 := by
  unfold hEval; ring

/-- First-order mismatch against the Gibbs vertex-count weight: `(1+o)² - D_σ = 2o + o(2o - h)`,
so the leading `2o` survives (`D_σ` has no linear term in `o`, while `(1+o)²` has `2o`). -/
theorem hsEval_first_order_gap (q qi ui : R) :
    (1 + oo q ui) ^ 2 - hsEval q qi ui = 2 * oo q ui + oo q ui * (2 * oo q ui - (q - qi)) := by
  unfold hsEval; ring

/-! ### Exact rational inequalities at `q = 2` (`o = 3/5`, `h = 3/2`) -/

theorem oo_two : oo (2 : ℚ) (1 / 5) = 3 / 5 := by norm_num [oo]

theorem hsEval_two : hsEval (2 : ℚ) (1 / 2) (1 / 5) = 77 / 50 := by norm_num [hsEval, oo]

theorem hEval_two : hEval (2 : ℚ) (1 / 2) (1 / 5) = 143 / 50 := by norm_num [hEval, oo]

theorem hsEval_ne_hEval : hsEval (2 : ℚ) (1 / 2) (1 / 5) ≠ hEval 2 (1 / 2) (1 / 5) := by
  rw [hsEval_two, hEval_two]; norm_num

theorem hsEval_ne_one_add_oo_sq :
    hsEval (2 : ℚ) (1 / 2) (1 / 5) ≠ (1 + oo 2 (1 / 5)) ^ 2 := by
  rw [hsEval_two, oo_two]; norm_num

theorem hEval_ne_gibbs_two_mode :
    hEval (2 : ℚ) (1 / 2) (1 / 5) ≠ 1 / (1 - oo 2 (1 / 5) ^ 2) := by
  rw [hEval_two, oo_two]; norm_num

theorem hEval_ne_one_add_oo_sq :
    hEval (2 : ℚ) (1 / 2) (1 / 5) ≠ (1 + oo 2 (1 / 5)) ^ 2 := by
  rw [hEval_two, oo_two]; norm_num

end QOU.QuantumObservableUniverses.HQGap
