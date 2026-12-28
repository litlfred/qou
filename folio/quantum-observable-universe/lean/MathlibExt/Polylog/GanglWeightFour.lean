/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Polylog.SymbolReflect
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-!
# Statements of Gangl, *Multiple polylogarithms in weight 4*, Proposition 1 and Theorem 17

Both are identities between symbols modulo products, in the field `F n = ℚ(x₁, …, xₙ)` of rational
functions. The symbols are those of `MathlibExt.Polylog.Symbol`: `gsym` is Goncharov's symbol of an
iterated integral, `Li n` the symbol of the classical polylogarithm, `I31 x y = gsym [0, x, 0, 0, y, 1]`
the symbol of `I_{3,1}(x, y)`, and `a ≐ b` equality modulo the span of shuffle products.

**Conventions of the source** (§1, *Conventions*). A multiple polylogarithm is passed to its
iterated integral, `Li_{n₁,…,n_d}(z₁, …, z_d) = (-1)^d I_{n₁,…,n_d}(1/(z₁⋯z_d), 1/(z₂⋯z_d), …, 1/z_d)`,
with `I_{n₁,…,n_d}(a₁, …, a_d) = I(0; a₁, 0^{n₁-1}, …, a_d, 0^{n_d-1}; 1)`. With these conventions
`gsym [0, x, 0, 0, y, 1]` is the nine-term symbol of `I_{3,1}(x, y)` printed in §3.3, term for term.

**Proposition 1** (weight 3). `Li_{2,1}` and `Li_{1,1,1}` are combinations of `Li_3` modulo products.

* Part (a), `Li_{2,1}(x, y) = I(0; 1/(xy), 0, 1/y; 1)`, holds as printed.
* Part (b) does not hold as printed. A computer check of the symbols (by the projector of
  Duhr–Gangl–Rhodes, whose kernel is the span of shuffles) finds that the identity holds for
  `I_{1,1,1}(1/(xyz), 1/(xy), 1/x) = -Li_{1,1,1}(z, y, x)` in place of `Li_{1,1,1}(z, y, x)`, and with
  `Li₃(y/(y - 1))` in place of the printed `Li₃(y/(1 - y))`; with either printed form it fails. The
  statement below is the corrected one, in iterated-integral form, which needs no sign convention.

**Theorem 17** (Goncharov's conjecture in weight 4). There are `122` rational functions
`f_j(x, y, z)` and rational coefficients `c_j` with
`Σ c_j Li₄(f_j) ≐ I_{3,1}(V₀(x, y), z)`, where `V₀(x, y)` is the five-term combination
`[x] + [y] + [(1 - x)/(1 - xy)] + [1 - xy] + [(1 - y)/(1 - xy)]` and `I_{3,1}` is extended linearly
in its first argument.

The statement is the existence the theorem asserts. The `122` terms printed in Appendix 1 (in six
variables, specialised by `a, b, c, d, e, f = 0, 1, x, 1/y, ∞, z`, which turns the five arguments
there into those of `V₀(x, y)` and `g` into `z`) satisfy it after multiplication by `-1/4`: a computer
check of the symbols gives `Σ c_j Li₄(f_j) ≐ -4 I_{3,1}(V₀(x, y), z)`, and in six variables
`≐ 4 Σᵢ I_{3,1}(g, xᵢ)`. Scaling the coefficients keeps `122` terms.

Proposition 1 is proved here (`prop1`), over any commutative ring first (`prop1a_of`,
`prop1b_of`): each letter is written as an integral combination of base letters, both sides
become formal combinations of words (`MathlibExt.Polylog.Symbol.gsym_eq_evalS`,
`Li_three_eq_evalS`), and their difference minus an explicit combination of shuffles, found by
Lyndon reduction, is checked to vanish by `zcheck`.

-- Ref: [gangl2016-weight4] H. Gangl, Multiple polylogarithms in weight 4, arXiv:1609.05557, §1
--   (conventions), §3.2 (Proposition 1), §3.3 (the symbol of `I_{3,1}`), §3.4 (Theorem 17).
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false

namespace MathlibExt.Polylog.Gangl

open MathlibExt.Polylog.Symbol

/-- The field `ℚ(x₁, …, xₙ)`. -/
abbrev F (n : ℕ) := FractionRing (MvPolynomial (Fin n) ℚ)

/-- The `i`-th variable of `ℚ(x₁, …, xₙ)`. -/
noncomputable def var {n : ℕ} (i : Fin n) : F n :=
  algebraMap (MvPolynomial (Fin n) ℚ) (F n) (MvPolynomial.X i)

/-- Equality in `ℚ(x₁, …, xₙ)` is decidable without choice: `p/s = q/t` exactly when `t p = s q`,
an equality of polynomials. -/
noncomputable instance decEqF (n : ℕ) : DecidableEq (F n) := fun a b =>
  Localization.recOnSubsingleton₂ a b fun p q s t =>
    decidable_of_iff ((t : MvPolynomial (Fin n) ℚ) * p = s * q) (by
      rw [Localization.mk_eq_mk_iff, Localization.r_iff_exists]
      constructor
      · intro h; exact ⟨1, by simp [h]⟩
      · rintro ⟨c, hc⟩
        exact (mul_cancel_left_mem_nonZeroDivisors c.2).1 hc)

/-- Being a unit in `ℚ(x₁, …, xₙ)` is being non-zero, decided without choice. -/
noncomputable instance decIsUnitF (n : ℕ) : DecidablePred (IsUnit : F n → Prop) := fun a =>
  decidable_of_iff (a ≠ 0) isUnit_iff_ne_zero.symm

/-- **Gangl, Proposition 1(a)**: `Li_{2,1}(x, y) ≐ Li₃(1 - xy) + Li₃(1 - y) - Li₃((1 - y)/(1 - xy))
- Li₃(x) + Li₃(x(1 - y)/(1 - xy))`. -/
def Prop1a : Prop :=
  let x := var (0 : Fin 2); let y := var (1 : Fin 2)
  gsym [0, (x * y)⁻¹, 0, y⁻¹, 1] ≐
    Li 3 (1 - x * y) + Li 3 (1 - y) - Li 3 ((1 - y) / (1 - x * y)) - Li 3 x +
      Li 3 (x * (1 - y) / (1 - x * y))

/-- **Gangl, Proposition 1(b)**, corrected: `I_{1,1,1}(1/(xyz), 1/(xy), 1/x)`, that is
`-Li_{1,1,1}(z, y, x)`, is the printed eight-term combination of `Li₃`, with `Li₃(y/(y - 1))` for the
printed `Li₃(y/(1 - y))`. -/
def Prop1b : Prop :=
  let x := var (0 : Fin 3); let y := var (1 : Fin 3); let z := var (2 : Fin 3)
  gsym [0, (x * y * z)⁻¹, (x * y)⁻¹, x⁻¹, 1] ≐
    Li 3 ((1 - x * y * z) / (1 - z)) + Li 3 (-((1 - x) * y / (1 - y))) - Li 3 (y * z) -
      Li 3 (-((1 - x) * y * (1 - z) / ((1 - y) * (1 - x * y * z)))) +
      Li 3 ((1 - x) * y * z / (1 - x * y * z)) - Li 3 (1 / (1 - z)) - Li 3 (y / (y - 1)) +
      Li 3 (y * (1 - z) / (y - 1))

/-- **Gangl, Proposition 1**, with part (b) corrected.
Cited result: arxiv-1609.05557v1#proposition:1 (corrected: part (b) holds for
`I_{1,1,1} = -Li_{1,1,1}` and with `Li₃(y/(y - 1))`; the printed form fails) -/
def Prop1 : Prop := Prop1a ∧ Prop1b

