import QOU.QuantumObservableUniverses.HilbertSeriesDerivation
import QOU.Nuclear.VertexFactorNotHilbertSeries

/-!
# The graded Hilbert series of the symmetric powers of the doublet

`prop:hilbert-series-symmetric-powers`. Over a commutative ring with `q qi = 1`, the series with
the coefficients `[n+1]_q` is the inverse of `1 - (q + qi) t + t²`. With `t = -o` it is the inverse of
`(1 + q o)(1 + qi o)`, and the coefficients and the product determine each other.

* `signed_iff`: a series `w` has the coefficients `(-1)ⁿ [n+1]_q` if and only if
  `w (1 + q o)(1 + qi o) = 1`.
* `qn_one`: at `q = 1` the coefficient `[n]` is `n`.
* `vertex_pair_ne`: if the factor `(1+o)⁻²` of a pair of legs that are both up has the first
  coefficient `-[2]`, then `(q - 1)² = 0`.

No field, no fractions and no archimedean number.

Ref: [leitner2026] prop:hilbert-series-symmetric-powers
-/

set_option autoImplicit false

namespace QOU.QuantumObservableUniverses.HilbertSeriesSymmetricPowers

open PowerSeries QOU.QuantumObservableUniverses.HQDerivation

variable {R : Type*} [CommRing R]

/-- At `q = 1` the quantum integer `[n]` is `n`. -/
theorem qn_one : ∀ n : ℕ, qn (1 : R) 1 n = n
  | 0 => by simp [qn]
  | 1 => by simp [qn]
  | (n + 2) => by
    rw [qn_add_two, qn_one (n + 1), qn_one n]
    push_cast
    ring

/-- The signed series: the coefficient of `oⁿ` is `(-1)ⁿ [n+1]_q`. -/
def signed (q qi : R) : PowerSeries R := PowerSeries.mk fun n => (-1) ^ n * qn q qi (n + 1)

/-- `1 - [2] t + t²` is `(1 - q t)(1 - qi t)`. -/
theorem quadratic_factor (q qi : R) (hq : q * qi = 1) :
    (1 - C (q + qi) * X + X ^ 2 : PowerSeries R) = (1 - C q * X) * (1 - C qi * X) := by
  have h : (C q * C qi : PowerSeries R) = 1 := by rw [← map_mul, hq, map_one]
  rw [map_add]
  linear_combination (-(X ^ 2 : PowerSeries R)) * h

/-- The signed series is an inverse of `(1 + q o)(1 + qi o)`. -/
theorem signed_mul (q qi : R) (hq : q * qi = 1) :
    signed q qi * ((1 + C q * X) * (1 + C qi * X)) = 1 := by
  have h : (C q * C qi : PowerSeries R) = 1 := by rw [← map_mul, hq, map_one]
  have e : (1 + C q * X) * (1 + C qi * X) =
      1 - C (-(q + qi)) * X + C (1 : R) * X ^ 2 := by
    rw [map_neg, map_add, map_one]
    linear_combination ((X ^ 2 : PowerSeries R)) * h
  rw [e]
  have := fusionSeries_mul (-(q + qi)) (1 : R) (fun n => (-1) ^ n * qn q qi (n + 1))
    (by simp [qn]) (by simp [qn])
    (by intro n; simp only [qn_add_two]; ring)
  simpa [signed] using this

/-- **The coefficients and the product determine each other.** -/
theorem signed_iff (q qi : R) (hq : q * qi = 1) (w : PowerSeries R) :
    (∀ n : ℕ, coeff n w = (-1) ^ n * qn q qi (n + 1)) ↔
      w * ((1 + C q * X) * (1 + C qi * X)) = 1 := by
  have hs := signed_mul q qi hq
  constructor
  · intro hc
    have : w = signed q qi := by ext n; rw [hc, signed, coeff_mk]
    rw [this, hs]
  · intro hw n
    have : w = signed q qi := by
      linear_combination signed q qi * hw - w * hs
    rw [this, signed, coeff_mk]

/-- **The series of the doublet.** Four facts over a commutative ring with `q qi = 1`: the generating
function, its product form, the equivalence of the signed coefficients with the product, and the
classical value of the coefficients. -/
theorem hilbert_series_symmetric_powers (q qi : R) (hq : q * qi = 1) :
    (PowerSeries.mk fun n => qn q qi (n + 1)) * (1 - C (q + qi) * X + X ^ 2) = 1 ∧
    (PowerSeries.mk fun n => qn q qi (n + 1)) * ((1 - C q * X) * (1 - C qi * X)) = 1 ∧
    (∀ w : PowerSeries R, (∀ n : ℕ, coeff n w = (-1) ^ n * qn q qi (n + 1)) ↔
      w * ((1 + C q * X) * (1 + C qi * X)) = 1) ∧
    (∀ n : ℕ, qn (1 : R) 1 n = n) ∧
    (∀ w : PowerSeries R, w * (1 + X) ^ 2 = 1 → coeff 1 w = -(q + qi) → (q - 1) ^ 2 = 0) :=
  have hg : (PowerSeries.mk fun n => qn q qi (n + 1)) * (1 - C (q + qi) * X + X ^ 2) = 1 := by
    simpa using symSeries_mul q qi
  ⟨hg, by rw [← quadratic_factor q qi hq]; exact hg,
    signed_iff q qi hq, qn_one,
    fun w hw hc => QOU.Nuclear.VertexFactorNotHilbertSeries.conjecture_forces_one q qi hq w hw hc⟩

/-- The hypotheses hold away from `q = 1`, and there the quantum integer is not the classical one:
`[3]` at `q = 2` in `ℤ/7` is `0`, not `3`. -/
example : (2 : ZMod 7) * 4 = 1 ∧ qn (2 : ZMod 7) 4 3 = 0 ∧ (3 : ZMod 7) ≠ 0 := by decide

end QOU.QuantumObservableUniverses.HilbertSeriesSymmetricPowers
