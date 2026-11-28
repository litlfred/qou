/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Figure-Eight (`4₁`) Habiro Recurrence, Order-2 `q`-Zeilberger Operator, & `A`-Polynomial Symbol (`aciw`)

Formalizes over generic commutative rings (`[CommRing R]`, **zero `sorry`**, **zero custom
axioms**, **zero `[Field]` / `field_simp`**, **zero transcendental tokens**) both the Habiro
summand recurrence and the P-C15 / WKB structural gates of the figure-eight (`4₁`) colored-Jones
`q`-Zeilberger operator (`a₂ J_{N+2} + a₁ J_{N+1} + a₀ J_N = b`, `x = q^N`):

1. **Section 1 — Uniform Projective Bar-Covariance & Exact Self-Reciprocal Casoratian (`[CommRing R]`):**
   - Defines `feA0`, `feA1`, `feA2`, and `feB` for units `q, x : Rˣ` over `[CommRing R]`.
   - Proves (`feOperator_uniform_bar_covariance`) that under `(q, x) ↦ (q⁻¹, x⁻¹)`, **all four**
     operator coefficients `(feA0, feA1, feA2, feB)` transform with the **identical** monomial
     multiplier `x⁹ · q⁻³`:
     `q³ · feA_i(q⁻¹, x⁻¹) = x⁹ · feA_i(q, x)` (`i ∈ {0, 1, 2}`) and
     `q³ · feB(q⁻¹, x⁻¹) = x⁹ · feB(q, x)`.
   - Proves (`feOperator_ratios_bar_invariant`) the cleared twist-`1` bar-self-reciprocity of
     `a₀ / a₂`, `a₁ / a₂`, and `b / a₂`.

2. **Section 2 — Discrete Abel–Heine Casoratian Recurrence over `[CommRing R]`:**
   - Proves (`casoratian_abel_heine_cleared`) that for any two homogeneous solutions `f, g : ℕ → R`
     of `a₂(N) u_{N+2} + a₁(N) u_{N+1} + a₀(N) u_N = 0` over `[CommRing R]`, the discrete
     Casoratian `W_N = f_N g_{N+1} - f_{N+1} g_N` satisfies `a₂(N) * W_{N+1} = a₀(N) * W_N`.

3. **Section 3 — Classical `q = 1` Shadow Equality & Substrate Positivity (`1 < q`, `1 < x`):**
   - Proves (`feA0_eq_feA2_at_q_one`) that `feA0 1 x = feA2 1 x = (x⁻¹)⁶ (x - 1)² (x + 1)`.
   - Proves (`feA0_feA2_pos_and_casoratian_sign`) over any strict ordered commutative ring with
     `1 < q` and `1 < x` that `0 < feA0 q x`, `0 < feA2 q x`, and `0 < W_N → 0 < W_{N+1}`.

4. **Section 4 — Habiro Summand Recurrence, Cyclotomic Kashaev Truncation, & `A₄₁`-Polynomial WKB Symbol:**
   - Defines `habiroFourOneTerm q m = ∏_{k=1}^m (1 - q^k)(1 - q^{-k})` and `kashaevFourOneSum q M`.
   - Proves (`habiroFourOneTerm_succ_laurent`, `habiroFourOneTerm_bar_symm`,
     `habiroFourOneTerm_eq_zero_of_pow_eq_one`, `kashaevFourOneSum_truncates_at_root`) the exact
     `q`-holonomic step `T_{m+1}(q) = (2 - q^{m+1} - q^{-(m+1)}) T_m(q)`, amphicheiral bar-symmetry
     `T_m(q⁻¹) = T_m(q)`, and finite cyclotomic stabilization `q^N = 1 → ∑_{m < M} T_m(q) = ∑_{m < N} T_m(q)`.
   - Proves (`feOperator_q_one_principal_symbol`, `feAPolyTrace_discriminant_factorization`) that at
     `q = 1`, `feA2 1 x · M² + feA1 1 x · M + feA0 1 x = feA2 1 x · (M² - τ(x) M + 1)` with
     `τ(x) = x² - x - 2 - x⁻¹ + x⁻²`, recovering the classical figure-eight `A`-polynomial and its
     four-factor discriminant `τ(x)² - 4 = (s - 2)(s + 1)(s - 3)(s + 2)` (`s = x + x⁻¹`).

-- Ref: [garoufalidis2004] Garoufalidis, On the characteristic and deformation varieties of a knot, Geom. Topol. Monogr. 7 (2004) 291-309
-- Ref: [habiro2008] Habiro, A unified Witten-Reshetikhin-Turaev invariant for integral homology spheres, Invent. Math. 171 (2008) 1-81
-- Ref: [gasper-rahman-2004] Gasper & Rahman, Basic Hypergeometric Series, 2nd ed., CUP 2004
-/

set_option autoImplicit false

namespace QOU.BraidKnot.FourOneQZeilbergerBarParity

open Finset

/-! ## Section 1: Laurent Operator Coefficients & Uniform `x⁹ / q³` Bar-Covariance -/

section BarCovariance

variable {R : Type*} [CommRing R]

