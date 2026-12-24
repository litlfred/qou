/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Four-Strand Vertex Energy Rational Weights in `H₄(q)`

Algebraic Jimbo `R`-matrix generators `s1`, `s2`, `s3` on the 6-dimensional weight-zero
subspace of `V^{⊗ 4}` (`uudd, udud, uddu, duud, dudu, dduu`) over any `[Field R]`, together
with the rational Young-channel summed weights `wInit`, `wFinal` and their cleared ordered-field
inequalities (`one_lt_ratio`, `ratio_sub_one_eq`, `ratio_lt_sq`) over any ordered field
`[Field K] [LinearOrder K] [IsStrictOrderedRing K]`.

The real-logarithm corollaries (`log_ratio_le`, `log_ratio_lt_cell`) live behind the analytic
boundary in `QOU.Transcendental.MathlibExt.H4VertexEnergyReal`.
-/

set_option autoImplicit false

namespace H4VertexEnergy

open Matrix

section Generic

variable {R : Type*} [CommRing R]

/-- `Ř` on strands 1, 2, where `h` stands for `q - q⁻¹`. -/
def s1 (q h : R) : Matrix (Fin 6) (Fin 6) R :=
  !![q, 0, 0, 0, 0, 0; 0, 0, 0, 1, 0, 0; 0, 0, 0, 0, 1, 0;
     0, 1, 0, h, 0, 0; 0, 0, 1, 0, h, 0; 0, 0, 0, 0, 0, q]

/-- `Ř` on strands 2, 3. -/
def s2 (q h : R) : Matrix (Fin 6) (Fin 6) R :=
  !![0, 1, 0, 0, 0, 0; 1, h, 0, 0, 0, 0; 0, 0, q, 0, 0, 0;
     0, 0, 0, q, 0, 0; 0, 0, 0, 0, 0, 1; 0, 0, 0, 0, 1, h]

/-- `Ř` on strands 3, 4. -/
def s3 (q h : R) : Matrix (Fin 6) (Fin 6) R :=
  !![q, 0, 0, 0, 0, 0; 0, 0, 1, 0, 0, 0; 0, 1, h, 0, 0, 0;
     0, 0, 0, 0, 1, 0; 0, 0, 0, 1, h, 0; 0, 0, 0, 0, 0, q]

variable (q h : R) (hH : q ^ 2 = h * q + 1)
include hH

/-- Quadratic Hecke relation `(s₁)² = h s₁ + 1`. -/
theorem hecke1 : s1 q h * s1 q h = h • s1 q h + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s1, Matrix.mul_apply, Fin.sum_univ_succ] <;>
    first | ring1 | linear_combination hH

/-- Quadratic Hecke relation `(s₂)² = h s₂ + 1`. -/
theorem hecke2 : s2 q h * s2 q h = h • s2 q h + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s2, Matrix.mul_apply, Fin.sum_univ_succ] <;>
    first | ring1 | linear_combination hH

/-- Quadratic Hecke relation `(s₃)² = h s₃ + 1`. -/
theorem hecke3 : s3 q h * s3 q h = h • s3 q h + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s3, Matrix.mul_apply, Fin.sum_univ_succ] <;>
    first | ring1 | linear_combination hH

/-- Product matrix `m12 = s₁ s₂`. -/
def m12 (q h : R) : Matrix (Fin 6) (Fin 6) R :=
  !![0, q, 0, 0, 0, 0;
     0, 0, 0, q, 0, 0;
     0, 0, 0, 0, 0, 1;
     1, h, 0, h*q, 0, 0;
     0, 0, q, 0, 0, h;
     0, 0, 0, 0, q, h*q]

/-- Product matrix `m121 = s₁ s₂ s₁`. -/
def m121 (q h : R) : Matrix (Fin 6) (Fin 6) R :=
  !![0, 0, 0, q, 0, 0;
     0, q, 0, h*q, 0, 0;
     0, 0, 0, 0, 0, q;
     q, h*q, 0, h^2*q + h, 0, 0;
     0, 0, 0, 0, q, h*q;
     0, 0, q, 0, h*q, h*q^2]

/-- Product matrix `m21 = s₂ s₁`. -/
def m21 (q h : R) : Matrix (Fin 6) (Fin 6) R :=
  !![0, 0, 0, 1, 0, 0;
     q, 0, 0, h, 0, 0;
     0, 0, 0, 0, q, 0;
     0, q, 0, h*q, 0, 0;
     0, 0, 0, 0, 0, q;
     0, 0, 1, 0, h, h*q]

