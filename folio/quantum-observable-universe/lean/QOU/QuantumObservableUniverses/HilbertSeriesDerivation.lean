import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# QOU.QuantumObservableUniverses.HilbertSeriesDerivation

Derivation attempt for `conj:hilbert-series-vertex-weight` (Conditional, never Derived).
All statements are over a generic field (rule 7c). No measured value occurs. Nothing here
asserts an instance of `HilbertSeriesVertexWeight`; it separates what the axioms give
from what they do not.

Axiom-level (proved here):
* `pieri_forces_qnum`: Pieri/fusion `[2] d_n = d_{n+1} + d_{n-1}` with `d_0 = 1`, `d_1 = [2]`
  forces `d_n = [n+1]_q` (the one-row blocks, 2-row truncation).
* `fusionSeries_mul`: with `qdim Λ²V = c`, `(Σ d_n tⁿ)(1 - [2] t + c t²) = 1`.
  The `o²` term is exactly `qdim Λ²V`, equal to `1` by the 2-row truncation.
* `hecke_series_mul`: the Molien series of the Hecke-generator eigenvalues is a DIFFERENT
  series, `1/(1 - h t - t²)`; `hecke_eq_weight_series` relates it to the K-weight series at `q/j`,
  `j² = -1`.

Not axiom-level (proved as negatives/structure):
* `qnum_neg`, `qnum_inv`: `[n+1]_{-q} = (-1)ⁿ[n+1]_q`, `[n]_{1/q} = [n]_q`.
* `hq_not_function_of_o`: `o(-q) = o(q)` but `1+h+o²` changes sign of `h`.
* `hq_not_character`: `H_{qq'} ≠ H_q H_{q'}` at `o'' = o ⊕ o'` (exact counterexample over `ℚ`).
-/

set_option autoImplicit false

namespace QOU.QuantumObservableUniverses.HQDerivation

open PowerSeries

section Qnum

variable {K : Type*} [Field K]

/-- Quantum integers by the Chebyshev recursion. -/
def qn (q : K) : ℕ → K
  | 0 => 0
  | 1 => 1
  | (n + 2) => (q + q⁻¹) * qn q (n + 1) - qn q n

theorem qn_add_two (q : K) (n : ℕ) :
    qn q (n + 2) = (q + q⁻¹) * qn q (n + 1) - qn q n := rfl

/-- Bar invariance: `[n]_{1/q} = [n]_q`. -/
theorem qn_inv (q : K) : ∀ n : ℕ, qn q⁻¹ n = qn q n
  | 0 => rfl
  | 1 => rfl
  | (n + 2) => by
    rw [qn_add_two, qn_add_two, qn_inv q (n + 1), qn_inv q n, inv_inv, add_comm]

/-- Sign twist: `[n]_{-q} = (-1)^{n+1} [n]_q`. -/
theorem qn_neg (q : K) : ∀ n : ℕ, qn (-q) n = (-1) ^ (n + 1) * qn q n
  | 0 => by simp [qn]
  | 1 => by simp [qn]
  | (n + 2) => by
    rw [qn_add_two, qn_add_two, qn_neg q (n + 1), qn_neg q n, inv_neg]
    ring

/-- `[n+1]_{-q} = (-1)ⁿ [n+1]_q`. -/
theorem qn_succ_neg (q : K) (n : ℕ) : qn (-q) (n + 1) = (-1) ^ n * qn q (n + 1) := by
  rw [qn_neg]; ring

end Qnum

section Fusion

variable {K : Type*} [Field K]

/-- **Pieri/fusion forces the quantum integers.** If the one-row block dimensions satisfy
`d 0 = 1`, `d 1 = [2]` and `[2] d_{n+1} = d_{n+2} + d_n` (tensoring with `V` adds or removes a box,
the 2-row truncation having identified the height-2 column with the trivial rep), then
`d n = [n+1]_q`. -/
theorem pieri_forces_qnum (q : K) (d : ℕ → K) (h0 : d 0 = 1) (h1 : d 1 = q + q⁻¹)
    (pieri : ∀ n, d (n + 2) = (q + q⁻¹) * d (n + 1) - d n) :
    ∀ n, d n = qn q (n + 1) ∧ d (n + 1) = qn q (n + 2) := by
  intro n
  induction n with
  | zero => exact ⟨by simp [h0, qn], by simp [h1, qn]⟩
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    rw [pieri n, ih.1, ih.2]; rfl