/-- Zeroth-order coefficient `a₀(q, x) = x⁻⁶ (x - 1)(x² q³ - 1)` of the `4₁` `q`-Zeilberger operator. -/
def feA0 (q x : Rˣ) : R :=
  (((x⁻¹ : Rˣ) : R) ^ 6) * (((x : R) - 1) * ((x : R) ^ 2 * (q : R) ^ 3 - 1))

/-- First-order coefficient
`a₁(q, x) = -(x⁻⁸ q⁻²) (x q - 1)² (x q + 1)(x⁴ q⁴ - x³ q³ - x² q³ - x² q - x q + 1)`. -/
def feA1 (q x : Rˣ) : R :=
  -((((x⁻¹ : Rˣ) : R) ^ 8 * ((q⁻¹ : Rˣ) : R) ^ 2) *
    (((x : R) * (q : R) - 1) ^ 2 * ((x : R) * (q : R) + 1) *
      ((x : R) ^ 4 * (q : R) ^ 4 - (x : R) ^ 3 * (q : R) ^ 3 -
        (x : R) ^ 2 * (q : R) ^ 3 - (x : R) ^ 2 * (q : R) - (x : R) * (q : R) + 1)))

/-- Leading second-order coefficient `a₂(q, x) = x⁻⁶ (x q² - 1)(x² q - 1)`. -/
def feA2 (q x : Rˣ) : R :=
  (((x⁻¹ : Rˣ) : R) ^ 6) * (((x : R) * (q : R) ^ 2 - 1) * ((x : R) ^ 2 * (q : R) - 1))

/-- Inhomogeneous RHS `b(q, x) = (x⁻⁷ q⁻¹)(x q + 1)(x² q - 1)(x² q³ - 1)`. -/
def feB (q x : Rˣ) : R :=
  (((x⁻¹ : Rˣ) : R) ^ 7 * ((q⁻¹ : Rˣ) : R)) *
    (((x : R) * (q : R) + 1) * ((x : R) ^ 2 * (q : R) - 1) * ((x : R) ^ 2 * (q : R) ^ 3 - 1))

private lemma unit_mul_left_cancel (u : Rˣ) {a b : R} (h : (u : R) * a = (u : R) * b) :
    a = b := by
  calc
    a = ((u⁻¹ : Rˣ) : R) * ((u : R) * a) := by rw [← mul_assoc, Units.inv_mul, one_mul]
    _ = ((u⁻¹ : Rˣ) : R) * ((u : R) * b) := by rw [h]
    _ = b := by rw [← mul_assoc, Units.inv_mul, one_mul]