/-- A polynomial with a non-zero value is non-zero in `ℚ(x₁, …, xₙ)`. -/
theorem var_ne (n : ℕ) (p : MvPolynomial (Fin n) ℚ) (v : Fin n → ℚ) (hv : MvPolynomial.eval v p ≠ 0) :
    algebraMap (MvPolynomial (Fin n) ℚ) (F n) p ≠ 0 := by
  intro h
  apply hv
  rw [(IsFractionRing.injective (MvPolynomial (Fin n) ℚ) (F n)) (h.trans (map_zero _).symm)]
  simp

/-- Proposition 1(a) over any commutative ring, for `x, y` with the base letters units. -/
theorem prop1a_of {R : Type*} [CommRing R] [DecidablePred (IsUnit : R → Prop)] (x y : R)
    (h0 : IsUnit (x)) (h1 : IsUnit (x - 1)) (h2 : IsUnit (x*y - 1)) (h3 : IsUnit (y)) (h4 : IsUnit (y - 1)) :
    gsym [0, Ring.inverse (x * y), 0, Ring.inverse (y), 1] ≐
      Li 3 (1 - x * y) + Li 3 (1 - y) - Li 3 ((1 - y) * Ring.inverse (1 - x * y)) - Li 3 (x) + Li 3 (x * (1 - y) * Ring.inverse (1 - x * y)) := by
  have u0 : IsUnit (x * y) := by
    rw [show (x * y) = ([(x, 1), (y, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod by simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring]
    exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4]))
  have r0 : (x * y) * Ring.inverse (x * y) = 1 := Ring.mul_inverse_cancel _ u0
  have i0 : IsUnit (Ring.inverse (x * y)) := isUnit_ringInverse.2 u0
  have u1 : IsUnit (y) := h3
  have r1 : (y) * Ring.inverse (y) = 1 := Ring.mul_inverse_cancel _ u1
  have i1 : IsUnit (Ring.inverse (y)) := isUnit_ringInverse.2 u1
  have l1 : letter (Ring.inverse (y)) = -letter (y) := letter_inv_of_mul r1
  have u2 : IsUnit (1 - x * y) := by
    rw [show (1 - x * y) = -([(x*y - 1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod by simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring]
    exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4])).neg
  have r2 : (1 - x * y) * Ring.inverse (1 - x * y) = 1 := Ring.mul_inverse_cancel _ u2
  have i2 : IsUnit (Ring.inverse (1 - x * y)) := isUnit_ringInverse.2 u2
  have u3 : IsUnit (x) := h0
  have r3 : (x) * Ring.inverse (x) = 1 := Ring.mul_inverse_cancel _ u3
  have i3 : IsUnit (Ring.inverse (x)) := isUnit_ringInverse.2 u3
  have l3 : letter (Ring.inverse (x)) = -letter (x) := letter_inv_of_mul r3
  have u4 : IsUnit (x - 1) := h1
  have r4 : (x - 1) * Ring.inverse (x - 1) = 1 := Ring.mul_inverse_cancel _ u4
  have i4 : IsUnit (Ring.inverse (x - 1)) := isUnit_ringInverse.2 u4
  have l4 : letter (Ring.inverse (x - 1)) = -letter (x - 1) := letter_inv_of_mul r4
  have u5 : IsUnit (x*y - 1) := h2
  have r5 : (x*y - 1) * Ring.inverse (x*y - 1) = 1 := Ring.mul_inverse_cancel _ u5
  have i5 : IsUnit (Ring.inverse (x*y - 1)) := isUnit_ringInverse.2 u5
  have l5 : letter (Ring.inverse (x*y - 1)) = -letter (x*y - 1) := letter_inv_of_mul r5
  have u6 : IsUnit (y - 1) := h4
  have r6 : (y - 1) * Ring.inverse (y - 1) = 1 := Ring.mul_inverse_cancel _ u6
  have i6 : IsUnit (Ring.inverse (y - 1)) := isUnit_ringInverse.2 u6
  have l6 : letter (Ring.inverse (y - 1)) = -letter (y - 1) := letter_inv_of_mul r6
  generalize Ring.inverse (1 - x * y) = w2 at r2 i2 ⊢
  generalize Ring.inverse (x*y - 1) = w5 at r5 i5 l5 ⊢
  generalize Ring.inverse (x * y) = w0 at r0 i0 ⊢
  generalize Ring.inverse (x - 1) = w4 at r4 i4 l4 ⊢
  generalize Ring.inverse (y - 1) = w6 at r6 i6 l6 ⊢
  generalize Ring.inverse (y) = w1 at r1 i1 l1 ⊢
  generalize Ring.inverse (x) = w3 at r3 i3 l3 ⊢
  let bb : ℕ → Letters R := fun i => letter ([x, x - 1, x*y - 1, y, y - 1].getD i 0)
  have f0 : (0 - w0 : R) = -([(w3, 1), (w1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (-w1*w3) * r0 + (w0) * r1 + (w0*w1*y) * r3
  have q0 : letter (0 - w0) = evalL bb [(-1, 0), (-1, 3)] := by
    rw [f0, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f1 : (0 - w1 : R) = -([(w1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring
  have q1 : letter (0 - w1) = evalL bb [(-1, 3)] := by
    rw [f1, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f2 : (w0 - 0 : R) = ([(w3, 1), (w1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w1*w3) * r0 + (-w0) * r1 + (-w0*w1*y) * r3
  have q2 : letter (w0 - 0) = evalL bb [(-1, 0), (-1, 3)] := by
    rw [f2, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f3 : (w0 - w1 : R) = -([(x - 1, 1), (w3, 1), (w1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (-w1*w3*x + w1*w3 + w1) * r0 + (-w0) * r1 + (w0*w1*x*y - w0*w1*y) * r3
  have q3 : letter (w0 - w1) = evalL bb [(1, 1), (-1, 0), (-1, 3)] := by
    rw [f3, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f4 : (w0 - 1 : R) = -([(x*y - 1, 1), (w3, 1), (w1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (-w1*w3*x*y + w1*w3 + 1) * r0 + (w0*x*y - w0) * r1 + (w0*w1*x*y^2 - w0*w1*y) * r3
  have q4 : letter (w0 - 1) = evalL bb [(1, 2), (-1, 0), (-1, 3)] := by
    rw [f4, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f5 : (w1 - 0 : R) = ([(w1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring
  have q5 : letter (w1 - 0) = evalL bb [(-1, 3)] := by
    rw [f5, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f6 : (w1 - w0 : R) = ([(x - 1, 1), (w3, 1), (w1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w1*w3*x - w1*w3 - w1) * r0 + (w0) * r1 + (-w0*w1*x*y + w0*w1*y) * r3
  have q6 : letter (w1 - w0) = evalL bb [(1, 1), (-1, 0), (-1, 3)] := by
    rw [f6, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f7 : (w1 - 1 : R) = -([(y - 1, 1), (w1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (1) * r1
  have q7 : letter (w1 - 1) = evalL bb [(1, 4), (-1, 3)] := by
    rw [f7, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f8 : (1 - w0 : R) = ([(x*y - 1, 1), (w3, 1), (w1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w1*w3*x*y - w1*w3 - 1) * r0 + (-w0*x*y + w0) * r1 + (-w0*w1*x*y^2 + w0*w1*y) * r3
  have q8 : letter (1 - w0) = evalL bb [(1, 2), (-1, 0), (-1, 3)] := by
    rw [f8, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f9 : (1 - w1 : R) = ([(y - 1, 1), (w1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (-1) * r1
  have q9 : letter (1 - w1) = evalL bb [(1, 4), (-1, 3)] := by
    rw [f9, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f10 : (1 - x * y : R) = -([(x*y - 1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring
  have q10 : letter (1 - x * y) = evalL bb [(1, 2)] := by
    rw [f10, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f11 : (1 - (1 - x * y) : R) = ([(x, 1), (y, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring
  have q11 : letter (1 - (1 - x * y)) = evalL bb [(1, 0), (1, 3)] := by
    rw [f11, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f12 : (1 - y : R) = -([(y - 1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring
  have q12 : letter (1 - y) = evalL bb [(1, 4)] := by
    rw [f12, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f13 : (1 - (1 - y) : R) = ([(y, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring
  have q13 : letter (1 - (1 - y)) = evalL bb [(1, 3)] := by
    rw [f13, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f14 : ((1 - y) * w2 : R) = ([(y - 1, 1), (w5, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w5*y - w5) * r2 + (w2*y - w2) * r5
  have q14 : letter ((1 - y) * w2) = evalL bb [(1, 4), (-1, 2)] := by
    rw [f14, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f15 : (1 - ((1 - y) * w2) : R) = ([(x - 1, 1), (y, 1), (w5, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w5*x*y - w5*y - 1) * r2 + (w2*x*y - w2*y) * r5
  have q15 : letter (1 - ((1 - y) * w2)) = evalL bb [(1, 1), (1, 3), (-1, 2)] := by
    rw [f15, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have q16 : letter (x) = evalL bb [(1, 0)] := by simp [evalL, bb]
  have f17 : (1 - x : R) = -([(x - 1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring
  have q17 : letter (1 - x) = evalL bb [(1, 1)] := by
    rw [f17, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f18 : (x * (1 - y) * w2 : R) = ([(x, 1), (y - 1, 1), (w5, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w5*x*y - w5*x) * r2 + (w2*x*y - w2*x) * r5
  have q18 : letter (x * (1 - y) * w2) = evalL bb [(1, 0), (1, 4), (-1, 2)] := by
    rw [f18, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f19 : (1 - (x * (1 - y) * w2) : R) = ([(x - 1, 1), (w5, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w5*x - w5 - 1) * r2 + (w2*x - w2) * r5
  have q19 : letter (1 - (x * (1 - y) * w2)) = evalL bb [(1, 1), (-1, 2)] := by
    rw [f19, letter_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l1, l3, l4, l5, l6, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have n0 : IsUnit (1 - x * y) := by rw [f10]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])).neg
  have m0 : IsUnit (1 - (1 - x * y)) := by rw [f11]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6]))
  have n1 : IsUnit (1 - y) := by rw [f12]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])).neg
  have m1 : IsUnit (1 - (1 - y)) := by rw [f13]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6]))
  have n2 : IsUnit ((1 - y) * w2) := by rw [f14]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6]))
  have m2 : IsUnit (1 - ((1 - y) * w2)) := by rw [f15]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6]))
  have n3 : IsUnit (x) := h0
  have m3 : IsUnit (1 - (x)) := by rw [f17]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6])).neg
  have n4 : IsUnit (x * (1 - y) * w2) := by rw [f18]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6]))
  have m4 : IsUnit (1 - (x * (1 - y) * w2)) := by rw [f19]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, i0, i1, i2, i3, i4, i5, i6]))
  let T : ℕ → ℕ → FLin := fun i j => ([[[], [(-1, 0), (-1, 3)], [], [(-1, 3)], [], []], [[(-1, 0), (-1, 3)], [], [(-1, 0), (-1, 3)], [(1, 1), (-1, 0), (-1, 3)], [(1, 2), (-1, 0), (-1, 3)], [(-1, 0), (-1, 3)]], [[], [(-1, 0), (-1, 3)], [], [(-1, 3)], [], []], [[(-1, 3)], [(1, 1), (-1, 0), (-1, 3)], [(-1, 3)], [], [(1, 4), (-1, 3)], [(-1, 3)]], [[], [(1, 2), (-1, 0), (-1, 3)], [], [(1, 4), (-1, 3)], [], []], [[], [(-1, 0), (-1, 3)], [], [(-1, 3)], [], []]].getD i []).getD j []
  have H : ∀ i j, i ≤ ([0, w0, 0, w1, 1] : List R).length → j ≤ ([0, w0, 0, w1, 1] : List R).length →
      letter (([0, w0, 0, w1, 1] : List R).getD i 0 - ([0, w0, 0, w1, 1] : List R).getD j 0) = evalL bb (T i j) := by
    intro i j hi hj
    simp only [List.length_cons, List.length_nil] at hi hj
    interval_cases i <;> interval_cases j <;>
      simp only [T, List.getD_cons_succ, List.getD_cons_zero, List.getD_nil] <;>
      first | exact q0 | exact q1 | exact q2 | exact q3 | exact q4 | exact q5 | exact q6 | exact q7 | exact q8 | exact q9 | exact q10 | exact q11 | exact q12 | exact q13 | exact q14 | exact q15 | exact q16 | exact q17 | exact q18 | exact q19 | simp [evalL]
  have e0 := Li_three_eq_evalS bb n0 m0 q11 q10
  have e1 := Li_three_eq_evalS bb n1 m1 q13 q12
  have e2 := Li_three_eq_evalS bb n2 m2 q15 q14
  have e3 := Li_three_eq_evalS bb n3 m3 q17 q16
  have e4 := Li_three_eq_evalS bb n4 m4 q19 q18
  unfold ModProducts
  apply mem_of_zsmul_mem (n := 2) (by norm_num)
  rw [gsym_eq_evalS bb _ T H, e0, e1, e2, e3, e4]
  have hc := evalS_certF_mem bb [(2, [4], [1, 0]), (2, [3, 4], [2]), (1, [2], [2, 0]), (-2, [2], [1, 0]), (1, [2], [0, 2])] (by decide)
  have hz := evalS_eq_zero_of_zcheck bb 3 5 16
    (fsmul (-1) (certF [(2, [4], [1, 0]), (2, [3, 4], [2]), (1, [2], [2, 0]), (-2, [2], [1, 0]), (1, [2], [0, 2])]) ++ fsmul 2 (gsymF T 5) ++ fsmul (-2) (li3F [(1, 0), (1, 3)] [(1, 2)]) ++ fsmul (-2) (li3F [(1, 3)] [(1, 4)]) ++ fsmul (2) (li3F [(1, 1), (1, 3), (-1, 2)] [(1, 4), (-1, 2)]) ++ fsmul (2) (li3F [(1, 1)] [(1, 0)]) ++ fsmul (-2) (li3F [(1, 1), (-1, 2)] [(1, 0), (1, 4), (-1, 2)])) (by decide +kernel)
  simp only [evalS_append, evalS_fsmul] at hz
  convert hc using 1
  simp only [List.length_cons, List.length_nil, Nat.reduceAdd]
  rw [← sub_eq_zero, ← hz]
  abel

/-- **Gangl, Proposition 1(a)** holds. -/
theorem prop1a : Prop1a := by
  have h0 : IsUnit (var (0 : Fin 2)) := isUnit_iff_ne_zero.2 (by
    have := var_ne 2 (MvPolynomial.X 0) (fun _ => 2) (by norm_num); simpa [var] using this)
  have h1 : IsUnit (var (0 : Fin 2) - 1) := isUnit_iff_ne_zero.2 (by
    have := var_ne 2 (MvPolynomial.X 0 - 1) (fun _ => 2) (by norm_num); simpa [var] using this)
  have h2 : IsUnit (var (0 : Fin 2) * var 1 - 1) := isUnit_iff_ne_zero.2 (by
    have := var_ne 2 (MvPolynomial.X 0 * MvPolynomial.X 1 - 1) (fun _ => 2) (by norm_num); simpa [var] using this)
  have h3 : IsUnit (var (1 : Fin 2)) := isUnit_iff_ne_zero.2 (by
    have := var_ne 2 (MvPolynomial.X 1) (fun _ => 2) (by norm_num); simpa [var] using this)
  have h4 : IsUnit (var (1 : Fin 2) - 1) := isUnit_iff_ne_zero.2 (by
    have := var_ne 2 (MvPolynomial.X 1 - 1) (fun _ => 2) (by norm_num); simpa [var] using this)
  have := prop1a_of _ _ h0 h1 h2 h3 h4
  simp only [Ring.inverse_eq_inv'] at this
  unfold Prop1a
  simpa only [div_eq_mul_inv] using this

set_option maxHeartbeats 1000000 in
/-- Proposition 1(b), corrected, over any commutative ring, for `x, y, z` with the base letters
units. -/
theorem prop1b_of {R : Type*} [CommRing R] [DecidablePred (IsUnit : R → Prop)] (x y z : R)
    (h0 : IsUnit (x)) (h1 : IsUnit (x - 1)) (h2 : IsUnit (x*y - 1)) (h3 : IsUnit (x*y*z - 1)) (h4 : IsUnit (y)) (h5 : IsUnit (y - 1)) (h6 : IsUnit (y*z - 1)) (h7 : IsUnit (z)) (h8 : IsUnit (z - 1)) :
    gsym [0, Ring.inverse (x * y * z), Ring.inverse (x * y), Ring.inverse (x), 1] ≐
      Li 3 ((1 - x * y * z) * Ring.inverse (1 - z)) + Li 3 (-((1 - x) * y * Ring.inverse (1 - y))) - Li 3 (y * z) - Li 3 (-((1 - x) * y * (1 - z) * Ring.inverse ((1 - y) * (1 - x * y * z)))) + Li 3 ((1 - x) * y * z * Ring.inverse (1 - x * y * z)) - Li 3 (Ring.inverse (1 - z)) - Li 3 (y * Ring.inverse (y - 1)) + Li 3 (y * (1 - z) * Ring.inverse (y - 1)) := by
  have u0 : IsUnit (x * y * z) := by
    rw [show (x * y * z) = ([(x, 1), (y, 1), (z, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod by simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring]
    exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8]))
  have r0 : (x * y * z) * Ring.inverse (x * y * z) = 1 := Ring.mul_inverse_cancel _ u0
  have i0 : IsUnit (Ring.inverse (x * y * z)) := isUnit_ringInverse.2 u0
  have u1 : IsUnit (x * y) := by
    rw [show (x * y) = ([(x, 1), (y, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod by simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring]
    exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8]))
  have r1 : (x * y) * Ring.inverse (x * y) = 1 := Ring.mul_inverse_cancel _ u1
  have i1 : IsUnit (Ring.inverse (x * y)) := isUnit_ringInverse.2 u1
  have u2 : IsUnit (x) := h0
  have r2 : (x) * Ring.inverse (x) = 1 := Ring.mul_inverse_cancel _ u2
  have i2 : IsUnit (Ring.inverse (x)) := isUnit_ringInverse.2 u2
  have l2 : letter (Ring.inverse (x)) = -letter (x) := letter_inv_of_mul r2
  have u3 : IsUnit (1 - z) := by
    rw [show (1 - z) = -([(z - 1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod by simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring]
    exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])).neg
  have r3 : (1 - z) * Ring.inverse (1 - z) = 1 := Ring.mul_inverse_cancel _ u3
  have i3 : IsUnit (Ring.inverse (1 - z)) := isUnit_ringInverse.2 u3
  have u4 : IsUnit (1 - y) := by
    rw [show (1 - y) = -([(y - 1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod by simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring]
    exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])).neg
  have r4 : (1 - y) * Ring.inverse (1 - y) = 1 := Ring.mul_inverse_cancel _ u4
  have i4 : IsUnit (Ring.inverse (1 - y)) := isUnit_ringInverse.2 u4
  have u5 : IsUnit ((1 - y) * (1 - x * y * z)) := by
    rw [show ((1 - y) * (1 - x * y * z)) = ([(y - 1, 1), (x*y*z - 1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod by simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring]
    exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8]))
  have r5 : ((1 - y) * (1 - x * y * z)) * Ring.inverse ((1 - y) * (1 - x * y * z)) = 1 := Ring.mul_inverse_cancel _ u5
  have i5 : IsUnit (Ring.inverse ((1 - y) * (1 - x * y * z))) := isUnit_ringInverse.2 u5
  have u6 : IsUnit (1 - x * y * z) := by
    rw [show (1 - x * y * z) = -([(x*y*z - 1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod by simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring]
    exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])).neg
  have r6 : (1 - x * y * z) * Ring.inverse (1 - x * y * z) = 1 := Ring.mul_inverse_cancel _ u6
  have i6 : IsUnit (Ring.inverse (1 - x * y * z)) := isUnit_ringInverse.2 u6
  have u7 : IsUnit (y - 1) := h5
  have r7 : (y - 1) * Ring.inverse (y - 1) = 1 := Ring.mul_inverse_cancel _ u7
  have i7 : IsUnit (Ring.inverse (y - 1)) := isUnit_ringInverse.2 u7
  have l7 : letter (Ring.inverse (y - 1)) = -letter (y - 1) := letter_inv_of_mul r7
  have u8 : IsUnit (x - 1) := h1
  have r8 : (x - 1) * Ring.inverse (x - 1) = 1 := Ring.mul_inverse_cancel _ u8
  have i8 : IsUnit (Ring.inverse (x - 1)) := isUnit_ringInverse.2 u8
  have l8 : letter (Ring.inverse (x - 1)) = -letter (x - 1) := letter_inv_of_mul r8
  have u9 : IsUnit (x*y - 1) := h2
  have r9 : (x*y - 1) * Ring.inverse (x*y - 1) = 1 := Ring.mul_inverse_cancel _ u9
  have i9 : IsUnit (Ring.inverse (x*y - 1)) := isUnit_ringInverse.2 u9
  have l9 : letter (Ring.inverse (x*y - 1)) = -letter (x*y - 1) := letter_inv_of_mul r9
  have u10 : IsUnit (x*y*z - 1) := h3
  have r10 : (x*y*z - 1) * Ring.inverse (x*y*z - 1) = 1 := Ring.mul_inverse_cancel _ u10
  have i10 : IsUnit (Ring.inverse (x*y*z - 1)) := isUnit_ringInverse.2 u10
  have l10 : letter (Ring.inverse (x*y*z - 1)) = -letter (x*y*z - 1) := letter_inv_of_mul r10
  have u11 : IsUnit (y) := h4
  have r11 : (y) * Ring.inverse (y) = 1 := Ring.mul_inverse_cancel _ u11
  have i11 : IsUnit (Ring.inverse (y)) := isUnit_ringInverse.2 u11
  have l11 : letter (Ring.inverse (y)) = -letter (y) := letter_inv_of_mul r11
  have u12 : IsUnit (y*z - 1) := h6
  have r12 : (y*z - 1) * Ring.inverse (y*z - 1) = 1 := Ring.mul_inverse_cancel _ u12
  have i12 : IsUnit (Ring.inverse (y*z - 1)) := isUnit_ringInverse.2 u12
  have l12 : letter (Ring.inverse (y*z - 1)) = -letter (y*z - 1) := letter_inv_of_mul r12
  have u13 : IsUnit (z) := h7
  have r13 : (z) * Ring.inverse (z) = 1 := Ring.mul_inverse_cancel _ u13
  have i13 : IsUnit (Ring.inverse (z)) := isUnit_ringInverse.2 u13
  have l13 : letter (Ring.inverse (z)) = -letter (z) := letter_inv_of_mul r13
  have u14 : IsUnit (z - 1) := h8
  have r14 : (z - 1) * Ring.inverse (z - 1) = 1 := Ring.mul_inverse_cancel _ u14
  have i14 : IsUnit (Ring.inverse (z - 1)) := isUnit_ringInverse.2 u14
  have l14 : letter (Ring.inverse (z - 1)) = -letter (z - 1) := letter_inv_of_mul r14
  generalize Ring.inverse ((1 - y) * (1 - x * y * z)) = w5 at r5 i5 ⊢
  generalize Ring.inverse (1 - x * y * z) = w6 at r6 i6 ⊢
  generalize Ring.inverse (x * y * z) = w0 at r0 i0 ⊢
  generalize Ring.inverse (x*y*z - 1) = w10 at r10 i10 l10 ⊢
  generalize Ring.inverse (x*y - 1) = w9 at r9 i9 l9 ⊢
  generalize Ring.inverse (y*z - 1) = w12 at r12 i12 l12 ⊢
  generalize Ring.inverse (x * y) = w1 at r1 i1 ⊢
  generalize Ring.inverse (1 - z) = w3 at r3 i3 ⊢
  generalize Ring.inverse (1 - y) = w4 at r4 i4 ⊢
  generalize Ring.inverse (y - 1) = w7 at r7 i7 l7 ⊢
  generalize Ring.inverse (x - 1) = w8 at r8 i8 l8 ⊢
  generalize Ring.inverse (z - 1) = w14 at r14 i14 l14 ⊢
  generalize Ring.inverse (x) = w2 at r2 i2 l2 ⊢
  generalize Ring.inverse (y) = w11 at r11 i11 l11 ⊢
  generalize Ring.inverse (z) = w13 at r13 i13 l13 ⊢
  let bb : ℕ → Letters R := fun i => letter ([x, x - 1, x*y - 1, x*y*z - 1, y, y - 1, y*z - 1, z, z - 1].getD i 0)
  have f0 : (0 - w0 : R) = -([(w2, 1), (w11, 1), (w13, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (-w11*w13*w2) * r0 + (w0) * r2 + (w0*w2*x) * r11 + (w0*w11*w2*x*y) * r13
  have q0 : letter (0 - w0) = evalL bb [(-1, 0), (-1, 4), (-1, 7)] := by
    rw [f0, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f1 : (0 - w1 : R) = -([(w2, 1), (w11, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (-w11*w2) * r1 + (w1) * r2 + (w1*w2*x) * r11
  have q1 : letter (0 - w1) = evalL bb [(-1, 0), (-1, 4)] := by
    rw [f1, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f2 : (0 - w2 : R) = -([(w2, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring
  have q2 : letter (0 - w2) = evalL bb [(-1, 0)] := by
    rw [f2, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f3 : (w0 - 0 : R) = ([(w2, 1), (w11, 1), (w13, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w11*w13*w2) * r0 + (-w0) * r2 + (-w0*w2*x) * r11 + (-w0*w11*w2*x*y) * r13
  have q3 : letter (w0 - 0) = evalL bb [(-1, 0), (-1, 4), (-1, 7)] := by
    rw [f3, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f4 : (w0 - w1 : R) = -([(z - 1, 1), (w2, 1), (w11, 1), (w13, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w1 - w11*w13*w2*z + w11*w13*w2) * r0 + (-w0*w11*w13*w2*x*y*z^2 + w0*w11*w13*w2*x*y*z - w0) * r1 + (w0*w1*x*y*z - w0*w1*x*y) * r2 + (w0*w1*w2*x^2*y*z - w0*w1*w2*x^2*y) * r11 + (w0*w1*w11*w2*x^2*y^2*z - w0*w1*w11*w2*x^2*y^2) * r13
  have q4 : letter (w0 - w1) = evalL bb [(1, 8), (-1, 0), (-1, 4), (-1, 7)] := by
    rw [f4, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f5 : (w0 - w2 : R) = -([(y*z - 1, 1), (w2, 1), (w11, 1), (w13, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (-w11*w13*w2*y*z + w11*w13*w2 + w2) * r0 + (-w0) * r2 + (w0*w2*x*y*z - w0*w2*x) * r11 + (w0*w11*w2*x*y^2*z - w0*w11*w2*x*y) * r13
  have q5 : letter (w0 - w2) = evalL bb [(1, 6), (-1, 0), (-1, 4), (-1, 7)] := by
    rw [f5, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f6 : (w0 - 1 : R) = -([(x*y*z - 1, 1), (w2, 1), (w11, 1), (w13, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (-w11*w13*w2*x*y*z + w11*w13*w2 + 1) * r0 + (w0*x*y*z - w0) * r2 + (w0*w2*x^2*y*z - w0*w2*x) * r11 + (w0*w11*w2*x^2*y^2*z - w0*w11*w2*x*y) * r13
  have q6 : letter (w0 - 1) = evalL bb [(1, 3), (-1, 0), (-1, 4), (-1, 7)] := by
    rw [f6, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f7 : (w1 - 0 : R) = ([(w2, 1), (w11, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w11*w2) * r1 + (-w1) * r2 + (-w1*w2*x) * r11
  have q7 : letter (w1 - 0) = evalL bb [(-1, 0), (-1, 4)] := by
    rw [f7, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f8 : (w1 - w0 : R) = ([(z - 1, 1), (w2, 1), (w11, 1), (w13, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (-w1 + w11*w13*w2*z - w11*w13*w2) * r0 + (w0*w11*w13*w2*x*y*z^2 - w0*w11*w13*w2*x*y*z + w0) * r1 + (-w0*w1*x*y*z + w0*w1*x*y) * r2 + (-w0*w1*w2*x^2*y*z + w0*w1*w2*x^2*y) * r11 + (-w0*w1*w11*w2*x^2*y^2*z + w0*w1*w11*w2*x^2*y^2) * r13
  have q8 : letter (w1 - w0) = evalL bb [(1, 8), (-1, 0), (-1, 4), (-1, 7)] := by
    rw [f8, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f9 : (w1 - w2 : R) = -([(y - 1, 1), (w2, 1), (w11, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (-w11*w2*y + w11*w2 + w2) * r1 + (-w1) * r2 + (w1*w2*x*y - w1*w2*x) * r11
  have q9 : letter (w1 - w2) = evalL bb [(1, 5), (-1, 0), (-1, 4)] := by
    rw [f9, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f10 : (w1 - 1 : R) = -([(x*y - 1, 1), (w2, 1), (w11, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (-w11*w2*x*y + w11*w2 + 1) * r1 + (w1*x*y - w1) * r2 + (w1*w2*x^2*y - w1*w2*x) * r11
  have q10 : letter (w1 - 1) = evalL bb [(1, 2), (-1, 0), (-1, 4)] := by
    rw [f10, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f11 : (w2 - 0 : R) = ([(w2, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring
  have q11 : letter (w2 - 0) = evalL bb [(-1, 0)] := by
    rw [f11, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f12 : (w2 - w0 : R) = ([(y*z - 1, 1), (w2, 1), (w11, 1), (w13, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w11*w13*w2*y*z - w11*w13*w2 - w2) * r0 + (w0) * r2 + (-w0*w2*x*y*z + w0*w2*x) * r11 + (-w0*w11*w2*x*y^2*z + w0*w11*w2*x*y) * r13
  have q12 : letter (w2 - w0) = evalL bb [(1, 6), (-1, 0), (-1, 4), (-1, 7)] := by
    rw [f12, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f13 : (w2 - w1 : R) = ([(y - 1, 1), (w2, 1), (w11, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w11*w2*y - w11*w2 - w2) * r1 + (w1) * r2 + (-w1*w2*x*y + w1*w2*x) * r11
  have q13 : letter (w2 - w1) = evalL bb [(1, 5), (-1, 0), (-1, 4)] := by
    rw [f13, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f14 : (w2 - 1 : R) = -([(x - 1, 1), (w2, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (1) * r2
  have q14 : letter (w2 - 1) = evalL bb [(1, 1), (-1, 0)] := by
    rw [f14, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f15 : (1 - w0 : R) = ([(x*y*z - 1, 1), (w2, 1), (w11, 1), (w13, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w11*w13*w2*x*y*z - w11*w13*w2 - 1) * r0 + (-w0*x*y*z + w0) * r2 + (-w0*w2*x^2*y*z + w0*w2*x) * r11 + (-w0*w11*w2*x^2*y^2*z + w0*w11*w2*x*y) * r13
  have q15 : letter (1 - w0) = evalL bb [(1, 3), (-1, 0), (-1, 4), (-1, 7)] := by
    rw [f15, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f16 : (1 - w1 : R) = ([(x*y - 1, 1), (w2, 1), (w11, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w11*w2*x*y - w11*w2 - 1) * r1 + (-w1*x*y + w1) * r2 + (-w1*w2*x^2*y + w1*w2*x) * r11
  have q16 : letter (1 - w1) = evalL bb [(1, 2), (-1, 0), (-1, 4)] := by
    rw [f16, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f17 : (1 - w2 : R) = ([(x - 1, 1), (w2, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (-1) * r2
  have q17 : letter (1 - w2) = evalL bb [(1, 1), (-1, 0)] := by
    rw [f17, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f18 : ((1 - x * y * z) * w3 : R) = ([(x*y*z - 1, 1), (w14, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w14*x*y*z - w14) * r3 + (w3*x*y*z - w3) * r14
  have q18 : letter ((1 - x * y * z) * w3) = evalL bb [(1, 3), (-1, 8)] := by
    rw [f18, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f19 : (1 - ((1 - x * y * z) * w3) : R) = -([(x*y - 1, 1), (z, 1), (w14, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (-w14*x*y*z + w14*z - 1) * r3 + (-w3*x*y*z + w3*z) * r14
  have q19 : letter (1 - ((1 - x * y * z) * w3)) = evalL bb [(1, 2), (1, 7), (-1, 8)] := by
    rw [f19, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f20 : (-((1 - x) * y * w4) : R) = -([(x - 1, 1), (y, 1), (w7, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (-w7*x*y + w7*y) * r4 + (-w4*x*y + w4*y) * r7
  have q20 : letter (-((1 - x) * y * w4)) = evalL bb [(1, 1), (1, 4), (-1, 5)] := by
    rw [f20, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f21 : (1 - (-((1 - x) * y * w4)) : R) = ([(x*y - 1, 1), (w7, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w7*x*y - w7 - 1) * r4 + (w4*x*y - w4) * r7
  have q21 : letter (1 - (-((1 - x) * y * w4))) = evalL bb [(1, 2), (-1, 5)] := by
    rw [f21, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f22 : (y * z : R) = ([(y, 1), (z, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring
  have q22 : letter (y * z) = evalL bb [(1, 4), (1, 7)] := by
    rw [f22, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f23 : (1 - (y * z) : R) = -([(y*z - 1, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring
  have q23 : letter (1 - (y * z)) = evalL bb [(1, 6)] := by
    rw [f23, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f24 : (-((1 - x) * y * (1 - z) * w5) : R) = -([(x - 1, 1), (y, 1), (z - 1, 1), (w7, 1), (w10, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (-w10*w7*x*y*z + w10*w7*x*y + w10*w7*y*z - w10*w7*y) * r5 + (w5*x*y*z - w5*x*y - w5*y*z + w5*y) * r7 + (w5*w7*x*y^2*z - w5*w7*x*y^2 - w5*w7*x*y*z + w5*w7*x*y - w5*w7*y^2*z + w5*w7*y^2 + w5*w7*y*z - w5*w7*y) * r10
  have q24 : letter (-((1 - x) * y * (1 - z) * w5)) = evalL bb [(1, 1), (1, 4), (1, 8), (-1, 5), (-1, 3)] := by
    rw [f24, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f25 : (1 - (-((1 - x) * y * (1 - z) * w5)) : R) = ([(x*y - 1, 1), (y*z - 1, 1), (w7, 1), (w10, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w10*w7*x*y^2*z - w10*w7*x*y - w10*w7*y*z + w10*w7 - 1) * r5 + (-w5*x*y^2*z + w5*x*y + w5*y*z - w5) * r7 + (-w5*w7*x*y^3*z + w5*w7*x*y^2*z + w5*w7*x*y^2 - w5*w7*x*y + w5*w7*y^2*z - w5*w7*y*z - w5*w7*y + w5*w7) * r10
  have q25 : letter (1 - (-((1 - x) * y * (1 - z) * w5))) = evalL bb [(1, 2), (1, 6), (-1, 5), (-1, 3)] := by
    rw [f25, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f26 : ((1 - x) * y * z * w6 : R) = ([(x - 1, 1), (y, 1), (z, 1), (w10, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w10*x*y*z - w10*y*z) * r6 + (w6*x*y*z - w6*y*z) * r10
  have q26 : letter ((1 - x) * y * z * w6) = evalL bb [(1, 1), (1, 4), (1, 7), (-1, 3)] := by
    rw [f26, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f27 : (1 - ((1 - x) * y * z * w6) : R) = ([(y*z - 1, 1), (w10, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w10*y*z - w10 - 1) * r6 + (w6*y*z - w6) * r10
  have q27 : letter (1 - ((1 - x) * y * z * w6)) = evalL bb [(1, 6), (-1, 3)] := by
    rw [f27, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f28 : (w3 : R) = -([(w14, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (-w14) * r3 + (-w3) * r14
  have q28 : letter (w3) = evalL bb [(-1, 8)] := by
    rw [f28, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f29 : (1 - w3 : R) = ([(z, 1), (w14, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (w14*z - 1) * r3 + (w3*z) * r14
  have q29 : letter (1 - w3) = evalL bb [(1, 7), (-1, 8)] := by
    rw [f29, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f30 : (y * w7 : R) = ([(y, 1), (w7, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring
  have q30 : letter (y * w7) = evalL bb [(1, 4), (-1, 5)] := by
    rw [f30, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f31 : (1 - (y * w7) : R) = -([(w7, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (-1) * r7
  have q31 : letter (1 - (y * w7)) = evalL bb [(-1, 5)] := by
    rw [f31, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f32 : (y * (1 - z) * w7 : R) = -([(y, 1), (z - 1, 1), (w7, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; ring
  have q32 : letter (y * (1 - z) * w7) = evalL bb [(1, 4), (1, 8), (-1, 5)] := by
    rw [f32, letter_neg, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have f33 : (1 - (y * (1 - z) * w7) : R) = ([(y*z - 1, 1), (w7, 1)].map fun p : R × ℕ => p.1 ^ p.2).prod := by
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]; linear_combination (-1) * r7
  have q33 : letter (1 - (y * (1 - z) * w7)) = evalL bb [(1, 6), (-1, 5)] := by
    rw [f33, letter_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l2, l7, l8, l9, l10, l11, l12, l13, l14, evalL, bb, List.getD_cons_succ, List.getD_cons_zero]
    abel
  have n0 : IsUnit ((1 - x * y * z) * w3) := by rw [f18]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14]))
  have m0 : IsUnit (1 - ((1 - x * y * z) * w3)) := by rw [f19]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])).neg
  have n1 : IsUnit (-((1 - x) * y * w4)) := by rw [f20]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])).neg
  have m1 : IsUnit (1 - (-((1 - x) * y * w4))) := by rw [f21]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14]))
  have n2 : IsUnit (y * z) := by rw [f22]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14]))
  have m2 : IsUnit (1 - (y * z)) := by rw [f23]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])).neg
  have n3 : IsUnit (-((1 - x) * y * (1 - z) * w5)) := by rw [f24]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])).neg
  have m3 : IsUnit (1 - (-((1 - x) * y * (1 - z) * w5))) := by rw [f25]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14]))
  have n4 : IsUnit ((1 - x) * y * z * w6) := by rw [f26]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14]))
  have m4 : IsUnit (1 - ((1 - x) * y * z * w6)) := by rw [f27]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14]))
  have n5 : IsUnit (w3) := by rw [f28]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])).neg
  have m5 : IsUnit (1 - (w3)) := by rw [f29]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14]))
  have n6 : IsUnit (y * w7) := by rw [f30]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14]))
  have m6 : IsUnit (1 - (y * w7)) := by rw [f31]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])).neg
  have n7 : IsUnit (y * (1 - z) * w7) := by rw [f32]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14])).neg
  have m7 : IsUnit (1 - (y * (1 - z) * w7)) := by rw [f33]; exact (isUnit_prodN _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8, i0, i1, i2, i3, i4, i5, i6, i7, i8, i9, i10, i11, i12, i13, i14]))
  let T : ℕ → ℕ → FLin := fun i j => ([[[], [(-1, 0), (-1, 4), (-1, 7)], [(-1, 0), (-1, 4)], [(-1, 0)], [], []], [[(-1, 0), (-1, 4), (-1, 7)], [], [(1, 8), (-1, 0), (-1, 4), (-1, 7)], [(1, 6), (-1, 0), (-1, 4), (-1, 7)], [(1, 3), (-1, 0), (-1, 4), (-1, 7)], [(-1, 0), (-1, 4), (-1, 7)]], [[(-1, 0), (-1, 4)], [(1, 8), (-1, 0), (-1, 4), (-1, 7)], [], [(1, 5), (-1, 0), (-1, 4)], [(1, 2), (-1, 0), (-1, 4)], [(-1, 0), (-1, 4)]], [[(-1, 0)], [(1, 6), (-1, 0), (-1, 4), (-1, 7)], [(1, 5), (-1, 0), (-1, 4)], [], [(1, 1), (-1, 0)], [(-1, 0)]], [[], [(1, 3), (-1, 0), (-1, 4), (-1, 7)], [(1, 2), (-1, 0), (-1, 4)], [(1, 1), (-1, 0)], [], []], [[], [(-1, 0), (-1, 4), (-1, 7)], [(-1, 0), (-1, 4)], [(-1, 0)], [], []]].getD i []).getD j []
  have H : ∀ i j, i ≤ ([0, w0, w1, w2, 1] : List R).length → j ≤ ([0, w0, w1, w2, 1] : List R).length →
      letter (([0, w0, w1, w2, 1] : List R).getD i 0 - ([0, w0, w1, w2, 1] : List R).getD j 0) = evalL bb (T i j) := by
    intro i j hi hj
    simp only [List.length_cons, List.length_nil] at hi hj
    interval_cases i <;> interval_cases j <;>
      simp only [T, List.getD_cons_succ, List.getD_cons_zero, List.getD_nil] <;>
      first | exact q0 | exact q1 | exact q2 | exact q3 | exact q4 | exact q5 | exact q6 | exact q7 | exact q8 | exact q9 | exact q10 | exact q11 | exact q12 | exact q13 | exact q14 | exact q15 | exact q16 | exact q17 | exact q18 | exact q19 | exact q20 | exact q21 | exact q22 | exact q23 | exact q24 | exact q25 | exact q26 | exact q27 | exact q28 | exact q29 | exact q30 | exact q31 | exact q32 | exact q33 | simp [evalL]
  have e0 := Li_three_eq_evalS bb n0 m0 q19 q18
  have e1 := Li_three_eq_evalS bb n1 m1 q21 q20
  have e2 := Li_three_eq_evalS bb n2 m2 q23 q22
  have e3 := Li_three_eq_evalS bb n3 m3 q25 q24
  have e4 := Li_three_eq_evalS bb n4 m4 q27 q26
  have e5 := Li_three_eq_evalS bb n5 m5 q29 q28
  have e6 := Li_three_eq_evalS bb n6 m6 q31 q30
  have e7 := Li_three_eq_evalS bb n7 m7 q33 q32
  unfold ModProducts
  apply mem_of_zsmul_mem (n := 2) (by norm_num)
  rw [gsym_eq_evalS bb _ T H, e0, e1, e2, e3, e4, e5, e6, e7]
  have hc := evalS_certF_mem bb [(1, [8], [8, 3]), (1, [8], [3, 8]), (-2, [8], [3, 3]), (-2, [7, 8], [3]), (2, [7], [3, 3]), (2, [6, 8], [3]), (-2, [6, 8], [1]), (-2, [6, 7], [3]), (2, [6, 7], [1]), (-2, [6], [5, 3]), (2, [6], [5, 1]), (-2, [6], [3, 5]), (2, [6], [1, 5]), (-2, [5, 8], [3]), (2, [5, 8], [1]), (2, [5, 6], [3]), (-2, [5, 6], [1]), (1, [5], [5, 3]), (-2, [5], [4, 3]), (1, [5], [3, 5]), (-2, [5], [3, 4]), (2, [5], [3, 3]), (-2, [5], [3, 1]), (-2, [5], [1, 3]), (2, [4, 5], [3]), (-2, [3], [2, 5]), (2, [3], [2, 4]), (2, [3], [2, 1]), (2, [3], [1, 5])] (by decide)
  have hz := evalS_eq_zero_of_zcheck bb 3 9 17
    (fsmul (-1) (certF [(1, [8], [8, 3]), (1, [8], [3, 8]), (-2, [8], [3, 3]), (-2, [7, 8], [3]), (2, [7], [3, 3]), (2, [6, 8], [3]), (-2, [6, 8], [1]), (-2, [6, 7], [3]), (2, [6, 7], [1]), (-2, [6], [5, 3]), (2, [6], [5, 1]), (-2, [6], [3, 5]), (2, [6], [1, 5]), (-2, [5, 8], [3]), (2, [5, 8], [1]), (2, [5, 6], [3]), (-2, [5, 6], [1]), (1, [5], [5, 3]), (-2, [5], [4, 3]), (1, [5], [3, 5]), (-2, [5], [3, 4]), (2, [5], [3, 3]), (-2, [5], [3, 1]), (-2, [5], [1, 3]), (2, [4, 5], [3]), (-2, [3], [2, 5]), (2, [3], [2, 4]), (2, [3], [2, 1]), (2, [3], [1, 5])]) ++ fsmul 2 (gsymF T 5) ++ fsmul (-2) (li3F [(1, 2), (1, 7), (-1, 8)] [(1, 3), (-1, 8)]) ++ fsmul (-2) (li3F [(1, 2), (-1, 5)] [(1, 1), (1, 4), (-1, 5)]) ++ fsmul (2) (li3F [(1, 6)] [(1, 4), (1, 7)]) ++ fsmul (2) (li3F [(1, 2), (1, 6), (-1, 5), (-1, 3)] [(1, 1), (1, 4), (1, 8), (-1, 5), (-1, 3)]) ++ fsmul (-2) (li3F [(1, 6), (-1, 3)] [(1, 1), (1, 4), (1, 7), (-1, 3)]) ++ fsmul (2) (li3F [(1, 7), (-1, 8)] [(-1, 8)]) ++ fsmul (2) (li3F [(-1, 5)] [(1, 4), (-1, 5)]) ++ fsmul (-2) (li3F [(1, 6), (-1, 5)] [(1, 4), (1, 8), (-1, 5)])) (by decide +kernel)
  simp only [evalS_append, evalS_fsmul] at hz
  convert hc using 1
  simp only [List.length_cons, List.length_nil, Nat.reduceAdd]
  rw [← sub_eq_zero, ← hz]
  abel

/-- **Gangl, Proposition 1(b)**, corrected, holds. -/
theorem prop1b : Prop1b := by
  have h0 : IsUnit (var (0 : Fin 3)) := isUnit_iff_ne_zero.2 (by
    have := var_ne 3 (MvPolynomial.X 0) (fun _ => 2) (by norm_num); simpa [var] using this)
  have h1 : IsUnit (var (0 : Fin 3) - 1) := isUnit_iff_ne_zero.2 (by
    have := var_ne 3 (MvPolynomial.X 0 - 1) (fun _ => 2) (by norm_num); simpa [var] using this)
  have h2 : IsUnit (var (0 : Fin 3) * var 1 - 1) := isUnit_iff_ne_zero.2 (by
    have := var_ne 3 (MvPolynomial.X 0 * MvPolynomial.X 1 - 1) (fun _ => 2) (by norm_num); simpa [var] using this)
  have h3 : IsUnit (var (0 : Fin 3) * var 1 * var 2 - 1) := isUnit_iff_ne_zero.2 (by
    have := var_ne 3 (MvPolynomial.X 0 * MvPolynomial.X 1 * MvPolynomial.X 2 - 1) (fun _ => 2) (by norm_num); simpa [var] using this)
  have h4 : IsUnit (var (1 : Fin 3)) := isUnit_iff_ne_zero.2 (by
    have := var_ne 3 (MvPolynomial.X 1) (fun _ => 2) (by norm_num); simpa [var] using this)
  have h5 : IsUnit (var (1 : Fin 3) - 1) := isUnit_iff_ne_zero.2 (by
    have := var_ne 3 (MvPolynomial.X 1 - 1) (fun _ => 2) (by norm_num); simpa [var] using this)
  have h6 : IsUnit (var (1 : Fin 3) * var 2 - 1) := isUnit_iff_ne_zero.2 (by
    have := var_ne 3 (MvPolynomial.X 1 * MvPolynomial.X 2 - 1) (fun _ => 2) (by norm_num); simpa [var] using this)
  have h7 : IsUnit (var (2 : Fin 3)) := isUnit_iff_ne_zero.2 (by
    have := var_ne 3 (MvPolynomial.X 2) (fun _ => 2) (by norm_num); simpa [var] using this)
  have h8 : IsUnit (var (2 : Fin 3) - 1) := isUnit_iff_ne_zero.2 (by
    have := var_ne 3 (MvPolynomial.X 2 - 1) (fun _ => 2) (by norm_num); simpa [var] using this)
  have := prop1b_of _ _ _ h0 h1 h2 h3 h4 h5 h6 h7 h8
  simp only [Ring.inverse_eq_inv'] at this
  unfold Prop1b
  simpa only [div_eq_mul_inv, one_mul] using this

/-- **Gangl, Proposition 1**, with part (b) corrected, holds.
Cited result: arxiv-1609.05557v1#proposition:1 (corrected: part (b) holds for
`I_{1,1,1} = -Li_{1,1,1}` and with `Li₃(y/(y - 1))`; the printed form fails) -/
theorem prop1 : Prop1 := ⟨prop1a, prop1b⟩

/-- The five arguments of the five-term combination `V₀(x, y)`. -/
noncomputable def V0 (x y : F 3) : List (F 3) :=
  [x, y, (1 - x) / (1 - x * y), 1 - x * y, (1 - y) / (1 - x * y)]

/-- **Gangl, Theorem 17**: Goncharov's conjecture holds for `V₀`. There is a combination of at most `122`
values of `Li₄` with the symbol of `I_{3,1}(V₀(x, y), z)` modulo products.
Cited result: arxiv-1609.05557v1#theorem:17 -/
def Thm17 : Prop :=
  let x := var (0 : Fin 3); let y := var (1 : Fin 3); let z := var (2 : Fin 3)
  ∃ S : List (ℚ × F 3), S.length ≤ 122 ∧
    (S.map fun t => t.1 • Li 4 t.2).sum ≐ ((V0 x y).map fun v => I31 v z).sum

end MathlibExt.Polylog.Gangl
