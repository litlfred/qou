import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Algebra.Ring.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# QOU.QuantumObservableUniverses.HilbertSeriesDerivation

Derivation attempt for `conj:hilbert-series-vertex-weight` (Conditional, never Derived).
All statements are over a generic commutative ring `R` (rule 7c): `q⁻¹` is an explicit
`qi : R` with `hq : q * qi = 1`, and `(q²+1)⁻¹` is an explicit `ui : R` with `hu : (q²+1) * ui = 1`. No measured value occurs. Nothing here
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
* `qn_neg`, `qn_inv`: `[n+1]_{-q} = (-1)ⁿ[n+1]_q`, `[n]_{1/q} = [n]_q`
  (the pair `(q, qi)` is swapped, resp. negated).
* `hq_not_function_of_o`: `o(-q) = o(q)` but `1+h+o²` changes sign of `h`.
* `hq_not_character`: `H_{qq'} ≠ H_q H_{q'}` at `o'' = o ⊕ o'` (exact counterexample over `ℚ`).
-/

set_option autoImplicit false

namespace QOU.QuantumObservableUniverses.HQDerivation

open PowerSeries

variable {R : Type*} [CommRing R]

section Qnum

/-- Quantum integers by the Chebyshev recursion, with `qi` standing for `q⁻¹`. -/
def qn (q qi : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | (n + 2) => (q + qi) * qn q qi (n + 1) - qn q qi n

theorem qn_add_two (q qi : R) (n : ℕ) :
    qn q qi (n + 2) = (q + qi) * qn q qi (n + 1) - qn q qi n := rfl

/-- Bar invariance: `[n]_{1/q} = [n]_q` (the pair `(q, qi)` is swapped). -/
theorem qn_inv (q qi : R) : ∀ n : ℕ, qn qi q n = qn q qi n
  | 0 => rfl
  | 1 => rfl
  | (n + 2) => by
    rw [qn_add_two, qn_add_two, qn_inv q qi (n + 1), qn_inv q qi n, add_comm]

/-- Sign twist: `[n]_{-q} = (-1)^{n+1} [n]_q` (the pair becomes `(-q, -qi)`). -/
theorem qn_neg (q qi : R) : ∀ n : ℕ, qn (-q) (-qi) n = (-1) ^ (n + 1) * qn q qi n
  | 0 => by simp [qn]
  | 1 => by simp [qn]
  | (n + 2) => by
    rw [qn_add_two, qn_add_two, qn_neg q qi (n + 1), qn_neg q qi n]
    ring

/-- `[n+1]_{-q} = (-1)ⁿ [n+1]_q`. -/
theorem qn_succ_neg (q qi : R) (n : ℕ) :
    qn (-q) (-qi) (n + 1) = (-1) ^ n * qn q qi (n + 1) := by
  rw [qn_neg]; ring

end Qnum

section Fusion

/-- **Pieri/fusion forces the quantum integers.** If the one-row block dimensions satisfy
`d 0 = 1`, `d 1 = [2]` and `[2] d_{n+1} = d_{n+2} + d_n` (tensoring with `V` adds or removes a box,
the 2-row truncation having identified the height-2 column with the trivial rep), then
`d n = [n+1]_q`. -/
theorem pieri_forces_qnum (q qi : R) (d : ℕ → R) (h0 : d 0 = 1) (h1 : d 1 = q + qi)
    (pieri : ∀ n, d (n + 2) = (q + qi) * d (n + 1) - d n) :
    ∀ n, d n = qn q qi (n + 1) ∧ d (n + 1) = qn q qi (n + 2) := by
  intro n
  induction n with
  | zero => exact ⟨by simp [h0, qn], by simp [h1, qn]⟩
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    rw [pieri n, ih.1, ih.2]; rfl

/-- Generalised recursion series: `e (n+2) = a e (n+1) - c e n`, `e 0 = 1`, `e 1 = a`
gives `(Σ eₙ tⁿ)(1 - a t + c t²) = 1`. Here `c` is the q-dimension of `Λ²V`. -/
theorem fusionSeries_mul (a c : R) (e : ℕ → R) (h0 : e 0 = 1)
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
theorem symSeries_mul (q qi : R) :
    PowerSeries.mk (fun n => qn q qi (n + 1)) * (1 - C (q + qi) * X + C 1 * X ^ 2) = 1 := by
  apply fusionSeries_mul
  · simp [qn]
  · simp [qn]
  · intro n; simp only [one_mul]; exact qn_add_two q qi (n + 1)

end Fusion

section Hecke

/-- Complete symmetric functions of the two Hecke-generator eigenvalues `q, -q⁻¹`:
`p₀ = 1`, `p₁ = h`, `p_{n+2} = h p_{n+1} + p_n` (from `σ² = hσ + 1`), `h = q - qi`. -/
def hp (q qi : R) : ℕ → R
  | 0 => 1
  | 1 => q - qi
  | (n + 2) => (q - qi) * hp q qi (n + 1) + hp q qi n

/-- The Hecke-eigenvalue Molien series is `1/(1 - h t - t²)`; this is NOT the K-weight series. -/
theorem hecke_series_mul (q qi : R) :
    PowerSeries.mk (hp q qi) * (1 - C (q - qi) * X + C (-1) * X ^ 2) = 1 := by
  apply fusionSeries_mul
  · simp [hp]
  · simp [hp]
  · intro n; simp [hp]

/-- Relation to the K-weight series: for `j² = -1`, `hp q qi n = jⁿ [n+1]_{q/j}`. Here
`q/j = -(q j)` and its inverse is `j qi`, since `j⁻¹ = -j`. -/
theorem hecke_eq_weight_series (q qi j : R) (hj : j ^ 2 = -1) :
    ∀ n, hp q qi n = j ^ n * qn (-(q * j)) (j * qi) (n + 1) ∧
      hp q qi (n + 1) = j ^ (n + 1) * qn (-(q * j)) (j * qi) (n + 2) := by
  have hs : ((-(q * j)) + j * qi) * j = q - qi := by
    linear_combination (qi - q) * hj
  intro n
  induction n with
  | zero =>
    refine ⟨by simp [hp, qn], ?_⟩
    simp only [hp, qn, zero_add, pow_one, mul_one, sub_zero]
    rw [mul_comm]; exact hs.symm
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    have e1 : hp q qi (n + 2) = (q - qi) * hp q qi (n + 1) + hp q qi n := rfl
    have h3 : qn (-(q * j)) (j * qi) (n + 1 + 2) =
        ((-(q * j)) + j * qi) * qn (-(q * j)) (j * qi) (n + 2) -
          qn (-(q * j)) (j * qi) (n + 1) := qn_add_two _ _ (n + 1)
    rw [e1, ih.1, ih.2, show n + 1 + 1 = n + 2 from rfl, h3]
    linear_combination (-(j ^ (n + 1) * qn (-(q * j)) (j * qi) (n + 2))) * hs
      + (j ^ n * qn (-(q * j)) (j * qi) (n + 1)) * hj

end Hecke

section Weight

/-- The hyperbolic coordinate `o = (q²-1)/(q²+1)`, with `ui` standing for `(q²+1)⁻¹`. -/
def oo (q ui : R) : R := (q ^ 2 - 1) * ui

/-- `H_q` at the evaluation point: `1 + h + o²`. -/
def hEval (q qi ui : R) : R := 1 + (q - qi) + oo q ui ^ 2

theorem oo_neg (q ui : R) : oo (-q) ui = oo q ui := by simp [oo]

/-- Bar flip: `o(1/q) = -o(q)`; `ui'` is the inverse of `qi² + 1`. -/
theorem oo_inv {q qi ui ui' : R} (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1)
    (hu' : (qi ^ 2 + 1) * ui' = 1) : oo qi ui' = - oo q ui := by
  have e : ui' = q ^ 2 * ui := by
    linear_combination (-ui') * hu + (ui * q ^ 2) * hu' - (ui * ui' * (1 + q * qi)) * hq
  unfold oo
  rw [e]
  linear_combination (ui * (q * qi + 1)) * hq

/-- `[2]·o = h`. -/
theorem two_mul_oo {q qi ui : R} (hq : q * qi = 1) (hu : (q ^ 2 + 1) * ui = 1) :
    (q + qi) * oo q ui = q - qi := by
  unfold oo
  linear_combination (2 * q * ui) * hq + (q - qi) * hu

/-- `1 + o = 2q²/(q²+1)`. -/
theorem one_add_oo {q ui : R} (hu : (q ^ 2 + 1) * ui = 1) :
    1 + oo q ui = 2 * q ^ 2 * ui := by
  unfold oo; linear_combination (-1) * hu

/-- **Negative: `H_q` is not a function of `o` alone.** `o(-q) = o(q)` but
`hEval (-q) - hEval q = -2h`, nonzero when `2 ≠ 0` and `q² ≠ 1`. So H_q is not a function on
the hyperbolic-FGL coordinate; it needs the bar-odd datum `h` (equivalently the sign of `q`). -/
theorem hq_not_function_of_o [IsDomain R] {q qi ui : R} (hq : q * qi = 1) (h2 : (2 : R) ≠ 0)
    (hq1 : q ^ 2 ≠ 1) :
    oo (-q) ui = oo q ui ∧ hEval (-q) (-qi) ui ≠ hEval q qi ui := by
  refine ⟨oo_neg q ui, ?_⟩
  intro h
  unfold hEval at h
  rw [oo_neg] at h
  have : (2 : R) * (q - qi) = 0 := by linear_combination -h
  have hh : q - qi = 0 := (mul_eq_zero.mp this).resolve_left h2
  apply hq1
  linear_combination q * hh + hq

/-- **Negative: `H_q` is not multiplicative under the hyperbolic law.**
At `q = 2`, `q' = 3` (so `o = 3/5`, `o' = 4/5`, `o ⊕ o' = 35/37 = o(6)`),
`H_6 ≠ H_2 · H_3`. -/
theorem hq_not_character :
    oo (6 : ℚ) (1 / 37) = ((3 : ℚ) / 5 + 4 / 5) / (1 + (3 / 5) * (4 / 5)) ∧
      oo (2 : ℚ) (1 / 5) = 3 / 5 ∧
      oo (3 : ℚ) (1 / 10) = 4 / 5 ∧
      hEval (6 : ℚ) (1 / 6) (1 / 37) ≠ hEval 2 (1 / 2) (1 / 5) * hEval 3 (1 / 3) (1 / 10) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [oo, hEval]

/-- Bar-evenness of the left-right product at evaluation level:
`hEval (-q) = 1 - h + o²` is the left twin. -/
theorem hEval_neg {q qi ui : R} : hEval (-q) (-qi) ui = 1 - (q - qi) + oo q ui ^ 2 := by
  unfold hEval; rw [oo_neg]; ring

end Weight

end QOU.QuantumObservableUniverses.HQDerivation