/-- Generalised recursion series: `e (n+2) = a e (n+1) - c e n`, `e 0 = 1`, `e 1 = a`
gives `(Σ eₙ tⁿ)(1 - a t + c t²) = 1`. Here `c` is the q-dimension of `Λ²V`. -/
theorem fusionSeries_mul {R : Type*} [CommRing R] (a c : R) (e : ℕ → R) (h0 : e 0 = 1)
    (h1 : e 1 = a) (key : ∀ n, e (n + 2) = a * e (n + 1) - c * e n) :
    PowerSeries.mk e * (1 - C a * X + C c * X ^ 2) = 1 := by
  have ex : PowerSeries.mk e * (1 - C a * X + C c * X ^ 2) =
      PowerSeries.mk e - C a * (PowerSeries.mk e * X) + C c * (PowerSeries.mk e * X ^ 2) := by
    ring
  rw [ex]
  ext n
  rcases n with _ | _ | n
  · simp [h0]
  · simp [h0, h1, coeff_succ_mul_X, coeff_mul_X_pow']
  · have h2 : coeff (n + 2) (PowerSeries.mk e * X ^ 2) = e n := by
      rw [coeff_mul_X_pow]; simp
    have h3 : coeff (n + 2) (PowerSeries.mk e * X) = e (n + 1) := by
      rw [coeff_succ_mul_X]; simp
    rw [map_add, map_sub, coeff_C_mul, coeff_C_mul, h3, h2]
    simp [key]

/-- With `c = 1` (2-row truncation: `qdim Λ²V = 1`) and `a = [2]`: the Sym series. -/
theorem symSeries_mul (q : K) :
    PowerSeries.mk (fun n => qn q (n + 1)) * (1 - C (q + q⁻¹) * X + C 1 * X ^ 2) = 1 := by
  apply fusionSeries_mul
  · simp [qn]
  · simp [qn]
  · intro n; simp only [one_mul]; exact qn_add_two q (n + 1)

end Fusion

section Hecke

variable {K : Type*} [Field K]

/-- Complete symmetric functions of the two Hecke-generator eigenvalues `q, -q⁻¹`:
`p₀ = 1`, `p₁ = h`, `p_{n+2} = h p_{n+1} + p_n` (from `σ² = hσ + 1`). -/
def hp (q : K) : ℕ → K
  | 0 => 1
  | 1 => q - q⁻¹
  | (n + 2) => (q - q⁻¹) * hp q (n + 1) + hp q n

/-- The Hecke-eigenvalue Molien series is `1/(1 - h t - t²)`; this is NOT the K-weight series. -/
theorem hecke_series_mul (q : K) :
    PowerSeries.mk (hp q) * (1 - C (q - q⁻¹) * X + C (-1) * X ^ 2) = 1 := by
  apply fusionSeries_mul
  · simp [hp]
  · simp [hp]
  · intro n; simp [hp]

/-- Relation to the K-weight series: for `j² = -1`, `hp q n = jⁿ [n+1]_{q/j}`. -/
theorem hecke_eq_weight_series (q j : K) (hj : j ^ 2 = -1) :
    ∀ n, hp q n = j ^ n * qn (q / j) (n + 1) ∧
      hp q (n + 1) = j ^ (n + 1) * qn (q / j) (n + 2) := by
  have hj0 : j ≠ 0 := by rintro rfl; simp at hj
  have hjinv : j⁻¹ = -j := by
    field_simp; linear_combination hj
  have hs : (q / j + (q / j)⁻¹) * j = q - q⁻¹ := by
    rcases eq_or_ne q 0 with rfl | hq
    · simp
    · rw [inv_div, add_mul, div_mul_cancel₀ q hj0]
      have : j / q * j = j ^ 2 * q⁻¹ := by ring
      rw [this, hj]; ring
  intro n
  induction n with
  | zero => exact ⟨by simp [hp, qn], by simp only [hp, qn, zero_add, pow_one, mul_one, sub_zero]; rw [mul_comm]; exact hs.symm⟩
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    have e1 : hp q (n + 2) = (q - q⁻¹) * hp q (n + 1) + hp q n := rfl
    have h3 : qn (q / j) (n + 1 + 2) =
        ((q / j) + (q / j)⁻¹) * qn (q / j) (n + 2) - qn (q / j) (n + 1) := qn_add_two _ (n + 1)
    have hp2 : j ^ (n + 2) = - j ^ n := by
      rw [pow_add, hj]; ring
    rw [e1, ih.1, ih.2, show n + 1 + 1 = n + 2 from rfl, h3, ← hs, hp2]
    linear_combination (((q / j) + (q / j)⁻¹) * j ^ n * qn (q / j) (n + 2)) * hj

end Hecke

section Weight

variable {K : Type*} [Field K]

/-- The hyperbolic coordinate `o = (q²-1)/(q²+1)`. -/
def oo (q : K) : K := (q ^ 2 - 1) / (q ^ 2 + 1)

/-- `H_q` at the evaluation point: `1 + h + o²`. -/
def hEval (q : K) : K := 1 + (q - q⁻¹) + oo q ^ 2

theorem oo_neg (q : K) : oo (-q) = oo q := by simp [oo]

theorem oo_inv {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) : oo q⁻¹ = - oo q := by
  unfold oo
  have : (q⁻¹) ^ 2 + 1 ≠ 0 := by
    have : (q⁻¹) ^ 2 + 1 = (1 + q ^ 2) / q ^ 2 := by field_simp
    rw [this]; exact div_ne_zero (by rwa [add_comm]) (pow_ne_zero 2 hq)
  rw [neg_div', div_eq_div_iff this h1]
  field_simp
  ring

/-- `[2]·o = h`. -/
theorem two_mul_oo {q : K} (hq : q ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    (q + q⁻¹) * oo q = q - q⁻¹ := by
  unfold oo; field_simp

/-- `1 + o = 2q²/(q²+1)`. -/
theorem one_add_oo {q : K} (h1 : q ^ 2 + 1 ≠ 0) : 1 + oo q = 2 * q ^ 2 / (q ^ 2 + 1) := by
  unfold oo; field_simp; ring

/-- **Negative: `H_q` is not a function of `o` alone.** `o(-q) = o(q)` but
`hEval (-q) - hEval q = -2h`, nonzero when `2 ≠ 0` and `q² ≠ 1`. So H_q is not a function on
the hyperbolic-FGL coordinate; it needs the bar-odd datum `h` (equivalently the sign of `q`). -/
theorem hq_not_function_of_o {q : K} (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) (hq1 : q ^ 2 ≠ 1) :
    oo (-q) = oo q ∧ hEval (-q) ≠ hEval q := by
  refine ⟨oo_neg q, ?_⟩
  intro h
  unfold hEval at h
  rw [oo_neg, inv_neg] at h
  have : (2 : K) * (q - q⁻¹) = 0 := by linear_combination -h
  have hh : q - q⁻¹ = 0 := (mul_eq_zero.mp this).resolve_left h2
  apply hq1
  field_simp at hh
  linear_combination hh

/-- **Negative: `H_q` is not multiplicative under the hyperbolic law.**
At `q = 2`, `q' = 3` (so `o = 3/5`, `o' = 4/5`, `o ⊕ o' = 35/37 = o(6)`),
`H_6 ≠ H_2 · H_3`. -/
theorem hq_not_character :
    oo (6 : ℚ) = ((3 : ℚ) / 5 + 4 / 5) / (1 + (3 / 5) * (4 / 5)) ∧ oo (2 : ℚ) = 3 / 5 ∧
      oo (3 : ℚ) = 4 / 5 ∧ hEval (6 : ℚ) ≠ hEval 2 * hEval 3 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [oo, hEval]

/-- Bar-evenness of the left-right product at evaluation level:
`hEval q * hEval (-q)` is invariant under `q ↦ -q` (trivially) and
`hEval (-q) = 1 - h + o²` is the left twin. -/
theorem hEval_neg {q : K} : hEval (-q) = 1 - (q - q⁻¹) + oo q ^ 2 := by
  unfold hEval; rw [oo_neg, inv_neg]; ring

end Weight

end QOU.QuantumObservableUniverses.HQDerivation

