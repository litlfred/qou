import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# QOU.QuantumObservableUniverses.HilbertSeriesVertexWeight

Conjecture block `conj:hilbert-series-vertex-weight` (Conditional; never Derived;
no number is wired from it).

**Classical object.** The graded Hilbert (Molien) series of `Sym(V₂)`, `V₂` the
two-dimensional irreducible representation, is `∑ₙ (n+1) tⁿ = (1 − t)⁻²`; the
coefficient `n+1` is the dimension of the irrep of highest weight `n`.

**Quantum reading.** For `U_q(𝔰𝔩₂)` the coefficient of `tⁿ` is the quantum
dimension `[n+1]_q`, and the series is `1/((1 − q t)(1 − t/q))`. At `t = −o` it is
the series `∑ₙ (−1)ⁿ [n+1]_q oⁿ = 1/((1 + q o)(1 + o/q))`.

The unconditional statements below are theorems over a generic field (rule 7c, no
archimedean construct). The **conjecture** is the class
`HilbertSeriesVertexWeight`: that the one-sided weak-vertex weight, as a formal
series in `o`, has these coefficients. Its field `weight` is the weight being
identified; `coeff_weight` is the content. No measured value occurs.

LaTeX label: `conj:hilbert-series-vertex-weight`
-/

set_option autoImplicit false

namespace QOU.QuantumObservableUniverses

open PowerSeries

section Qnum

variable {K : Type*} [Field K]

/-- **Quantum integers** `[n]_q`, by the Chebyshev recursion
`[n+2] = [2][n+1] − [n]`, `[0] = 0`, `[1] = 1`, with `[2] = q + q⁻¹`. -/
def qnum (q : K) : ℕ → K
  | 0 => 0
  | 1 => 1
  | (n + 2) => (q + q⁻¹) * qnum q (n + 1) - qnum q n

theorem qnum_add_two (q : K) (n : ℕ) :
    qnum q (n + 2) = (q + q⁻¹) * qnum q (n + 1) - qnum q n := rfl

/-- Closed form: `[n]_q · (q − q⁻¹) = qⁿ − q⁻ⁿ` for `q ≠ 0`. -/
theorem qnum_mul_h {q : K} (hq : q ≠ 0) :
    ∀ n : ℕ, qnum q n * (q - q⁻¹) = q ^ n - (q⁻¹) ^ n
  | 0 => by simp [qnum]
  | 1 => by simp [qnum]
  | (n + 2) => by
    have h1 := qnum_mul_h hq (n + 1)
    have h0 := qnum_mul_h hq n
    have : qnum q (n + 2) * (q - q⁻¹) =
        (q + q⁻¹) * (qnum q (n + 1) * (q - q⁻¹)) - qnum q n * (q - q⁻¹) := by
      rw [qnum_add_two]; ring
    rw [this, h1, h0]
    have hqp : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
    linear_combination (q ^ n - (q⁻¹) ^ n) * hqp

/-- At `q = 1`, `[n]_1 = n`. -/
theorem qnum_one : ∀ n : ℕ, qnum (1 : K) n = n
  | 0 => by simp [qnum]
  | 1 => by simp [qnum]
  | (n + 2) => by
    have h1 := qnum_one (n + 1)
    have h0 := qnum_one n
    rw [qnum_add_two, h1, h0, inv_one]
    push_cast
    ring

/-- A decoy is false: over `ℚ`, `[3]_q` at `q = 2` is `21/4`, not the classical `3`.
So the classical coefficients `n + 1` are not the quantum ones. -/
example : qnum (2 : ℚ) 3 = 21 / 4 := by
  norm_num [qnum]

example : qnum (2 : ℚ) 3 ≠ 3 := by
  norm_num [qnum]

end Qnum

section Series

variable {K : Type*} [Field K]

/-- **The graded Hilbert series** `∑ₙ [n+1]_q tⁿ` of `Sym(V₂)` for `U_q(𝔰𝔩₂)`. -/
noncomputable def hilbertSeries (q : K) : PowerSeries K :=
  PowerSeries.mk fun n => qnum q (n + 1)

/-- The **one-sided signed series**: `hilbertSeries` at `t = −o`, so the coefficient of
`oⁿ` is `(−1)ⁿ [n+1]_q`. -/
noncomputable def signedHilbertSeries (q : K) : PowerSeries K :=
  PowerSeries.rescale (-1 : K) (hilbertSeries q)

theorem coeff_signedHilbertSeries (q : K) (n : ℕ) :
    coeff n (signedHilbertSeries q) = (-1) ^ n * qnum q (n + 1) := by
  simp [signedHilbertSeries, hilbertSeries, coeff_rescale]