/-- Product matrix `m212 = s₂ s₁ s₂`. -/
def m212 (q h : R) : Matrix (Fin 6) (Fin 6) R :=
  !![0, 0, 0, q, 0, 0;
     0, q, 0, h*q, 0, 0;
     0, 0, 0, 0, 0, q;
     q, h*q, 0, h*q^2, 0, 0;
     0, 0, 0, 0, q, h*q;
     0, 0, q, 0, h*q, h^2*q + h]

/-- Product matrix `m23 = s₂ s₃`. -/
def m23 (q h : R) : Matrix (Fin 6) (Fin 6) R :=
  !![0, 0, 1, 0, 0, 0;
     q, 0, h, 0, 0, 0;
     0, q, h*q, 0, 0, 0;
     0, 0, 0, 0, q, 0;
     0, 0, 0, 0, 0, q;
     0, 0, 0, 1, h, h*q]

/-- Product matrix `m232 = s₂ s₃ s₂`. -/
def m232 (q h : R) : Matrix (Fin 6) (Fin 6) R :=
  !![0, 0, q, 0, 0, 0;
     0, q, h*q, 0, 0, 0;
     q, h*q, h*q^2, 0, 0, 0;
     0, 0, 0, 0, 0, q;
     0, 0, 0, 0, q, h*q;
     0, 0, 0, q, h*q, h^2*q + h]

/-- Product matrix `m32 = s₃ s₂`. -/
def m32 (q h : R) : Matrix (Fin 6) (Fin 6) R :=
  !![0, q, 0, 0, 0, 0;
     0, 0, q, 0, 0, 0;
     1, h, h*q, 0, 0, 0;
     0, 0, 0, 0, 0, 1;
     0, 0, 0, q, 0, h;
     0, 0, 0, 0, q, h*q]

/-- Product matrix `m323 = s₃ s₂ s₃`. -/
def m323 (q h : R) : Matrix (Fin 6) (Fin 6) R :=
  !![0, 0, q, 0, 0, 0;
     0, q, h*q, 0, 0, 0;
     q, h*q, h^2*q + h, 0, 0, 0;
     0, 0, 0, 0, 0, q;
     0, 0, 0, 0, q, h*q;
     0, 0, 0, q, h*q, h*q^2]

omit hH in
/-- Evaluation of `s₁ s₂ = m12`. -/
theorem mul12 : s1 q h * s2 q h = m12 q h := by
  ext i j; fin_cases i <;> fin_cases j <;>
    (simp [s1, s2, m12, Matrix.mul_apply, Fin.sum_univ_succ]; try ring)