/-- **Uniform `x⁹ · q⁻³` Projective Bar-Covariance of `(feA0, feA1, feA2, feB)` (`[CommRing R]`):**
Under `(q, x) ↦ (q⁻¹, x⁻¹)`, all four `4₁` `q`-Zeilberger coefficients transform by the exact same
monomial `x⁹ / q³` (resolving the `a₁` bar-ratio discrepancy recorded in `aciw`). -/
theorem feOperator_uniform_bar_covariance (q x : Rˣ) :
    (q : R) ^ 3 * feA0 q⁻¹ x⁻¹ = (x : R) ^ 9 * feA0 q x ∧
    (q : R) ^ 3 * feA1 q⁻¹ x⁻¹ = (x : R) ^ 9 * feA1 q x ∧
    (q : R) ^ 3 * feA2 q⁻¹ x⁻¹ = (x : R) ^ 9 * feA2 q x ∧
    (q : R) ^ 3 * feB q⁻¹ x⁻¹ = (x : R) ^ 9 * feB q x := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have hxi : (x : R) * ((x⁻¹ : Rˣ) : R) = 1 := Units.mul_inv x
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold feA0
    simp only [inv_inv]
    apply unit_mul_left_cancel (x ^ 6)
    simp only [Units.val_pow_eq_pow_val]
    have hx6 : (x : R) ^ 6 * (((x⁻¹ : Rˣ) : R) ^ 6) = 1 := by rw [← mul_pow, hxi, one_pow]
    have hx2 : (x : R) ^ 2 * (((x⁻¹ : Rˣ) : R) ^ 2) = 1 := by rw [← mul_pow, hxi, one_pow]
    have hq3 : (q : R) ^ 3 * (((q⁻¹ : Rˣ) : R) ^ 3) = 1 := by rw [← mul_pow, hqi, one_pow]
    calc
      (x : R) ^ 6 * ((q : R) ^ 3 * ((x : R) ^ 6 * ((((x⁻¹ : Rˣ) : R) - 1) *
          ((((x⁻¹ : Rˣ) : R) ^ 2 * ((q⁻¹ : Rˣ) : R) ^ 3 - 1)))))
        = (x : R) ^ 9 * ((x : R) * ((x⁻¹ : Rˣ) : R) - (x : R)) *
            (((x : R) ^ 2 * ((x⁻¹ : Rˣ) : R) ^ 2) * ((q : R) ^ 3 * ((q⁻¹ : Rˣ) : R) ^ 3) -
              (x : R) ^ 2 * (q : R) ^ 3) := by ring
      _ = (x : R) ^ 9 * (1 - (x : R)) * (1 - (x : R) ^ 2 * (q : R) ^ 3) := by
            rw [hxi, hx2, hq3]; ring
      _ = (x : R) ^ 9 * ((x : R) ^ 6 * ((x⁻¹ : Rˣ) : R) ^ 6) *
            (((x : R) - 1) * ((x : R) ^ 2 * (q : R) ^ 3 - 1)) := by rw [hx6]; ring
      _ = (x : R) ^ 6 * ((x : R) ^ 9 * (((x⁻¹ : Rˣ) : R) ^ 6 *
            (((x : R) - 1) * ((x : R) ^ 2 * (q : R) ^ 3 - 1)))) := by ring
  · unfold feA1
    simp only [inv_inv]
    apply unit_mul_left_cancel (q ^ 2 * x ^ 8)
    simp only [Units.val_mul, Units.val_pow_eq_pow_val]
    have hq2 : (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) ^ 2) = 1 := by rw [← mul_pow, hqi, one_pow]
    have hx8 : (x : R) ^ 8 * (((x⁻¹ : Rˣ) : R) ^ 8) = 1 := by rw [← mul_pow, hxi, one_pow]
    have hf1 : ((x : R) * (q : R)) * (((x⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) - 1) =
        1 - (x : R) * (q : R) := by
      calc
        ((x : R) * (q : R)) * (((x⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) - 1)
          = ((x : R) * ((x⁻¹ : Rˣ) : R)) * ((q : R) * ((q⁻¹ : Rˣ) : R)) - (x : R) * (q : R) := by ring
        _ = 1 - (x : R) * (q : R) := by rw [hxi, hqi]; ring
    have hf2 : ((x : R) * (q : R)) * (((x⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) + 1) =
        1 + (x : R) * (q : R) := by
      calc
        ((x : R) * (q : R)) * (((x⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) + 1)
          = ((x : R) * ((x⁻¹ : Rˣ) : R)) * ((q : R) * ((q⁻¹ : Rˣ) : R)) + (x : R) * (q : R) := by ring
        _ = 1 + (x : R) * (q : R) := by rw [hxi, hqi]; ring
    have hf3 : ((x : R) * (q : R)) ^ 4 *
        (((x⁻¹ : Rˣ) : R) ^ 4 * ((q⁻¹ : Rˣ) : R) ^ 4 -
          ((x⁻¹ : Rˣ) : R) ^ 3 * ((q⁻¹ : Rˣ) : R) ^ 3 -
          ((x⁻¹ : Rˣ) : R) ^ 2 * ((q⁻¹ : Rˣ) : R) ^ 3 -
          ((x⁻¹ : Rˣ) : R) ^ 2 * ((q⁻¹ : Rˣ) : R) -
          ((x⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) + 1) =
        (x : R) ^ 4 * (q : R) ^ 4 - (x : R) ^ 3 * (q : R) ^ 3 -
          (x : R) ^ 2 * (q : R) ^ 3 - (x : R) ^ 2 * (q : R) - (x : R) * (q : R) + 1 := by
      calc
        ((x : R) * (q : R)) ^ 4 *
            (((x⁻¹ : Rˣ) : R) ^ 4 * ((q⁻¹ : Rˣ) : R) ^ 4 -
              ((x⁻¹ : Rˣ) : R) ^ 3 * ((q⁻¹ : Rˣ) : R) ^ 3 -
              ((x⁻¹ : Rˣ) : R) ^ 2 * ((q⁻¹ : Rˣ) : R) ^ 3 -
              ((x⁻¹ : Rˣ) : R) ^ 2 * ((q⁻¹ : Rˣ) : R) -
              ((x⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) + 1)
          = ((x : R) * ((x⁻¹ : Rˣ) : R)) ^ 4 * ((q : R) * ((q⁻¹ : Rˣ) : R)) ^ 4 -
              (x : R) * (q : R) * ((x : R) * ((x⁻¹ : Rˣ) : R)) ^ 3 * ((q : R) * ((q⁻¹ : Rˣ) : R)) ^ 3 -
              (x : R) ^ 2 * (q : R) * ((x : R) * ((x⁻¹ : Rˣ) : R)) ^ 2 * ((q : R) * ((q⁻¹ : Rˣ) : R)) ^ 3 -
              (x : R) ^ 2 * (q : R) ^ 3 * ((x : R) * ((x⁻¹ : Rˣ) : R)) ^ 2 * ((q : R) * ((q⁻¹ : Rˣ) : R)) -
              (x : R) ^ 3 * (q : R) ^ 3 * ((x : R) * ((x⁻¹ : Rˣ) : R)) * ((q : R) * ((q⁻¹ : Rˣ) : R)) +
              (x : R) ^ 4 * (q : R) ^ 4 := by ring
        _ = (x : R) ^ 4 * (q : R) ^ 4 - (x : R) ^ 3 * (q : R) ^ 3 -
              (x : R) ^ 2 * (q : R) ^ 3 - (x : R) ^ 2 * (q : R) - (x : R) * (q : R) + 1 := by
              rw [hxi, hqi]; ring
    calc
      ((q : R) ^ 2 * (x : R) ^ 8) *
          ((q : R) ^ 3 * -(((x : R) ^ 8 * (q : R) ^ 2) *
            ((((x⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) - 1) ^ 2 *
              (((x⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) + 1) *
              (((x⁻¹ : Rˣ) : R) ^ 4 * ((q⁻¹ : Rˣ) : R) ^ 4 -
                ((x⁻¹ : Rˣ) : R) ^ 3 * ((q⁻¹ : Rˣ) : R) ^ 3 -
                ((x⁻¹ : Rˣ) : R) ^ 2 * ((q⁻¹ : Rˣ) : R) ^ 3 -
                ((x⁻¹ : Rˣ) : R) ^ 2 * ((q⁻¹ : Rˣ) : R) -
                ((x⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) + 1))))
        = -((x : R) ^ 9 *
            (((x : R) * (q : R)) * (((x⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) - 1)) ^ 2 *
            (((x : R) * (q : R)) * (((x⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) + 1)) *
            (((x : R) * (q : R)) ^ 4 *
              (((x⁻¹ : Rˣ) : R) ^ 4 * ((q⁻¹ : Rˣ) : R) ^ 4 -
                ((x⁻¹ : Rˣ) : R) ^ 3 * ((q⁻¹ : Rˣ) : R) ^ 3 -
                ((x⁻¹ : Rˣ) : R) ^ 2 * ((q⁻¹ : Rˣ) : R) ^ 3 -
                ((x⁻¹ : Rˣ) : R) ^ 2 * ((q⁻¹ : Rˣ) : R) -
                ((x⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) + 1))) := by ring
      _ = -((x : R) ^ 9 * (1 - (x : R) * (q : R)) ^ 2 * (1 + (x : R) * (q : R)) *
            ((x : R) ^ 4 * (q : R) ^ 4 - (x : R) ^ 3 * (q : R) ^ 3 -
              (x : R) ^ 2 * (q : R) ^ 3 - (x : R) ^ 2 * (q : R) - (x : R) * (q : R) + 1)) := by
            rw [hf1, hf2, hf3]
      _ = -((x : R) ^ 9 * ((q : R) ^ 2 * ((q⁻¹ : Rˣ) : R) ^ 2) *
            ((x : R) ^ 8 * ((x⁻¹ : Rˣ) : R) ^ 8) *
            (((x : R) * (q : R) - 1) ^ 2 * ((x : R) * (q : R) + 1) *
              ((x : R) ^ 4 * (q : R) ^ 4 - (x : R) ^ 3 * (q : R) ^ 3 -
                (x : R) ^ 2 * (q : R) ^ 3 - (x : R) ^ 2 * (q : R) - (x : R) * (q : R) + 1))) := by
            rw [hq2, hx8]; ring
      _ = ((q : R) ^ 2 * (x : R) ^ 8) *
            ((x : R) ^ 9 * -((((x⁻¹ : Rˣ) : R) ^ 8 * ((q⁻¹ : Rˣ) : R) ^ 2) *
              (((x : R) * (q : R) - 1) ^ 2 * ((x : R) * (q : R) + 1) *
                ((x : R) ^ 4 * (q : R) ^ 4 - (x : R) ^ 3 * (q : R) ^ 3 -
                  (x : R) ^ 2 * (q : R) ^ 3 - (x : R) ^ 2 * (q : R) -
                  (x : R) * (q : R) + 1)))) := by ring
  · unfold feA2
    simp only [inv_inv]
    apply unit_mul_left_cancel (x ^ 6)
    simp only [Units.val_pow_eq_pow_val]
    have hx6 : (x : R) ^ 6 * (((x⁻¹ : Rˣ) : R) ^ 6) = 1 := by rw [← mul_pow, hxi, one_pow]
    have hx2 : (x : R) ^ 2 * (((x⁻¹ : Rˣ) : R) ^ 2) = 1 := by rw [← mul_pow, hxi, one_pow]
    have hq2 : (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) ^ 2) = 1 := by rw [← mul_pow, hqi, one_pow]
    calc
      (x : R) ^ 6 * ((q : R) ^ 3 * ((x : R) ^ 6 *
          ((((x⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) ^ 2 - 1) *
            (((x⁻¹ : Rˣ) : R) ^ 2 * ((q⁻¹ : Rˣ) : R) - 1))))
        = (x : R) ^ 9 * (((x : R) * ((x⁻¹ : Rˣ) : R)) * ((q : R) ^ 2 * ((q⁻¹ : Rˣ) : R) ^ 2) -
            (x : R) * (q : R) ^ 2) *
            (((x : R) ^ 2 * ((x⁻¹ : Rˣ) : R) ^ 2) * ((q : R) * ((q⁻¹ : Rˣ) : R)) -
              (x : R) ^ 2 * (q : R)) := by ring
      _ = (x : R) ^ 9 * (1 - (x : R) * (q : R) ^ 2) * (1 - (x : R) ^ 2 * (q : R)) := by
            rw [hxi, hq2, hx2, hqi]; ring
      _ = (x : R) ^ 9 * ((x : R) ^ 6 * ((x⁻¹ : Rˣ) : R) ^ 6) *
            (((x : R) * (q : R) ^ 2 - 1) * ((x : R) ^ 2 * (q : R) - 1)) := by rw [hx6]; ring
      _ = (x : R) ^ 6 * ((x : R) ^ 9 * (((x⁻¹ : Rˣ) : R) ^ 6 *
            (((x : R) * (q : R) ^ 2 - 1) * ((x : R) ^ 2 * (q : R) - 1)))) := by ring
  · unfold feB
    simp only [inv_inv]
    apply unit_mul_left_cancel (q * x ^ 7)
    simp only [Units.val_mul, Units.val_pow_eq_pow_val]
    have hx7 : (x : R) ^ 7 * (((x⁻¹ : Rˣ) : R) ^ 7) = 1 := by rw [← mul_pow, hxi, one_pow]
    have hx2 : (x : R) ^ 2 * (((x⁻¹ : Rˣ) : R) ^ 2) = 1 := by rw [← mul_pow, hxi, one_pow]
    have hq3 : (q : R) ^ 3 * (((q⁻¹ : Rˣ) : R) ^ 3) = 1 := by rw [← mul_pow, hqi, one_pow]
    calc
      ((q : R) * (x : R) ^ 7) * ((q : R) ^ 3 * (((x : R) ^ 7 * (q : R)) *
          ((((x⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) + 1) *
            (((x⁻¹ : Rˣ) : R) ^ 2 * ((q⁻¹ : Rˣ) : R) - 1) *
            (((x⁻¹ : Rˣ) : R) ^ 2 * ((q⁻¹ : Rˣ) : R) ^ 3 - 1))))
        = (x : R) ^ 9 * (((x : R) * ((x⁻¹ : Rˣ) : R)) * ((q : R) * ((q⁻¹ : Rˣ) : R)) +
            (x : R) * (q : R)) *
            (((x : R) ^ 2 * ((x⁻¹ : Rˣ) : R) ^ 2) * ((q : R) * ((q⁻¹ : Rˣ) : R)) -
              (x : R) ^ 2 * (q : R)) *
            (((x : R) ^ 2 * ((x⁻¹ : Rˣ) : R) ^ 2) * ((q : R) ^ 3 * ((q⁻¹ : Rˣ) : R) ^ 3) -
              (x : R) ^ 2 * (q : R) ^ 3) := by ring
      _ = (x : R) ^ 9 * (1 + (x : R) * (q : R)) * (1 - (x : R) ^ 2 * (q : R)) *
            (1 - (x : R) ^ 2 * (q : R) ^ 3) := by rw [hxi, hqi, hx2, hq3]; ring
      _ = (x : R) ^ 9 * ((q : R) * ((q⁻¹ : Rˣ) : R)) * ((x : R) ^ 7 * ((x⁻¹ : Rˣ) : R) ^ 7) *
            (((x : R) * (q : R) + 1) * ((x : R) ^ 2 * (q : R) - 1) *
              ((x : R) ^ 2 * (q : R) ^ 3 - 1)) := by rw [hqi, hx7]; ring
      _ = ((q : R) * (x : R) ^ 7) * ((x : R) ^ 9 * ((((x⁻¹ : Rˣ) : R) ^ 7 * ((q⁻¹ : Rˣ) : R)) *
            (((x : R) * (q : R) + 1) * ((x : R) ^ 2 * (q : R) - 1) *
              ((x : R) ^ 2 * (q : R) ^ 3 - 1)))) := by ring

/-- **Exact Twist-`1` Bar-Self-Reciprocity of `a₀ / a₂`, `a₁ / a₂`, & `b / a₂` (`[CommRing R]`):**
Cleared cross-product identities proving `R(q⁻¹, x⁻¹) = R(q, x)` (`twist = 1`) for the Casoratian
ratio `a₀ / a₂` as well as `a₁ / a₂` and `b / a₂`. -/
theorem feOperator_ratios_bar_invariant (q x : Rˣ) :
    feA0 q⁻¹ x⁻¹ * feA2 q x = feA0 q x * feA2 q⁻¹ x⁻¹ ∧
    feA1 q⁻¹ x⁻¹ * feA2 q x = feA1 q x * feA2 q⁻¹ x⁻¹ ∧
    feB q⁻¹ x⁻¹ * feA2 q x = feB q x * feA2 q⁻¹ x⁻¹ := by
  obtain ⟨h0, h1, h2, hb⟩ := feOperator_uniform_bar_covariance (R := R) q x
  refine ⟨?_, ?_, ?_⟩ <;> apply unit_mul_left_cancel (q ^ 3) <;>
    simp only [Units.val_pow_eq_pow_val]
  · linear_combination feA2 q x * h0 - feA0 q x * h2
  · linear_combination feA2 q x * h1 - feA1 q x * h2
  · linear_combination feA2 q x * hb - feB q x * h2

end BarCovariance

/-! ## Section 2: Discrete Abel–Heine Casoratian Step over `[CommRing R]` -/

section AbelHeine

/-- Discrete Casoratian `W_N = f_N g_{N+1} - f_{N+1} g_N` of two sequences `f, g : ℕ → R`. -/
def seqCasoratian {R : Type*} [CommRing R] (f g : ℕ → R) (N : ℕ) : R :=
  f N * g (N + 1) - f (N + 1) * g N

/-- **Cleared Abel–Heine Casoratian Identity (`a₂ W_{N+1} = a₀ W_N` over `[CommRing R]`):**
Whenever `f` and `g` satisfy the homogeneous order-2 recurrence `a₂ f_{N+2} + a₁ f_{N+1} + a₀ f_N = 0`,
their Casoratian satisfies `a₂ * seqCasoratian f g (N + 1) = a₀ * seqCasoratian f g N` (with **no**
minus sign for order 2). -/
theorem casoratian_abel_heine_cleared {R : Type*} [CommRing R]
    (a0 a1 a2 : R) (f g : ℕ → R) (N : ℕ)
    (hf : a2 * f (N + 2) + a1 * f (N + 1) + a0 * f N = 0)
    (hg : a2 * g (N + 2) + a1 * g (N + 1) + a0 * g N = 0) :
    a2 * seqCasoratian f g (N + 1) = a0 * seqCasoratian f g N := by
  unfold seqCasoratian
  linear_combination f (N + 1) * hg - g (N + 1) * hf

end AbelHeine

/-! ## Section 3: Classical `q = 1` Shadow Equality & Substrate Positivity (`1 < q`, `1 < x`) -/

section ClassicalShadowAndPositivity

/-- **Classical `q = 1` Shadow Equality (`feA0 1 x = feA2 1 x`, Shadow Ratio `= 1`):** -/
theorem feA0_eq_feA2_at_q_one {R : Type*} [CommRing R] (x : Rˣ) :
    feA0 1 x = (((x⁻¹ : Rˣ) : R) ^ 6) * (((x : R) - 1) ^ 2 * ((x : R) + 1)) ∧
    feA2 1 x = feA0 1 x := by
  constructor
  · simp only [feA0, Units.val_one, one_pow, mul_one]; ring
  · simp only [feA0, feA2, Units.val_one, one_pow, mul_one]

/-- **Substrate Positivity of `feA0` and `feA2` (`1 < q`, `1 < x`):**
Over any strict ordered commutative ring `R`, whenever `1 < (q : R)` and `1 < (x : R)` (holding at
every colored-Jones rung `x = q^N`, `N ≥ 1`, on `q₀ > 1`), `0 < feA0 q x`, `0 < feA2 q x`, and
any Abel–Heine step `feA2 q x * W_{N+1} = feA0 q x * W_N` preserves strict positivity `0 < W_N → 0 < W_{N+1}`. -/
theorem feA0_feA2_pos_and_casoratian_sign
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q x : Rˣ) (hq : (1 : R) < (q : R)) (hx : (1 : R) < (x : R)) :
    0 < feA0 q x ∧
    0 < feA2 q x ∧
    (∀ W_N W_succ : R,
      feA2 q x * W_succ = feA0 q x * W_N → 0 < W_N → 0 < W_succ) := by
  have hq0 : (0 : R) < (q : R) := lt_trans zero_lt_one hq
  have hx0 : (0 : R) < (x : R) := lt_trans zero_lt_one hx
  have hxi_pos : (0 : R) < ((x⁻¹ : Rˣ) : R) := by
    by_contra hle
    push_neg at hle
    have hnp : (x : R) * ((x⁻¹ : Rˣ) : R) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hx0.le hle
    rw [Units.mul_inv x] at hnp
    linarith
  have hxi6_pos : 0 < ((x⁻¹ : Rˣ) : R) ^ 6 := pow_pos hxi_pos 6
  have hx2_gt1 : 1 < (x : R) ^ 2 := one_lt_pow₀ hx (by decide)
  have hq2_gt1 : 1 < (q : R) ^ 2 := one_lt_pow₀ hq (by decide)
  have hq3_gt1 : 1 < (q : R) ^ 3 := one_lt_pow₀ hq (by decide)
  have hx2q3_gt1 : 1 < (x : R) ^ 2 * (q : R) ^ 3 := by
    have hm : 1 * (q : R) ^ 3 < (x : R) ^ 2 * (q : R) ^ 3 :=
      mul_lt_mul_of_pos_right hx2_gt1 (lt_trans zero_lt_one hq3_gt1)
    linarith
  have hxq2_gt1 : 1 < (x : R) * (q : R) ^ 2 := by
    have hm : 1 * (q : R) ^ 2 < (x : R) * (q : R) ^ 2 :=
      mul_lt_mul_of_pos_right hx (lt_trans zero_lt_one hq2_gt1)
    linarith
  have hx2q_gt1 : 1 < (x : R) ^ 2 * (q : R) := by
    have hm : 1 * (q : R) < (x : R) ^ 2 * (q : R) := mul_lt_mul_of_pos_right hx2_gt1 hq0
    linarith
  have ha0_pos : 0 < feA0 q x := by
    unfold feA0
    exact mul_pos hxi6_pos (mul_pos (by linarith) (by linarith))
  have ha2_pos : 0 < feA2 q x := by
    unfold feA2
    exact mul_pos hxi6_pos (mul_pos (by linarith) (by linarith))
  refine ⟨ha0_pos, ha2_pos, fun W_N W_succ heq hWN => ?_⟩
  have hrhs : 0 < feA0 q x * W_N := mul_pos ha0_pos hWN
  rw [← heq] at hrhs
  by_contra hle
  push_neg at hle
  have hnp : feA2 q x * W_succ ≤ 0 := mul_nonpos_of_nonneg_of_nonpos ha2_pos.le hle
  linarith

end ClassicalShadowAndPositivity

/-! ## Section 4: Habiro Summand Recurrence, Cyclotomic Truncation, & `A₄₁`-Polynomial WKB Symbol -/

section HabiroAndAPolynomial

variable {R : Type*} [CommRing R]

/-- Figure-eight (`4₁`) Habiro–Kashaev summand `T_m(q) = ∏_{k=1}^m (1 - q^k)(1 - q^{-k})`. -/
def habiroFourOneTerm (q : Rˣ) : ℕ → R
  | 0 => 1
  | m + 1 =>
      ((1 - (q : R) ^ (m + 1)) * (1 - ((q⁻¹ : Rˣ) : R) ^ (m + 1))) * habiroFourOneTerm q m

/-- Truncated Habiro–Kashaev sum `J_{M}(4₁; q) = ∑_{m < M} T_m(q)`. -/
def kashaevFourOneSum (q : Rˣ) (M : ℕ) : R :=
  ∑ m ∈ range M, habiroFourOneTerm q m

/-- Explicit finite-product representation `T_m(q) = ∏_{k < m} (1 - q^{k+1})(1 - q^{-(k+1)})`. -/
theorem habiroFourOneTerm_eq_prod (q : Rˣ) (m : ℕ) :
    habiroFourOneTerm q m =
      ∏ k ∈ range m, ((1 - (q : R) ^ (k + 1)) * (1 - ((q⁻¹ : Rˣ) : R) ^ (k + 1))) := by
  induction m with
  | zero => simp [habiroFourOneTerm]
  | succ k ih =>
    rw [habiroFourOneTerm, ih, Finset.prod_range_succ, mul_comm]

/-- **Exact `q`-Holonomic / Habiro Recurrence Step (`T_{m+1}(q) = (2 - q^{m+1} - q^{-(m+1)}) T_m(q)`):** -/
theorem habiroFourOneTerm_succ_laurent (q : Rˣ) (m : ℕ) :
    habiroFourOneTerm q (m + 1) =
      (2 - (q : R) ^ (m + 1) - ((q⁻¹ : Rˣ) : R) ^ (m + 1)) * habiroFourOneTerm q m := by
  have hpow : (q : R) ^ (m + 1) * (((q⁻¹ : Rˣ) : R) ^ (m + 1)) = 1 := by
    rw [← mul_pow, Units.mul_inv q, one_pow]
  simp only [habiroFourOneTerm]
  linear_combination habiroFourOneTerm q m * hpow

/-- **Amphicheiral Bar-Symmetry (`T_m(q⁻¹) = T_m(q)` over `[CommRing R]`):** -/
theorem habiroFourOneTerm_bar_symm (q : Rˣ) (m : ℕ) :
    habiroFourOneTerm q⁻¹ m = habiroFourOneTerm q m := by
  induction m with
  | zero => rfl
  | succ k ih =>
    simp only [habiroFourOneTerm, inv_inv, ih]
    ring

/-- **Cyclotomic Vanishing (`q^N = 1 ⟹ T_m(q) = 0` for all `m ≥ N`):** -/
theorem habiroFourOneTerm_eq_zero_of_pow_eq_one {q : Rˣ} {N : ℕ}
    (hN : 0 < N) (hqN : (q : R) ^ N = 1) {m : ℕ} (hm : N ≤ m) :
    habiroFourOneTerm q m = 0 := by
  induction m with
  | zero => omega
  | succ k ih =>
    by_cases hk : N ≤ k
    · simp only [habiroFourOneTerm, ih hk, mul_zero]
    · have heq : k + 1 = N := by omega
      simp only [habiroFourOneTerm, heq, hqN, sub_self, zero_mul]

/-- **Exact Cyclotomic Stabilization of the Kashaev Sum (`q^N = 1 ⟹ ∑_{m < M} T_m = ∑_{m < N} T_m`):** -/
theorem kashaevFourOneSum_truncates_at_root {q : Rˣ} {N M : ℕ}
    (hN : 0 < N) (hqN : (q : R) ^ N = 1) (hNM : N ≤ M) :
    kashaevFourOneSum q M = kashaevFourOneSum q N := by
  unfold kashaevFourOneSum
  symm
  refine Finset.sum_subset (Finset.range_mono hNM) fun m _ hmN => ?_
  have hle : N ≤ m := Nat.le_of_not_lt (by simpa using hmN)
  exact habiroFourOneTerm_eq_zero_of_pow_eq_one hN hqN hle

/-- Classical figure-eight `A`-polynomial longitude trace `τ(x) = x² - x - 2 - x⁻¹ + x⁻²`. -/
def feAPolyTrace (x : Rˣ) : R :=
  (x : R) ^ 2 - (x : R) - 2 - ((x⁻¹ : Rˣ) : R) + ((x⁻¹ : Rˣ) : R) ^ 2

/-- Classical figure-eight `A`-polynomial geometric branch `A₄₁(M, x) = M² - τ(x) M + 1`. -/
def feAPolynomial (x : Rˣ) (M : R) : R :=
  M ^ 2 - feAPolyTrace x * M + 1

/-- **WKB Principal Symbol at `q = 1` Recovers the Figure-Eight `A`-Polynomial (`#10013` Bridge):**
At `q = 1`, the homogeneous `q`-Zeilberger symbol `feA2 1 x · M² + feA1 1 x · M + feA0 1 x`
factors identically over `[CommRing R]` as `feA2 1 x · (M² - (x² - x - 2 - x⁻¹ + x⁻²) M + 1)`. -/
theorem feOperator_q_one_principal_symbol (x : Rˣ) (M : R) :
    feA1 1 x = -feA2 1 x * feAPolyTrace x ∧
    feA2 1 x * M ^ 2 + feA1 1 x * M + feA0 1 x = feA2 1 x * feAPolynomial x M := by
  have hxi : (x : R) * ((x⁻¹ : Rˣ) : R) = 1 := Units.mul_inv x
  have hx2 : (x : R) ^ 2 * (((x⁻¹ : Rˣ) : R) ^ 2) = 1 := by rw [← mul_pow, hxi, one_pow]
  have ha1 : feA1 1 x = -feA2 1 x * feAPolyTrace x := by
    apply unit_mul_left_cancel (x ^ 2)
    unfold feA1 feA2 feAPolyTrace
    simp only [inv_one, Units.val_one, one_pow, mul_one, Units.val_pow_eq_pow_val]
    calc
      (x : R) ^ 2 * -((((x⁻¹ : Rˣ) : R) ^ 8) *
          (((x : R) - 1) ^ 2 * ((x : R) + 1) *
            ((x : R) ^ 4 - (x : R) ^ 3 - (x : R) ^ 2 - (x : R) ^ 2 - (x : R) + 1)))
        = -((((x : R) ^ 2 * ((x⁻¹ : Rˣ) : R) ^ 2) * ((x⁻¹ : Rˣ) : R) ^ 6) *
            (((x : R) - 1) ^ 2 * ((x : R) + 1) *
              ((x : R) ^ 4 - (x : R) ^ 3 - 2 * (x : R) ^ 2 - (x : R) + 1))) := by ring
      _ = -((((x⁻¹ : Rˣ) : R) ^ 6) * (((x : R) - 1) ^ 2 * ((x : R) + 1) *
            ((x : R) ^ 4 - (x : R) ^ 3 - 2 * (x : R) ^ 2 -
              (x : R) * ((x : R) * ((x⁻¹ : Rˣ) : R)) +
              ((x : R) ^ 2 * ((x⁻¹ : Rˣ) : R) ^ 2)))) := by rw [hx2, hxi]; ring
      _ = (x : R) ^ 2 * (-((((x⁻¹ : Rˣ) : R) ^ 6) * (((x : R) - 1) * ((x : R) ^ 2 - 1))) *
            ((x : R) ^ 2 - (x : R) - 2 - ((x⁻¹ : Rˣ) : R) + ((x⁻¹ : Rˣ) : R) ^ 2)) := by ring
  refine ⟨ha1, ?_⟩
  obtain ⟨_, ha20⟩ := feA0_eq_feA2_at_q_one x
  rw [ha1, ← ha20]
  unfold feAPolynomial
  ring

/-- **Four-Factor Discriminant of the Figure-Eight `A`-Polynomial Trace (`[CommRing R]`):**
Setting `s = x + x⁻¹`, `τ(x)² - 4 = (s - 2)(s + 1)(s - 3)(s + 2)`, separating the peripheral
cusps (`s = ±2`), the sixth-root geometric locus (`s = -1`, angle `π/3`), and the Anosov monodromy
trace (`s = 3`). -/
theorem feAPolyTrace_discriminant_factorization (x : Rˣ) :
    feAPolyTrace x ^ 2 - 4 =
      ((x : R) + ((x⁻¹ : Rˣ) : R) - 2) *
      ((x : R) + ((x⁻¹ : Rˣ) : R) + 1) *
      ((x : R) + ((x⁻¹ : Rˣ) : R) - 3) *
      ((x : R) + ((x⁻¹ : Rˣ) : R) + 2) := by
  have hxi : (x : R) * ((x⁻¹ : Rˣ) : R) = 1 := Units.mul_inv x
  have htr : feAPolyTrace x =
      ((x : R) + ((x⁻¹ : Rˣ) : R)) ^ 2 - ((x : R) + ((x⁻¹ : Rˣ) : R)) - 4 := by
    unfold feAPolyTrace
    calc
      (x : R) ^ 2 - (x : R) - 2 - ((x⁻¹ : Rˣ) : R) + ((x⁻¹ : Rˣ) : R) ^ 2
        = ((x : R) + ((x⁻¹ : Rˣ) : R)) ^ 2 - ((x : R) + ((x⁻¹ : Rˣ) : R)) - 2 -
            2 * ((x : R) * ((x⁻¹ : Rˣ) : R)) := by ring
      _ = ((x : R) + ((x⁻¹ : Rˣ) : R)) ^ 2 - ((x : R) + ((x⁻¹ : Rˣ) : R)) - 4 := by
            rw [hxi]; ring
  rw [htr]
  ring

end HabiroAndAPolynomial

end QOU.BraidKnot.FourOneQZeilbergerBarParity