/-- Coefficient recursion of the Hilbert series, abstracted from `q`. -/
theorem mul_aux (S : PowerSeries K) (a : K) (h0 : coeff 0 S = 1) (h1 : coeff 1 S = a)
    (key : ∀ n : ℕ, coeff (n + 2) S = a * coeff (n + 1) S - coeff n S) :
    S * (1 - C a * X + X ^ 2) = 1 := by
  have e : S * (1 - C a * X + X ^ 2) = S - C a * (S * X) + S * X ^ 2 := by ring
  rw [e]
  ext n
  rcases n with _ | _ | n
  · simpa [coeff_zero_eq_constantCoeff] using h0
  · simp [h0, h1, coeff_succ_mul_X, coeff_C_mul, coeff_mul_X_pow']
  · have h2 : coeff (n + 2) (S * X ^ 2) = coeff n S := by rw [coeff_mul_X_pow]
    have h3 : coeff (n + 2) (S * X) = coeff (n + 1) S := by
      rw [coeff_succ_mul_X]
    rw [map_add, map_sub, coeff_C_mul, h3, h2, key]
    simp

/-- **Generating-function identity.**
`(∑ₙ [n+1]_q tⁿ) · (1 − [2] t + t²) = 1` in `K⟦t⟧`. -/
theorem hilbertSeries_mul (q : K) :
    hilbertSeries q * (1 - C (q + q⁻¹) * X + X ^ 2) = 1 := by
  apply mul_aux
  · simp [hilbertSeries, qnum]
  · simp [hilbertSeries, qnum]
  · intro n
    simp only [hilbertSeries, coeff_mk]
    exact qnum_add_two q (n + 1)

/-- **Factorisation** `1 + [2] o + o² = (1 + q o)(1 + o/q)` for `q ≠ 0`, as an identity
in `K⟦o⟧` and, equivalently, in any commutative `K`-algebra. -/
theorem one_add_qtwo_add_sq {q : K} (hq : q ≠ 0) (o : K) :
    1 + (q + q⁻¹) * o + o ^ 2 = (1 + q * o) * (1 + o / q) := by
  field_simp
  ring

theorem series_factorisation {q : K} (hq : q ≠ 0) :
    (1 + C (q + q⁻¹) * X + X ^ 2 : PowerSeries K) = (1 + C q * X) * (1 + C q⁻¹ * X) := by
  have : (C q * C q⁻¹ : PowerSeries K) = 1 := by
    rw [← map_mul, mul_inv_cancel₀ hq, map_one]
  calc (1 + C (q + q⁻¹) * X + X ^ 2 : PowerSeries K)
      = 1 + C q * X + C q⁻¹ * X + (C q * C q⁻¹) * X ^ 2 := by
        rw [this, map_add]; ring
    _ = _ := by ring

theorem rescale_neg_one_C (a : K) : PowerSeries.rescale (-1 : K) (C a) = C a := by
  ext n
  simp only [coeff_rescale, coeff_C]
  split_ifs with h
  · subst h; simp
  · simp

/-- **The signed series is the inverse of `1 + [2] o + o²`.** -/
theorem signedHilbertSeries_mul (q : K) :
    signedHilbertSeries q * (1 + C (q + q⁻¹) * X + X ^ 2) = 1 := by
  have h := congrArg (PowerSeries.rescale (-1 : K)) (hilbertSeries_mul q)
  have e : PowerSeries.rescale (-1 : K) (1 - C (q + q⁻¹) * X + X ^ 2) =
      1 + C (q + q⁻¹) * X + X ^ 2 := by
    rw [map_add, map_sub, map_mul, map_pow, map_one, rescale_neg_one_C, rescale_X]
    simp only [map_neg, map_one]
    ring
  rw [map_mul, e, map_one] at h
  exact h

/-- **Product form (Molien).** `signedHilbertSeries · (1 + q o)(1 + o/q) = 1`. -/
theorem signedHilbertSeries_mul_fundamental {q : K} (hq : q ≠ 0) :
    signedHilbertSeries q * ((1 + C q * X) * (1 + C q⁻¹ * X)) = 1 := by
  rw [← series_factorisation hq]
  exact signedHilbertSeries_mul q

/-- **Classical limit.** At `q = 1` the signed series is the series of `(1 + o)⁻²`:
its coefficients are `(−1)ⁿ (n+1)` and it times `(1 + o)²` is `1`. -/
theorem signedHilbertSeries_one_coeff (n : ℕ) :
    coeff n (signedHilbertSeries (1 : K)) = (-1) ^ n * ((n : K) + 1) := by
  rw [coeff_signedHilbertSeries, qnum_one]
  push_cast
  rfl

theorem signedHilbertSeries_one_mul :
    signedHilbertSeries (1 : K) * (1 + X) ^ 2 = 1 := by
  have h := signedHilbertSeries_mul (1 : K)
  have e : (1 + C ((1 : K) + 1⁻¹) * X + X ^ 2 : PowerSeries K) = (1 + X) ^ 2 := by
    simp only [inv_one, map_add, map_one]
    ring
  rwa [e] at h

/-- **Evaluation-level factorisation.** If `o` satisfies `[2]·o = h` with `h = q − q⁻¹`
(as `o = (q² − 1)/(q² + 1)` does), then `1 + [2]o + o² = 1 + h + o²`. -/
theorem one_add_h_add_sq {q o : K} (ho : (q + q⁻¹) * o = q - q⁻¹) :
    1 + (q + q⁻¹) * o + o ^ 2 = 1 + (q - q⁻¹) + o ^ 2 := by
  rw [ho]

end Series

section Conjecture

variable (K : Type*) [Field K] (q : K)

/-- **Conjecture (Hilbert-series reading of the one-sided vertex weight).**
The one-sided weak-vertex weight, as a formal series `weight` in the hyperbolic
coordinate `o`, is the graded Hilbert series of `Sym(V₂)` for `U_q(𝔰𝔩₂)` at
`t = −o`: the coefficient of `oⁿ` is `(−1)ⁿ [n+1]_q`.

Content-bearing: `coeff_weight` is a coefficientwise statement, falsifiable for
each `n`; it is not satisfied by the classical coefficients `n + 1` once `q ≠ ±1`
(see `qnum` decoy examples). **No instance is asserted.** This is a conjecture
about the identification of `weight`; it is Conditional, never Derived. -/
class HilbertSeriesVertexWeight where
  /-- The one-sided vertex weight, as a series in `o`. -/
  weight : PowerSeries K
  /-- The coefficient of `oⁿ` is `(−1)ⁿ [n+1]_q`. -/
  coeff_weight : ∀ n : ℕ, coeff n weight = (-1) ^ n * qnum q (n + 1)

variable {K q}

/-- Under the conjecture the weight is the signed Hilbert series. -/
theorem weight_eq_signedHilbertSeries [h : HilbertSeriesVertexWeight K q] :
    h.weight = signedHilbertSeries q := by
  ext n
  rw [h.coeff_weight, coeff_signedHilbertSeries]

/-- **Conditional theorem (closed form).** Under `[HilbertSeriesVertexWeight K q]`,
`weight · (1 + [2] o + o²) = 1`, i.e. `weight = (1 + [2] o + o²)⁻¹`; at an
evaluation point with `[2] o = h` this is `1/(1 + h + o²)`. -/
theorem weight_mul_closed [h : HilbertSeriesVertexWeight K q] :
    h.weight * (1 + C (q + q⁻¹) * X + X ^ 2) = 1 := by
  rw [weight_eq_signedHilbertSeries]
  exact signedHilbertSeries_mul q

theorem weight_eq_inv [h : HilbertSeriesVertexWeight K q] :
    h.weight = (1 + C (q + q⁻¹) * X + X ^ 2 : PowerSeries K)⁻¹ := by
  rw [PowerSeries.eq_inv_iff_mul_eq_one]
  · exact weight_mul_closed
  · simp

/-- **Conditional theorem (fundamental weights).**
`weight · (1 + q o)(1 + o/q) = 1`. -/
theorem weight_mul_fundamental [h : HilbertSeriesVertexWeight K q] (hq : q ≠ 0) :
    h.weight * ((1 + C q * X) * (1 + C q⁻¹ * X)) = 1 := by
  rw [weight_eq_signedHilbertSeries]
  exact signedHilbertSeries_mul_fundamental hq

/-- **Equivalence of the two forms.** A series `w` has the coefficients
`(−1)ⁿ [n+1]_q` iff it is the inverse of `(1 + q o)(1 + o/q)`: the coefficient form
and the Molien product form are one statement. -/
theorem coeff_form_iff_molien_form {q : K} (hq : q ≠ 0) (w : PowerSeries K) :
    (∀ n : ℕ, coeff n w = (-1) ^ n * qnum q (n + 1)) ↔
      w * ((1 + C q * X) * (1 + C q⁻¹ * X)) = 1 := by
  constructor
  · intro hc
    have : w = signedHilbertSeries q := by
      ext n; rw [hc, coeff_signedHilbertSeries]
    rw [this]; exact signedHilbertSeries_mul_fundamental hq
  · intro hm n
    have hs := signedHilbertSeries_mul_fundamental hq
    have hu : (1 + C q * X) * (1 + C q⁻¹ * X) ≠ (0 : PowerSeries K) := by
      intro h0
      have := congrArg (constantCoeff) h0
      simp at this
    have : w = signedHilbertSeries q := by
      have := hm.trans hs.symm
      exact mul_right_cancel₀ hu this
    rw [this, coeff_signedHilbertSeries]

end Conjecture

end QOU.QuantumObservableUniverses
