import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import HeckeTemperleyLieb.MarkovParameterRecursion

/-
Copyright (c) 2026 The QOU Authors. All rights reserved.
-/

set_option autoImplicit false

/-!
# Algebraic Toroidal Harmonics & Laurent Fourier-Mode Basis for the Q_beta Ladder

Algebraic core of the toroidal Legendre ↔ Markov-`w` operator intertwining and discrete
Laurent Fourier-mode orthogonality (`qou-dk7p`). All analytic (`Real.log`, `deriv`,
`Real.sinh`, `intervalIntegral`) specializations live behind the boundary in
`QOU/Transcendental/Nuclear/ToroidalHarmonicsBasisReal.lean`.

## Main declarations

* `x_of_w`: algebraic coordinate map `x(w) = -1 + 1/(2w)` over any field `[Field K]`.
* `toroidal_ode_to_markov_w`: differential-algebra intertwining of the half-integer
  toroidal Legendre operator with the `w`-operator over any `[CommRing R]`-algebra `K` with `2`, `w` units
  (field form: any characteristic-zero field).
* `f_map_mode_projection`: vanishing of the `(m² - 1/4)` centrifugal numerator at the
  principal half-integer mode `m = 1/2`.
* `laurentConstantTerm`, `laurent_fourier_orthogonality`: exact constant-term orthogonality
  `CT(T_j · T_{-k}) = δ_{j,k}` of the Laurent Fourier modes `T_k ∈ R[T, T⁻¹]` over any `[CommRing R]`.
-/

namespace QOU.QBeta

open Derivation LaurentPolynomial

/-- Algebraic coordinate change `x(w) = -1 + 1/(2w)` over any field. -/
def x_of_w {K : Type*} [Field K] (w : K) : K :=
  -1 + 1 / (2 * w)

