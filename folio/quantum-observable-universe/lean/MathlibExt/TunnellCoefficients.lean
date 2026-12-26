/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Tactic.Ring

/-!
# The coefficients of Tunnell's form are not multiplicative

Tunnell's weight-`3/2` cusp form on `Γ₀(128)` is `η(8z) η(16z) θ(2z)`, with `q`-expansion

  `g = q ∏_{k ≥ 1} (1 - q^{8k}) (1 - q^{16k}) · ∑_{j ∈ ℤ} q^{2 j²} = ∑ a(n) qⁿ`.

Up to `q^33` only the factors with `8k ≤ 33` and the terms with `2 j² ≤ 33` contribute, so the
coefficients `a(n)`, `n ≤ 33`, are those of the polynomial `tunnellTrunc` below. They give
`a(3) = 2`, `a(11) = -2` and `a(33) = 4`. So `a(3) a(11) ≠ a(33)` although `3` and `11` are
coprime: the coefficients are not multiplicative.

This is the erratum to McSpirit–Rolen, Corollary 1.6 (a), read with Fantini–Rella's definition of
a modular resurgent series (arXiv 2404.11550, Definitions 3.1 and 3.2). That definition asks the
Stokes constants to be the coefficients of an L-function, a Dirichlet series with an Euler product.
At a rational point the Stokes constants of the Eichler integral of a cusp form `∑ a(m) qᵐ` are a
constant times `a(m) ζ^{am}` (McSpirit–Rolen §3.1, Type 4), so for Tunnell's form they are not
multiplicative.

Polynomials are computed as lists of coefficients (`ListPoly`), with `toPoly_mul` saying that the
list product is the product of polynomials, so the coefficients are checked by `decide`.
-/

set_option autoImplicit false

namespace Tunnell

open Polynomial

/-- A polynomial as the list of its coefficients, constant term first. -/
abbrev ListPoly := List ℤ

/-- The polynomial of a list of coefficients. -/
noncomputable def toPoly : ListPoly → ℤ[X]
  | [] => 0
  | a :: p => C a + X * toPoly p

/-- Sum of coefficient lists. -/
def addL : ListPoly → ListPoly → ListPoly
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a + b) :: addL p q

/-- Product of coefficient lists. -/
def mulL : ListPoly → ListPoly → ListPoly
  | [], _ => []
  | a :: p, q => addL (q.map (a * ·)) (0 :: mulL p q)

theorem toPoly_addL : ∀ p q : ListPoly, toPoly (addL p q) = toPoly p + toPoly q
  | [], q => by simp [addL, toPoly]
  | a :: p, [] => by simp [addL, toPoly]
  | a :: p, b :: q => by
    simp only [addL, toPoly, toPoly_addL p q, C_add]
    ring

theorem toPoly_map_mul (a : ℤ) : ∀ q : ListPoly, toPoly (q.map (a * ·)) = C a * toPoly q
  | [] => by simp [toPoly]
  | b :: q => by
    simp only [List.map_cons, toPoly, toPoly_map_mul a q, C_mul]
    ring

theorem toPoly_mul : ∀ p q : ListPoly, toPoly (mulL p q) = toPoly p * toPoly q
  | [], q => by simp [mulL, toPoly]
  | a :: p, q => by
    simp only [mulL, toPoly_addL, toPoly_map_mul, toPoly, C_0, zero_add, toPoly_mul p q]
    ring

theorem coeff_toPoly : ∀ (p : ListPoly) (n : ℕ), (toPoly p).coeff n = p.getD n 0
  | [], n => by simp [toPoly]
  | a :: p, 0 => by simp [toPoly]
  | a :: p, n + 1 => by
    rw [toPoly, coeff_add, coeff_C, coeff_X_mul, coeff_toPoly p n]
    simp

/-- `qᵐ`. -/
def monoL (m : ℕ) : ListPoly := List.replicate m 0 ++ [1]

/-- `1 - qᵐ`. -/
def oneSubL (m : ℕ) : ListPoly := addL [1] (List.replicate m 0 ++ [-1])

/-- The product of a list of coefficient lists. -/
def prodL : List ListPoly → ListPoly
  | [] => [1]
  | p :: l => mulL p (prodL l)

/-- The sum of a list of coefficient lists. -/
def sumL : List ListPoly → ListPoly
  | [] => []
  | p :: l => addL p (sumL l)

/-- `q ∏_{k=1}^{4} (1 - q^{8k}) (1 - q^{16k}) · ∑_{|j| ≤ 4} q^{2 j²}`: Tunnell's form through `q^33`. -/
def tunnellTrunc : ListPoly :=
  mulL (monoL 1) (mulL
    (prodL ((List.range 4).map fun k => mulL (oneSubL (8 * (k + 1))) (oneSubL (16 * (k + 1)))))
    (addL (monoL 0) (sumL ((List.range 4).map fun j => mulL [2] (monoL (2 * (j + 1) ^ 2))))))

/-- The coefficient `a(n)`, for `n ≤ 33`. -/
def a (n : ℕ) : ℤ := tunnellTrunc.getD n 0

theorem a_three : a 3 = 2 := by decide
theorem a_eleven : a 11 = -2 := by decide
theorem a_thirtyThree : a 33 = 4 := by decide

/-- **The coefficients of Tunnell's form are not multiplicative**: `a(3) a(11) ≠ a(33)`. -/
theorem not_multiplicative : a 3 * a 11 ≠ a 33 := by
  rw [a_three, a_eleven, a_thirtyThree]; decide

/-- The same statement for the polynomial itself. -/
theorem coeff_not_multiplicative :
    (toPoly tunnellTrunc).coeff 3 * (toPoly tunnellTrunc).coeff 11 ≠ (toPoly tunnellTrunc).coeff 33 := by
  simp only [coeff_toPoly]
  exact not_multiplicative

end Tunnell