omit hH in
/-- Evaluation of `m12 s₁ = m121`. -/
theorem mul121 : m12 q h * s1 q h = m121 q h := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [m12, s1, m121, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring

omit hH in
/-- Evaluation of `s₂ s₁ = m21`. -/
theorem mul21 : s2 q h * s1 q h = m21 q h := by
  ext i j; fin_cases i <;> fin_cases j <;>
    (simp [s2, s1, m21, Matrix.mul_apply, Fin.sum_univ_succ]; try ring)

omit hH in
/-- Evaluation of `m21 s₂ = m212`. -/
theorem mul212 : m21 q h * s2 q h = m212 q h := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [m21, s2, m212, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring

omit hH in
/-- Evaluation of `s₂ s₃ = m23`. -/
theorem mul23 : s2 q h * s3 q h = m23 q h := by
  ext i j; fin_cases i <;> fin_cases j <;>
    (simp [s2, s3, m23, Matrix.mul_apply, Fin.sum_univ_succ]; try ring)

omit hH in
/-- Evaluation of `m23 s₂ = m232`. -/
theorem mul232 : m23 q h * s2 q h = m232 q h := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [m23, s2, m232, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring

omit hH in
/-- Evaluation of `s₃ s₂ = m32`. -/
theorem mul32 : s3 q h * s2 q h = m32 q h := by
  ext i j; fin_cases i <;> fin_cases j <;>
    (simp [s3, s2, m32, Matrix.mul_apply, Fin.sum_univ_succ]; try ring)

omit hH in
/-- Evaluation of `m32 s₃ = m323`. -/
theorem mul323 : m32 q h * s3 q h = m323 q h := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [m32, s3, m323, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring

/-- Braid equality `m121 = m212` modulo `q² = h q + 1`. -/
theorem m121_eq_m212 : m121 q h = m212 q h := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [m121, m212] <;>
    first | ring1 | linear_combination hH | linear_combination (-1 : R) * hH | linear_combination h * hH | linear_combination (-h) * hH

/-- Braid equality `m232 = m323` modulo `q² = h q + 1`. -/
theorem m232_eq_m323 : m232 q h = m323 q h := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [m232, m323] <;>
    first | ring1 | linear_combination hH | linear_combination (-1 : R) * hH | linear_combination h * hH | linear_combination (-h) * hH

/-- Artin braid relation `s₁ s₂ s₁ = s₂ s₁ s₂`. -/
theorem braid12 : s1 q h * s2 q h * s1 q h = s2 q h * s1 q h * s2 q h := by
  rw [mul12, mul121, mul21, mul212, m121_eq_m212 q h hH]

/-- Artin braid relation `s₂ s₃ s₂ = s₃ s₂ s₃`. -/
theorem braid23 : s2 q h * s3 q h * s2 q h = s3 q h * s2 q h * s3 q h := by
  rw [mul23, mul232, mul32, mul323, m232_eq_m323 q h hH]

omit hH in
/-- Far-commutation relation `s₁ s₃ = s₃ s₁`. -/
theorem comm13 : s1 q h * s3 q h = s3 q h * s1 q h := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s1, s3, Matrix.mul_apply, Fin.sum_univ_succ]

end Generic

section RingWeights

/-! ### Ring entry point for the Young-channel weight sums

Over any commutative ring, with `D = (q² + 1)(q⁴ + 1)` inverted by `Ring.inverse`. Over a
field these are `wInit`, `wFinal` below (`wInit_eq_ring`, `wFinal_eq_ring`). -/

variable {R : Type*} [CommRing R]

/-- Ring form of `wInit`. -/
noncomputable def wInitR (q : R) : R :=
  (q ^ 12 + q ^ 10 + 2 * q ^ 8 + 5 * q ^ 4 + q ^ 2 + 2) * Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1))

/-- Ring form of `wFinal`. -/
noncomputable def wFinalR (q : R) : R :=
  2 * q ^ 2 * (q ^ 6 + 3 * q ^ 4 + 2) * Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1))

theorem init_add_finalR (q : R) (hD : IsUnit ((q ^ 2 + 1) * (q ^ 4 + 1))) :
    wInitR q + wFinalR q = q ^ 6 + 3 * q ^ 2 + 2 := by
  have e := Ring.mul_inverse_cancel _ hD
  unfold wInitR wFinalR
  linear_combination (q ^ 6 + 3 * q ^ 2 + 2) * e

/-- The weight difference factors through `(q² - 1)²`, over any commutative ring. -/
theorem init_sub_finalR (q : R) :
    wInitR q - wFinalR q =
      (q ^ 2 - 1) ^ 2 * (q ^ 8 + 3 * q ^ 6 + 5 * q ^ 4 + q ^ 2 + 2) *
        Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1)) := by
  unfold wInitR wFinalR
  ring

end RingWeights

section OrderedField

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Summed Young-channel weight of the initial set `{uddu, dudu, dduu}`. -/
def wInit (q : K) : K :=
  (q ^ 12 + q ^ 10 + 2 * q ^ 8 + 5 * q ^ 4 + q ^ 2 + 2) / ((q ^ 2 + 1) * (q ^ 4 + 1))

/-- Summed Young-channel weight of the final set `{uudd, udud, duud}`. -/
def wFinal (q : K) : K :=
  2 * q ^ 2 * (q ^ 6 + 3 * q ^ 4 + 2) / ((q ^ 2 + 1) * (q ^ 4 + 1))