/-- Differential-algebra intertwining of the half-integer toroidal Legendre operator
with the `w`-operator under `x = 2⁻¹ w⁻¹ - 1` (`Ring.inverse`), over any commutative base ring `R`
and commutative `R`-algebra `K` with a derivation `D : Derivation R K K`, provided `2` and `w` are
units of `K`. The field statement `toroidal_ode_to_markov_w` is its corollary. -/
theorem toroidal_ode_to_markov_wR
    {R K : Type*} [CommRing R] [CommRing K] [Algebra R K]
    (D : Derivation R K K)
    (n : K)
    (w : K)
    (_hw : D w = 1)
    (h2 : IsUnit (2 : K)) (hw : IsUnit w)
    (f : K) :
    let x := (1 * Ring.inverse 2 : K) * Ring.inverse w - 1
    let D_x_f := -2 * w ^ 2 * D f
    let D_x2_f := 4 * w ^ 4 * D (D f) + 8 * w ^ 3 * D f
    4 * ((1 - x ^ 2) * D_x2_f - 2 * x * D_x_f + (n ^ 2 - 1 * Ring.inverse 4 : K) * f) =
      (16 * w ^ 3 - 4 * w ^ 2) * D (D f) + 16 * w ^ 2 * D f + (4 * n ^ 2 - 1 : K) * f := by
  intros x D_x_f D_x2_f
  dsimp [x, D_x_f, D_x2_f]
  have h4 : IsUnit (4 : K) := by
    have h := h2.mul h2
    norm_num at h
    exact h
  have e2 := Ring.mul_inverse_cancel _ h2
  have e4 := Ring.mul_inverse_cancel _ h4
  have ew := Ring.mul_inverse_cancel _ hw
  linear_combination (4*w^2*Ring.inverse w^2*Ring.inverse (2 : K)^2*(16*w^4*(D (D f))*Ring.inverse w^2*Ring.inverse (2 : K)^2
      - 32*w^4*(D (D f))*Ring.inverse w*Ring.inverse (2 : K) + 16*w^3*(D (D f))
      + 32*w^3*(D f)*Ring.inverse w^2*Ring.inverse (2 : K)^2 - 64*w^3*(D f)*Ring.inverse w*Ring.inverse (2 : K) - 4*w^2*(D (D f)) - 16*w^2*(D f)*Ring.inverse w*Ring.inverse (2 : K)
      + 32*w^2*(D f) - f)) * e4
      + (-w^2*Ring.inverse w^2*(128*w^4*(D (D f))*Ring.inverse w^2*Ring.inverse (2 : K)^3*Ring.inverse (4 : K) - 32*w^4*(D (D f))*Ring.inverse w^2*Ring.inverse (2 : K)^3
      + 64*w^4*(D (D f))*Ring.inverse w^2*Ring.inverse (2 : K)^2*Ring.inverse (4 : K) - 16*w^4*(D (D f))*Ring.inverse w^2*Ring.inverse (2 : K)^2
      - 256*w^4*(D (D f))*Ring.inverse w*Ring.inverse (2 : K)^2*Ring.inverse (4 : K) + 64*w^4*(D (D f))*Ring.inverse w*Ring.inverse (2 : K)^2
      + 32*w^4*(D (D f))*Ring.inverse w*Ring.inverse (2 : K) - 32*w^3*(D (D f))*Ring.inverse (2 : K) - 16*w^3*(D (D f))
      + 256*w^3*(D f)*Ring.inverse w^2*Ring.inverse (2 : K)^3*Ring.inverse (4 : K) - 64*w^3*(D f)*Ring.inverse w^2*Ring.inverse (2 : K)^3
      + 128*w^3*(D f)*Ring.inverse w^2*Ring.inverse (2 : K)^2*Ring.inverse (4 : K) - 32*w^3*(D f)*Ring.inverse w^2*Ring.inverse (2 : K)^2 - 512*w^3*(D f)*Ring.inverse w*Ring.inverse (2 : K)^2*Ring.inverse (4 : K)
      + 128*w^3*(D f)*Ring.inverse w*Ring.inverse (2 : K)^2 + 64*w^3*(D f)*Ring.inverse w*Ring.inverse (2 : K) + 8*w^2*(D (D f))*Ring.inverse (2 : K)
      + 4*w^2*(D (D f)) - 128*w^2*(D f)*Ring.inverse w*Ring.inverse (2 : K)^2*Ring.inverse (4 : K) + 32*w^2*(D f)*Ring.inverse w*Ring.inverse (2 : K)^2
      + 16*w^2*(D f)*Ring.inverse w*Ring.inverse (2 : K) - 64*w^2*(D f)*Ring.inverse (2 : K) - 32*w^2*(D f) - 8*f*Ring.inverse (2 : K)*Ring.inverse (4 : K) + 2*f*Ring.inverse (2 : K) - 4*f*Ring.inverse (4 : K)
      + f)) * e2
      + (-64*w^5*(D (D f))*Ring.inverse w^3*Ring.inverse (2 : K)^2*Ring.inverse (4 : K) + 16*w^5*(D (D f))*Ring.inverse w^3*Ring.inverse (2 : K)^2
      + 256*w^5*(D (D f))*Ring.inverse w^2*Ring.inverse (2 : K)^2*Ring.inverse (4 : K) - 32*w^5*(D (D f))*Ring.inverse w^2*Ring.inverse (2 : K)
      - 64*w^4*(D (D f))*Ring.inverse w^2*Ring.inverse (2 : K)^2*Ring.inverse (4 : K)
      + 16*w^4*(D (D f))*Ring.inverse w^2*Ring.inverse (2 : K)^2 - 32*w^4*(D (D f))*Ring.inverse w*Ring.inverse (2 : K)
      + 16*w^4*(D (D f))*Ring.inverse w - 128*w^4*(D f)*Ring.inverse w^3*Ring.inverse (2 : K)^2*Ring.inverse (4 : K) + 32*w^4*(D f)*Ring.inverse w^3*Ring.inverse (2 : K)^2
      + 512*w^4*(D f)*Ring.inverse w^2*Ring.inverse (2 : K)^2*Ring.inverse (4 : K) - 64*w^4*(D f)*Ring.inverse w^2*Ring.inverse (2 : K) - 4*w^3*(D (D f))*Ring.inverse w
      + 16*w^3*(D (D f))
      + 32*w^3*(D f)*Ring.inverse w^2*Ring.inverse (2 : K)^2 - 16*w^3*(D f)*Ring.inverse w^2*Ring.inverse (2 : K) - 64*w^3*(D f)*Ring.inverse w*Ring.inverse (2 : K)
      + 32*w^3*(D f)*Ring.inverse w - 4*w^2*(D (D f)) - 16*w^2*(D f)*Ring.inverse w*Ring.inverse (2 : K) + 32*w^2*(D f)
      + 4*w*f*Ring.inverse w*Ring.inverse (4 : K) - w*f*Ring.inverse w + 4*f*Ring.inverse (4 : K) - f) * ew


