import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.Data.Nat.Choose.Central
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Tactic.LinearCombination

/-!
# The theta functional equation in the Legendre variable: the formal part

Jacobi's `θ₃(τ)² = ₂F₁(½, ½; 1; λ)` with `λ = θ₂⁴/θ₃⁴` (the modular λ-function), and
`τ ↦ −1/τ` acts on `λ` as `λ ↦ 1 − λ`. In the variable `μ = λ/16` the series has integer
coefficients,

  `F(μ) = Σ_n C(2n, n)² μⁿ`,

and the transformation `θ(−1/τ) = √(−iτ) θ(τ)` becomes a statement about the Picard–Fuchs
(Legendre) equation of `F`. This file proves the formal part, with no analysis:

* `picardFuchs_thetaSq`: `F` solves `μ(1 − 16μ) F″ + (1 − 32μ) F′ − 4F = 0` in `ℤ⟦μ⟧`
  (`legendreRec` is its coefficient form, `(n+1)² c_(n+1) = 4(2n+1)² c_n`).
* `legendreOp_comp_one_sub`: in the variable `λ`, the operator
  `L = 4λ(1−λ)∂² + 4(1−2λ)∂ − 1` (Legendre's operator times 4, fraction-free) commutes with
  `λ ↦ 1 − λ`, over any commutative ring. So `τ ↦ −1/τ` is a symmetry of the equation.

What stays transcendental is the connection between the expansions at the cusps `λ = 0` and
`λ = 1`: the second solution at each cusp carries `log λ`, and `F(1 − λ)/F(λ)` is the period
ratio `−iτ`, i.e. the `√(−iτ)` of the theta transformation. That is one archimedean step,
not stated here.

Literature: Jacobi, *Fundamenta nova* (1829); Legendre; Borwein–Borwein, *Pi and the AGM*
(1987), Ch. 2 and 5.

Algebraic, no fraction, no analysis.
-/

set_option autoImplicit false

namespace QOU.Core.LegendreThetaFormal

section Series

open PowerSeries

/-- `F(μ) = Σ_n C(2n, n)² μⁿ = θ₃²` in the variable `μ = λ/16`. -/
noncomputable def thetaSq : PowerSeries ℤ := mk fun n => ((n.centralBinom : ℤ)) ^ 2

/-- The coefficient form of the Picard–Fuchs equation: `(n+1)² c_(n+1) = 4(2n+1)² c_n`. -/
theorem legendreRec (n : ℕ) :
    ((n + 1 : ℤ)) ^ 2 * ((n + 1).centralBinom : ℤ) ^ 2
      = 4 * (2 * n + 1 : ℤ) ^ 2 * (n.centralBinom : ℤ) ^ 2 := by
  have h := Nat.succ_mul_centralBinom_succ n
  have h' : ((n + 1 : ℤ)) * ((n + 1).centralBinom : ℤ) = 2 * (2 * n + 1) * n.centralBinom := by
    exact_mod_cast h
  have := congrArg (· ^ 2) h'
  try simp only at this
  linear_combination this

/-- **Picard–Fuchs.** `μ(1 − 16μ) F″ + (1 − 32μ) F′ − 4F = 0` for `F = Σ C(2n,n)² μⁿ`, written
out as `μF″ + F′ − 16 μ(μF″) − 32 μF′ − 4F = 0`. -/
theorem picardFuchs_thetaSq :
    X * derivativeFun (derivativeFun thetaSq) + derivativeFun thetaSq
      - C (16 : ℤ) * (X * (X * derivativeFun (derivativeFun thetaSq)))
      - C (32 : ℤ) * (X * derivativeFun thetaSq) - C (4 : ℤ) * thetaSq = 0 := by
  ext n
  have c : ∀ k, coeff k thetaSq = ((k.centralBinom : ℤ)) ^ 2 := fun k => coeff_mk _ _
  have hR := legendreRec n
  -- Lean v4.35 port: `derivativeFun` is now (deprecated) `derivative.toFun`.
  have hd : ∀ f : PowerSeries ℤ, derivativeFun f = (PowerSeries.derivative (R := ℤ)) f := fun _ => rfl
  simp only [hd]
  rcases n with _ | _ | m
  · simp only [map_sub, map_add, coeff_C_mul, coeff_zero_X_mul, coeff_derivative, c,
      map_zero]
    push_cast at hR ⊢
    linear_combination hR
  · simp only [map_sub, map_add, coeff_C_mul, coeff_succ_X_mul, coeff_zero_X_mul,
      coeff_derivative, c, map_zero]
    push_cast at hR ⊢
    linear_combination hR
  · simp only [map_sub, map_add, coeff_C_mul, coeff_succ_X_mul, coeff_derivative, c,
      map_zero]
    push_cast at hR ⊢
    linear_combination hR

end Series

section Symmetry

open Polynomial

variable {R : Type*} [CommRing R]

/-- Legendre's operator times 4: `L p = 4λ(1−λ) p″ + 4(1−2λ) p′ − p`. -/
noncomputable def legendreOp (p : R[X]) : R[X] :=
  4 * Polynomial.X * (1 - Polynomial.X) * derivative (derivative p)
    + 4 * (1 - 2 * Polynomial.X) * derivative p - p

/-- **`λ ↦ 1 − λ` is a symmetry of Legendre's equation** (the formal shadow of `τ ↦ −1/τ`). -/
theorem legendreOp_comp_one_sub (p : R[X]) :
    legendreOp (p.comp (1 - Polynomial.X)) = (legendreOp p).comp (1 - Polynomial.X) := by
  simp only [legendreOp, derivative_comp, derivative_sub, derivative_mul, derivative_zero, derivative_one, Polynomial.derivative_X,
    sub_comp, mul_comp, add_comp, X_comp, one_comp, ofNat_comp]
  ring

end Symmetry

end QOU.Core.LegendreThetaFormal