/-- The two Young-channel weight sums add to `q⁶ + 3q² + 2`, the trace of
`Σ_λ q^{c(λ)} P_λ` over multiplicities `1, 3, 2`. -/
theorem wInit_eq_ring (q : K) : wInit q = wInitR q := by
  simp only [wInit, wInitR, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem wFinal_eq_ring (q : K) : wFinal q = wFinalR q := by
  simp only [wFinal, wFinalR, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem init_add_final (q : K) : wInit q + wFinal q = q ^ 6 + 3 * q ^ 2 + 2 := by
  have : (q ^ 2 + 1) * (q ^ 4 + 1) ≠ 0 := by positivity
  rw [wInit_eq_ring, wFinal_eq_ring]
  exact init_add_finalR q this.isUnit

/-- The weight difference factors through `(q² - 1)²`. -/
theorem init_sub_final (q : K) :
    wInit q - wFinal q =
      (q ^ 2 - 1) ^ 2 * (q ^ 8 + 3 * q ^ 6 + 5 * q ^ 4 + q ^ 2 + 2) /
        ((q ^ 2 + 1) * (q ^ 4 + 1)) := by
  rw [wInit_eq_ring, wFinal_eq_ring, init_sub_finalR, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- Positivity of `wFinal q` for `0 < q`. -/
theorem wFinal_pos (q : K) (hq : 0 < q) : 0 < wFinal q := by
  unfold wFinal; positivity

/-- Positivity of `wInit q` for `0 < q`. -/
theorem wInit_pos (q : K) (hq : 0 < q) : 0 < wInit q := by
  unfold wInit; positivity

/-- The ratio `wInit q / wFinal q` exceeds `1` whenever `1 < q`. -/
theorem one_lt_ratio (q : K) (hq : 1 < q) : 1 < wInit q / wFinal q := by
  have hq0 : 0 < q := by linarith
  rw [one_lt_div (wFinal_pos q hq0)]
  have hd := init_sub_final q
  have : 0 < (q ^ 2 - 1) ^ 2 * (q ^ 8 + 3 * q ^ 6 + 5 * q ^ 4 + q ^ 2 + 2) /
      ((q ^ 2 + 1) * (q ^ 4 + 1)) := by
    have : 0 < q ^ 2 - 1 := by nlinarith
    positivity
  linarith

/-- Exact rational expression for `wInit q / wFinal q - 1` when `0 < q`. -/
theorem ratio_sub_one_eq (q : K) (hq : 0 < q) :
    wInit q / wFinal q - 1 =
      (q ^ 2 - 1) ^ 2 * (q ^ 8 + 3 * q ^ 6 + 5 * q ^ 4 + q ^ 2 + 2) /
        (2 * q ^ 2 * (q ^ 6 + 3 * q ^ 4 + 2)) := by
  have hD : (q ^ 2 + 1) * (q ^ 4 + 1) ≠ 0 := by positivity
  rw [div_sub_one (wFinal_pos q hq).ne', init_sub_final]
  unfold wFinal
  rw [div_div_div_cancel_right₀ hD]

/-- Cleared algebraic cell bound on `1 < q` with `q² ≤ 2`: `wInit q / wFinal q < q²`.
(The polynomial `q⁸ - q⁶ - 3q⁴ - q² - 2` changes sign above `q² = 2`.) -/
theorem ratio_lt_sq (q : K) (hq : 1 < q) (hq2 : q ^ 2 ≤ 2) :
    wInit q / wFinal q < q ^ 2 := by
  have hq0 : 0 < q := by linarith
  have hf := wFinal_pos q hq0
  rw [div_lt_iff₀ hf]
  have hD : 0 < (q ^ 2 + 1) * (q ^ 4 + 1) := by positivity
  have key : q ^ 2 * wFinal q - wInit q =
      (q ^ 2 - 1) * (q ^ 2 + 1) * (-(q ^ 8 - q ^ 6 - 3 * q ^ 4 - q ^ 2 - 2)) /
        ((q ^ 2 + 1) * (q ^ 4 + 1)) := by
    unfold wInit wFinal
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · ring
  have hg : 0 < -(q ^ 8 - q ^ 6 - 3 * q ^ 4 - q ^ 2 - 2) := by
    have e8 : q ^ 8 = (q ^ 2) ^ 4 := by ring
    have e6 : q ^ 6 = (q ^ 2) ^ 3 := by ring
    have e4 : q ^ 4 = (q ^ 2) ^ 2 := by ring
    rw [e8, e6, e4]
    set x : K := q ^ 2
    have hx0 : 0 < x := by positivity
    have h1 : 0 ≤ (2 - x) * x ^ 3 := mul_nonneg (sub_nonneg.mpr hq2) (pow_pos hx0 3).le
    have h2 : 0 ≤ x ^ 2 * (3 - x) := mul_nonneg (sq_nonneg x) (by linarith)
    nlinarith [h1, h2]
  have : 0 < q ^ 2 * wFinal q - wInit q := by
    rw [key]
    have : 0 < q ^ 2 - 1 := by nlinarith
    positivity
  linarith

end OrderedField

end H4VertexEnergy