/-- The `f`-map order-gap, ring form: if `2` is a unit and `m = 2⁻¹` (`Ring.inverse`), then
`(m² - 4⁻¹) · (s²)⁻¹ = 0`. The field statement `f_map_mode_projection` is its corollary. -/
theorem f_map_mode_projectionR {K : Type*} [CommRing K] (h2 : IsUnit (2 : K))
    (_n m s : K) (h_gap : m = 1 * Ring.inverse 2) :
    (m ^ 2 - (1 * Ring.inverse 4 : K)) * Ring.inverse (s ^ 2) = 0 := by
  have h4 : IsUnit (4 : K) := by
    have h := h2.mul h2
    norm_num at h
    exact h
  have e2 := Ring.mul_inverse_cancel _ h2
  have e4 := Ring.mul_inverse_cancel _ h4
  rw [h_gap]
  linear_combination Ring.inverse (s ^ 2) * (-(Ring.inverse (2 : K)) ^ 2 * e4
    + Ring.inverse (4 : K) * (2 * Ring.inverse (2 : K) + 1) * e2)

/-! ### Field forms

The field statements, each the corollary of the ring statement with suffix `R`: at a field
`Ring.inverse x = x⁻¹`. -/

section FieldForms

variable {K : Type*} [Field K] [CharZero K]

/-- Differential-algebra intertwining of the half-integer toroidal Legendre operator
with the `w`-operator under `x = 1/(2w) - 1`, over any commutative base ring `R` and
characteristic-zero `R`-field `K` equipped with a derivation `D : Derivation R K K`. -/
theorem toroidal_ode_to_markov_w
    {R : Type*} [CommRing R] [Algebra R K]
    (D : Derivation R K K)
    (n : K)
    (w : K)
    (_hw : D w = 1)
    (hw_ne : w ≠ 0)
    (f : K) :
    let x := (1 / 2 : K) / w - 1
    let D_x_f := -2 * w ^ 2 * D f
    let D_x2_f := 4 * w ^ 4 * D (D f) + 8 * w ^ 3 * D f
    4 * ((1 - x ^ 2) * D_x2_f - 2 * x * D_x_f + (n ^ 2 - 1 / 4 : K) * f) =
      (16 * w ^ 3 - 4 * w ^ 2) * D (D f) + 16 * w ^ 2 * D f + (4 * n ^ 2 - 1 : K) * f := by
  simpa only [div_eq_mul_inv, Ring.inverse_eq_inv] using
    toroidal_ode_to_markov_wR D n w _hw (show (2 : K) ≠ 0 by norm_num).isUnit hw_ne.isUnit f

/-- The `f`-map order-gap (`c_1 = 0`) corresponds to the mode-selective projection isolating
the principal half-integer toroidal harmonic mode (`m = 1/2`), where `m² - 1/4 = 0`. -/
theorem f_map_mode_projection
    (_n m s : K) (h_gap : m = 1 / 2) :
    (m ^ 2 - (1 / 4 : K)) / s ^ 2 = 0 := by
  simpa only [div_eq_mul_inv, Ring.inverse_eq_inv] using
    f_map_mode_projectionR (show (2 : K) ≠ 0 by norm_num).isUnit _n m s
      (by simpa only [div_eq_mul_inv, Ring.inverse_eq_inv] using h_gap)

end FieldForms

/-- Constant-term linear functional `CT_T(p) = p 0` on `R[T, T⁻¹]`. -/
def laurentConstantTerm {R : Type*} [Semiring R] (p : R[T;T⁻¹]) : R :=
  p.coeff 0

/-- **Algebraic Laurent Fourier-mode orthogonality:** in `R[T, T⁻¹]`, the constant term of
`T j * T (-k)` equals `1` if `j = k` and `0` otherwise, replacing analytic angle integration
with exact Laurent coefficient extraction over any `[CommRing R]`. -/
theorem laurent_fourier_orthogonality {R : Type*} [CommRing R] [DecidableEq ℤ] (j k : ℤ) :
    laurentConstantTerm ((LaurentPolynomial.T j : R[T;T⁻¹]) * LaurentPolynomial.T (-k)) =
      if j = k then 1 else 0 := by
  rw [← LaurentPolynomial.T_add]
  change (AddMonoidAlgebra.single (j + -k) (1 : R)).coeff 0 = if j = k then 1 else 0
  rw [AddMonoidAlgebra.coeff_single, Finsupp.single_apply]
  by_cases hjk : j = k
  · subst hjk
    simp
  · have hne : j + -k ≠ 0 := by omega
    simp [hjk, hne]

end QOU.QBeta
