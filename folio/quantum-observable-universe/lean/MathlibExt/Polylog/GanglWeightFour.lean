/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Polylog.GoncharovSymbol
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.FieldSimp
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

Proposition 1 is proved here (`prop1`), over any field first (`prop1a_of`, `prop1b_of`): each
letter is rewritten as a combination of the base letters, and the difference of the two sides is
exhibited as an explicit combination of shuffles, found by linear algebra.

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

/-- Proposition 1(a) over any field, for `x, y` away from the poles of the letters. -/
theorem prop1a_of {K : Type*} [Field K] [DecidableEq K] (x y : K) (hx : x ≠ 0) (hy : y ≠ 0)
    (h1x : 1 - x ≠ 0) (h1y : 1 - y ≠ 0) (h1xy : 1 - x * y ≠ 0) :
    gsym [0, (x * y)⁻¹, 0, y⁻¹, 1] ≐
      Li 3 (1 - x * y) + Li 3 (1 - y) - Li 3 ((1 - y) / (1 - x * y)) - Li 3 x +
        Li 3 (x * (1 - y) / (1 - x * y)) := by
  have lxy : letter (x * y) = letter x + letter y := letter_mul hx hy
  have e1 : letter (y⁻¹ - 1) = letter (1 - y) - letter y := by
    rw [show y⁻¹ - 1 = (1 - y) / y by field_simp, letter_div h1y hy]
  have e2 : letter (x⁻¹ - 1) = letter (1 - x) - letter x := by
    rw [show x⁻¹ - 1 = (1 - x) / x by field_simp, letter_div h1x hx]
  have e3 : letter ((x * y)⁻¹ - 1) = letter (1 - x * y) - letter x - letter y := by
    rw [show (x * y)⁻¹ - 1 = (1 - x * y) / (x * y) by field_simp,
      letter_div h1xy (mul_ne_zero hx hy), lxy]; abel
  have e4 : letter ((x * y)⁻¹ - y⁻¹) = letter (1 - x) - letter x - letter y := by
    rw [show (x * y)⁻¹ - y⁻¹ = (1 - x) / (x * y) by field_simp,
      letter_div h1x (mul_ne_zero hx hy), lxy]; abel
  have e5 : letter (y⁻¹ - (x * y)⁻¹) = letter (1 - x) - letter x - letter y := by
    rw [show y⁻¹ - (x * y)⁻¹ = -((1 - x) / (x * y)) by field_simp; ring, letter_neg,
      letter_div h1x (mul_ne_zero hx hy), lxy]; abel
  have e6 : letter ((1 - y)⁻¹ - 1) = letter y - letter (1 - y) := by
    rw [show (1 - y)⁻¹ - 1 = y / (1 - y) by field_simp; ring, letter_div hy h1y]
  have e7 : letter ((1 - x * y)⁻¹ - 1) = letter x + letter y - letter (1 - x * y) := by
    rw [show (1 - x * y)⁻¹ - 1 = (x * y) / (1 - x * y) by field_simp; ring,
      letter_div (mul_ne_zero hx hy) h1xy, lxy]
  have e8 : letter (((1 - y) / (1 - x * y))⁻¹ - 1) = letter y + letter (1 - x) - letter (1 - y) := by
    rw [show ((1 - y) / (1 - x * y))⁻¹ - 1 = (y * (1 - x)) / (1 - y) by field_simp; ring,
      letter_div (mul_ne_zero hy h1x) h1y, letter_mul hy h1x]
  have e9 : letter ((x * (1 - y) / (1 - x * y))⁻¹ - 1) =
      letter (1 - x) - letter x - letter (1 - y) := by
    rw [show (x * (1 - y) / (1 - x * y))⁻¹ - 1 = (1 - x) / (x * (1 - y)) by field_simp; ring,
      letter_div h1x (mul_ne_zero hx h1y), letter_mul hx h1y]; abel
  have e10 : letter ((1 - y) / (1 - x * y)) = letter (1 - y) - letter (1 - x * y) :=
    letter_div h1y h1xy
  have e11 : letter (x * (1 - y) / (1 - x * y)) = letter x + letter (1 - y) - letter (1 - x * y) := by
    rw [letter_div (mul_ne_zero hx h1y) h1xy, letter_mul hx h1y]
  unfold ModProducts
  simp only [Li, gsym, gsymAux, List.length_cons, List.length_nil,
    List.length_replicate, List.replicate, List.cons_append, List.nil_append, Finset.sum_range_succ,
    Finset.sum_range_zero, zero_add, stepLetter, List.eraseIdx_cons_succ, List.eraseIdx_cons_zero,
    List.getD_cons_succ, List.getD_cons_zero, one_mul, sub_zero, zero_sub, sub_self, letter_neg,
    letter_inv, letter_zero, letter_one, map_neg, map_zero, inv_inv, lxy, e1, e2, e3, e4, e5, e6, e7,
    e8, e9, e10, e11, map_add, map_sub, neg_zero, mul_zero, zero_mul, add_zero, sub_neg_eq_add]
  have m : ∀ u w : List (Letters K), u ≠ [] → w ≠ [] →
      ((shuffles u w).map wordL).sum ∈ shuffleSpan K :=
    fun u w hu hw => Submodule.subset_span ⟨u, w, hu, hw, rfl⟩
  have hmem := Submodule.sub_mem _ (Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _
      (Submodule.add_mem _ (Submodule.sub_mem _ (Submodule.add_mem _
        (Submodule.smul_mem _ (-1 : ℚ) (m [letter x] [letter (1 - x), letter (1 - x * y)] (by simp) (by simp)))
        (m [letter x] [letter (1 - x), letter (1 - y)] (by simp) (by simp)))
        (m [letter x] [letter (1 - x * y), letter (1 - x)] (by simp) (by simp)))
        (m [letter x] [letter (1 - x * y), letter (1 - x * y)] (by simp) (by simp)))
        (m [letter x] [letter (1 - y), letter (1 - x)] (by simp) (by simp)))
        (m [letter (1 - x * y)] [letter x, letter (1 - x)] (by simp) (by simp)))
        (m [letter (1 - x * y)] [letter y, letter (1 - y)] (by simp) (by simp)))
        (m [letter (1 - y)] [letter x, letter (1 - x)] (by simp) (by simp))
  simp only [shuffles, wordL, List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    mul_one, add_zero, List.map_cons, List.map_nil, List.cons_append, List.nil_append,
    List.singleton_append, List.map_append, List.sum_append, neg_one_smul] at hmem
  generalize TensorAlgebra.ι ℚ (letter x) = a at hmem ⊢
  generalize TensorAlgebra.ι ℚ (letter y) = b at hmem ⊢
  generalize TensorAlgebra.ι ℚ (letter (1 - x)) = c at hmem ⊢
  generalize TensorAlgebra.ι ℚ (letter (1 - y)) = e at hmem ⊢
  generalize TensorAlgebra.ι ℚ (letter (1 - x * y)) = g at hmem ⊢
  convert hmem using 1
  noncomm_ring

/-- **Gangl, Proposition 1(a)** holds. -/
theorem prop1a : Prop1a := by
  have hx : var (0 : Fin 2) ≠ 0 := var_ne 2 (MvPolynomial.X 0) 1 (by simp)
  have hy : var (1 : Fin 2) ≠ 0 := var_ne 2 (MvPolynomial.X 1) 1 (by simp)
  have h1x : 1 - var (0 : Fin 2) ≠ 0 := by
    have := var_ne 2 (1 - MvPolynomial.X 0) 0 (by simp); simpa [var] using this
  have h1y : 1 - var (1 : Fin 2) ≠ 0 := by
    have := var_ne 2 (1 - MvPolynomial.X 1) 0 (by simp); simpa [var] using this
  have h1xy : 1 - var (0 : Fin 2) * var 1 ≠ 0 := by
    have := var_ne 2 (1 - MvPolynomial.X 0 * MvPolynomial.X 1) 0 (by simp); simpa [var] using this
  exact prop1a_of _ _ hx hy h1x h1y h1xy

set_option maxHeartbeats 4000000 in
/-- Proposition 1(b), corrected, over any field, for `x, y, z` away from the poles of the
letters. The certificate is twice the difference, an integral combination of `26` shuffles. -/
theorem prop1b_of {K : Type*} [Field K] [DecidableEq K] (x y z : K)
    (h0 : x ≠ 0) (h1 : x - 1 ≠ 0) (h2 : x*y - 1 ≠ 0) (h3 : x*y*z - 1 ≠ 0) (h4 : y ≠ 0) (h5 : y - 1 ≠ 0) (h6 : y*z - 1 ≠ 0) (h7 : z ≠ 0) (h8 : z - 1 ≠ 0) :
    gsym [0, (x * y * z)⁻¹, (x * y)⁻¹, x⁻¹, 1] ≐
      Li 3 ((1 - x * y * z) / (1 - z)) + Li 3 (-((1 - x) * y / (1 - y))) - Li 3 (y * z) - Li 3 (-((1 - x) * y * (1 - z) / ((1 - y) * (1 - x * y * z)))) + Li 3 ((1 - x) * y * z / (1 - x * y * z)) - Li 3 (1 / (1 - z)) - Li 3 (y / (y - 1)) + Li 3 (y * (1 - z) / (y - 1)) := by
  have h1' : 1 - x ≠ 0 := fun h => h1 (by linear_combination -h)
  have h2' : 1 - x*y ≠ 0 := fun h => h2 (by linear_combination -h)
  have h3' : 1 - x*y*z ≠ 0 := fun h => h3 (by linear_combination -h)
  have h5' : 1 - y ≠ 0 := fun h => h5 (by linear_combination -h)
  have h6' : 1 - y*z ≠ 0 := fun h => h6 (by linear_combination -h)
  have h8' : 1 - z ≠ 0 := fun h => h8 (by linear_combination -h)
  have q0 : letter ((x * y * z)⁻¹ - 0) = (-1 : ℤ) • letter (x) + ((-1 : ℤ) • letter (y) + ((-1 : ℤ) • letter (z))) := by
    rw [show ((x * y * z)⁻¹ - 0 : K) = ([(x, (-1 : ℤ)), (y, (-1 : ℤ)), (z, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q1 : letter ((x * y * z)⁻¹ - (x * y)⁻¹) = (1 : ℤ) • letter (z - 1) + ((-1 : ℤ) • letter (x) + ((-1 : ℤ) • letter (y) + ((-1 : ℤ) • letter (z)))) := by
    rw [show ((x * y * z)⁻¹ - (x * y)⁻¹ : K) = -([(z - 1, (1 : ℤ)), (x, (-1 : ℤ)), (y, (-1 : ℤ)), (z, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_neg]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q2 : letter ((x * y * z)⁻¹ - x⁻¹) = (1 : ℤ) • letter (y*z - 1) + ((-1 : ℤ) • letter (x) + ((-1 : ℤ) • letter (y) + ((-1 : ℤ) • letter (z)))) := by
    rw [show ((x * y * z)⁻¹ - x⁻¹ : K) = -([(y*z - 1, (1 : ℤ)), (x, (-1 : ℤ)), (y, (-1 : ℤ)), (z, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_neg]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q3 : letter ((x * y * z)⁻¹ - 1) = (1 : ℤ) • letter (x*y*z - 1) + ((-1 : ℤ) • letter (x) + ((-1 : ℤ) • letter (y) + ((-1 : ℤ) • letter (z)))) := by
    rw [show ((x * y * z)⁻¹ - 1 : K) = -([(x*y*z - 1, (1 : ℤ)), (x, (-1 : ℤ)), (y, (-1 : ℤ)), (z, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_neg]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q4 : letter ((x * y)⁻¹ - 0) = (-1 : ℤ) • letter (x) + ((-1 : ℤ) • letter (y)) := by
    rw [show ((x * y)⁻¹ - 0 : K) = ([(x, (-1 : ℤ)), (y, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q5 : letter ((x * y)⁻¹ - (x * y * z)⁻¹) = (1 : ℤ) • letter (z - 1) + ((-1 : ℤ) • letter (x) + ((-1 : ℤ) • letter (y) + ((-1 : ℤ) • letter (z)))) := by
    rw [show ((x * y)⁻¹ - (x * y * z)⁻¹ : K) = ([(z - 1, (1 : ℤ)), (x, (-1 : ℤ)), (y, (-1 : ℤ)), (z, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q6 : letter ((x * y)⁻¹ - x⁻¹) = (1 : ℤ) • letter (y - 1) + ((-1 : ℤ) • letter (x) + ((-1 : ℤ) • letter (y))) := by
    rw [show ((x * y)⁻¹ - x⁻¹ : K) = -([(y - 1, (1 : ℤ)), (x, (-1 : ℤ)), (y, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_neg]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q7 : letter ((x * y)⁻¹ - 1) = (1 : ℤ) • letter (x*y - 1) + ((-1 : ℤ) • letter (x) + ((-1 : ℤ) • letter (y))) := by
    rw [show ((x * y)⁻¹ - 1 : K) = -([(x*y - 1, (1 : ℤ)), (x, (-1 : ℤ)), (y, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_neg]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q8 : letter (x⁻¹ - 0) = (-1 : ℤ) • letter (x) := by
    rw [show (x⁻¹ - 0 : K) = ([(x, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q9 : letter (x⁻¹ - (x * y * z)⁻¹) = (1 : ℤ) • letter (y*z - 1) + ((-1 : ℤ) • letter (x) + ((-1 : ℤ) • letter (y) + ((-1 : ℤ) • letter (z)))) := by
    rw [show (x⁻¹ - (x * y * z)⁻¹ : K) = ([(y*z - 1, (1 : ℤ)), (x, (-1 : ℤ)), (y, (-1 : ℤ)), (z, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q10 : letter (x⁻¹ - (x * y)⁻¹) = (1 : ℤ) • letter (y - 1) + ((-1 : ℤ) • letter (x) + ((-1 : ℤ) • letter (y))) := by
    rw [show (x⁻¹ - (x * y)⁻¹ : K) = ([(y - 1, (1 : ℤ)), (x, (-1 : ℤ)), (y, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q11 : letter (x⁻¹ - 1) = (1 : ℤ) • letter (x - 1) + ((-1 : ℤ) • letter (x)) := by
    rw [show (x⁻¹ - 1 : K) = -([(x - 1, (1 : ℤ)), (x, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_neg]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q12 : letter ((1 - x * y * z) / (1 - z)) = (1 : ℤ) • letter (x*y*z - 1) + ((-1 : ℤ) • letter (z - 1)) := by
    rw [show ((1 - x * y * z) / (1 - z) : K) = ([(x*y*z - 1, (1 : ℤ)), (z - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q13 : letter (1 - ((1 - x * y * z) / (1 - z))) = (1 : ℤ) • letter (x*y - 1) + ((1 : ℤ) • letter (z) + ((-1 : ℤ) • letter (z - 1))) := by
    rw [show (1 - ((1 - x * y * z) / (1 - z)) : K) = -([(x*y - 1, (1 : ℤ)), (z, (1 : ℤ)), (z - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_neg]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q14 : letter (-((1 - x) * y / (1 - y))) = (1 : ℤ) • letter (x - 1) + ((1 : ℤ) • letter (y) + ((-1 : ℤ) • letter (y - 1))) := by
    rw [show (-((1 - x) * y / (1 - y)) : K) = -([(x - 1, (1 : ℤ)), (y, (1 : ℤ)), (y - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_neg]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q15 : letter (1 - (-((1 - x) * y / (1 - y)))) = (1 : ℤ) • letter (x*y - 1) + ((-1 : ℤ) • letter (y - 1)) := by
    rw [show (1 - (-((1 - x) * y / (1 - y))) : K) = ([(x*y - 1, (1 : ℤ)), (y - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q16 : letter (y * z) = (1 : ℤ) • letter (y) + ((1 : ℤ) • letter (z)) := by
    rw [show (y * z : K) = ([(y, (1 : ℤ)), (z, (1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q17 : letter (1 - (y * z)) = (1 : ℤ) • letter (y*z - 1) := by
    rw [show (1 - (y * z) : K) = -([(y*z - 1, (1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_neg]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q18 : letter (-((1 - x) * y * (1 - z) / ((1 - y) * (1 - x * y * z)))) = (1 : ℤ) • letter (x - 1) + ((1 : ℤ) • letter (y) + ((1 : ℤ) • letter (z - 1) + ((-1 : ℤ) • letter (y - 1) + ((-1 : ℤ) • letter (x*y*z - 1))))) := by
    rw [show (-((1 - x) * y * (1 - z) / ((1 - y) * (1 - x * y * z))) : K) = -([(x - 1, (1 : ℤ)), (y, (1 : ℤ)), (z - 1, (1 : ℤ)), (y - 1, (-1 : ℤ)), (x*y*z - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_neg]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q19 : letter (1 - (-((1 - x) * y * (1 - z) / ((1 - y) * (1 - x * y * z))))) = (1 : ℤ) • letter (x*y - 1) + ((1 : ℤ) • letter (y*z - 1) + ((-1 : ℤ) • letter (y - 1) + ((-1 : ℤ) • letter (x*y*z - 1)))) := by
    rw [show (1 - (-((1 - x) * y * (1 - z) / ((1 - y) * (1 - x * y * z)))) : K) = ([(x*y - 1, (1 : ℤ)), (y*z - 1, (1 : ℤ)), (y - 1, (-1 : ℤ)), (x*y*z - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q20 : letter ((1 - x) * y * z / (1 - x * y * z)) = (1 : ℤ) • letter (x - 1) + ((1 : ℤ) • letter (y) + ((1 : ℤ) • letter (z) + ((-1 : ℤ) • letter (x*y*z - 1)))) := by
    rw [show ((1 - x) * y * z / (1 - x * y * z) : K) = ([(x - 1, (1 : ℤ)), (y, (1 : ℤ)), (z, (1 : ℤ)), (x*y*z - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q21 : letter (1 - ((1 - x) * y * z / (1 - x * y * z))) = (1 : ℤ) • letter (y*z - 1) + ((-1 : ℤ) • letter (x*y*z - 1)) := by
    rw [show (1 - ((1 - x) * y * z / (1 - x * y * z)) : K) = ([(y*z - 1, (1 : ℤ)), (x*y*z - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q22 : letter (1 / (1 - z)) = (-1 : ℤ) • letter (z - 1) := by
    rw [show (1 / (1 - z) : K) = -([(z - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_neg]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q23 : letter (1 - (1 / (1 - z))) = (1 : ℤ) • letter (z) + ((-1 : ℤ) • letter (z - 1)) := by
    rw [show (1 - (1 / (1 - z)) : K) = ([(z, (1 : ℤ)), (z - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q24 : letter (y / (y - 1)) = (1 : ℤ) • letter (y) + ((-1 : ℤ) • letter (y - 1)) := by
    rw [show (y / (y - 1) : K) = ([(y, (1 : ℤ)), (y - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q25 : letter (1 - (y / (y - 1))) = (-1 : ℤ) • letter (y - 1) := by
    rw [show (1 - (y / (y - 1)) : K) = -([(y - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_neg]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q26 : letter (y * (1 - z) / (y - 1)) = (1 : ℤ) • letter (y) + ((1 : ℤ) • letter (z - 1) + ((-1 : ℤ) • letter (y - 1))) := by
    rw [show (y * (1 - z) / (y - 1) : K) = -([(y, (1 : ℤ)), (z - 1, (1 : ℤ)), (y - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_neg]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have q27 : letter (1 - (y * (1 - z) / (y - 1))) = (1 : ℤ) • letter (y*z - 1) + ((-1 : ℤ) • letter (y - 1)) := by
    rw [show (1 - (y * (1 - z) / (y - 1)) : K) = ([(y*z - 1, (1 : ℤ)), (y - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    rw [letter_prodZ _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8])]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  have n0 : ((1 - x * y * z) / (1 - z) : K) ≠ 0 := by
    rw [show ((1 - x * y * z) / (1 - z) : K) = ([(x*y*z - 1, (1 : ℤ)), (z - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    exact (prodZ_ne_zero _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8]))
  have n1 : (-((1 - x) * y / (1 - y)) : K) ≠ 0 := by
    rw [show (-((1 - x) * y / (1 - y)) : K) = -([(x - 1, (1 : ℤ)), (y, (1 : ℤ)), (y - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    exact neg_ne_zero.2 (prodZ_ne_zero _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8]))
  have n2 : (y * z : K) ≠ 0 := by
    rw [show (y * z : K) = ([(y, (1 : ℤ)), (z, (1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    exact (prodZ_ne_zero _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8]))
  have n3 : (-((1 - x) * y * (1 - z) / ((1 - y) * (1 - x * y * z))) : K) ≠ 0 := by
    rw [show (-((1 - x) * y * (1 - z) / ((1 - y) * (1 - x * y * z))) : K) = -([(x - 1, (1 : ℤ)), (y, (1 : ℤ)), (z - 1, (1 : ℤ)), (y - 1, (-1 : ℤ)), (x*y*z - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    exact neg_ne_zero.2 (prodZ_ne_zero _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8]))
  have n4 : ((1 - x) * y * z / (1 - x * y * z) : K) ≠ 0 := by
    rw [show ((1 - x) * y * z / (1 - x * y * z) : K) = ([(x - 1, (1 : ℤ)), (y, (1 : ℤ)), (z, (1 : ℤ)), (x*y*z - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    exact (prodZ_ne_zero _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8]))
  have n5 : (1 / (1 - z) : K) ≠ 0 := by
    rw [show (1 / (1 - z) : K) = -([(z - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    exact neg_ne_zero.2 (prodZ_ne_zero _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8]))
  have n6 : (y / (y - 1) : K) ≠ 0 := by
    rw [show (y / (y - 1) : K) = ([(y, (1 : ℤ)), (y - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    exact (prodZ_ne_zero _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8]))
  have n7 : (y * (1 - z) / (y - 1) : K) ≠ 0 := by
    rw [show (y * (1 - z) / (y - 1) : K) = -([(y, (1 : ℤ)), (z - 1, (1 : ℤ)), (y - 1, (-1 : ℤ))].map fun p : K × ℤ => p.1 ^ p.2).prod by
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, zpow_one, zpow_neg, zpow_ofNat]; (field_simp; try ring)]
    exact neg_ne_zero.2 (prodZ_ne_zero _ (by simp [h0, h1, h2, h3, h4, h5, h6, h7, h8]))
  unfold ModProducts
  apply mem_of_two_zsmul_mem
  rw [Li_three n0, Li_three n1, Li_three n2, Li_three n3, Li_three n4, Li_three n5, Li_three n6, Li_three n7]
  simp only [gsym, gsymAux, List.length_cons, List.length_nil, Finset.sum_range_succ,
    Finset.sum_range_zero, zero_add, stepLetter, List.eraseIdx_cons_succ, List.eraseIdx_cons_zero,
    List.getD_cons_succ, List.getD_cons_zero, one_mul, q0, q1, q2, q3, q4, q5, q6, q7, q8, q9, q10, q11, q12, q13, q14, q15, q16, q17, q18, q19, q20, q21, q22, q23, q24, q25, q26, q27,
    map_add, map_sub, map_neg, map_zsmul, map_zero, smul_zero, add_zero]
  have hmem := add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (add_mem (zsmul_mem (shuffle_mem [letter (x - 1)] [letter (x*y - 1), letter (x*y*z - 1)] (by simp) (by simp)) (2 : ℤ)) (zsmul_mem (shuffle_mem [letter (x - 1)] [letter (x*y*z - 1), letter (x*y - 1)] (by simp) (by simp)) (2 : ℤ))) (zsmul_mem (shuffle_mem [letter (x - 1)] [letter (x*y*z - 1), letter (y - 1)] (by simp) (by simp)) (-2 : ℤ))) (zsmul_mem (shuffle_mem [letter (x - 1)] [letter (y - 1), letter (x*y*z - 1)] (by simp) (by simp)) (-2 : ℤ))) (zsmul_mem (shuffle_mem [letter (x - 1)] [letter (y - 1), letter (z - 1)] (by simp) (by simp)) (2 : ℤ))) (zsmul_mem (shuffle_mem [letter (x - 1)] [letter (y*z - 1), letter (y - 1)] (by simp) (by simp)) (2 : ℤ))) (zsmul_mem (shuffle_mem [letter (x - 1)] [letter (y*z - 1), letter (z)] (by simp) (by simp)) (2 : ℤ))) (zsmul_mem (shuffle_mem [letter (x - 1)] [letter (y*z - 1), letter (z - 1)] (by simp) (by simp)) (-2 : ℤ))) (zsmul_mem (shuffle_mem [letter (x*y*z - 1)] [letter (x - 1), letter (x*y - 1)] (by simp) (by simp)) (-2 : ℤ))) (zsmul_mem (shuffle_mem [letter (x*y*z - 1)] [letter (x - 1), letter (y - 1)] (by simp) (by simp)) (2 : ℤ))) (zsmul_mem (shuffle_mem [letter (x*y*z - 1)] [letter (x*y - 1), letter (y)] (by simp) (by simp)) (2 : ℤ))) (zsmul_mem (shuffle_mem [letter (x*y*z - 1)] [letter (x*y - 1), letter (y - 1)] (by simp) (by simp)) (-2 : ℤ))) (zsmul_mem (shuffle_mem [letter (x*y*z - 1)] [letter (x*y*z - 1), letter (y - 1)] (by simp) (by simp)) (1 : ℤ))) (zsmul_mem (shuffle_mem [letter (x*y*z - 1)] [letter (x*y*z - 1), letter (z)] (by simp) (by simp)) (1 : ℤ))) (zsmul_mem (shuffle_mem [letter (x*y*z - 1)] [letter (x*y*z - 1), letter (z - 1)] (by simp) (by simp)) (-1 : ℤ))) (zsmul_mem (shuffle_mem [letter (x*y*z - 1)] [letter (y - 1), letter (x*y*z - 1)] (by simp) (by simp)) (1 : ℤ))) (zsmul_mem (shuffle_mem [letter (x*y*z - 1)] [letter (y - 1), letter (y)] (by simp) (by simp)) (-2 : ℤ))) (zsmul_mem (shuffle_mem [letter (x*y*z - 1)] [letter (y - 1), letter (y - 1)] (by simp) (by simp)) (2 : ℤ))) (zsmul_mem (shuffle_mem [letter (x*y*z - 1)] [letter (y - 1), letter (z - 1)] (by simp) (by simp)) (-2 : ℤ))) (zsmul_mem (shuffle_mem [letter (x*y*z - 1)] [letter (y*z - 1), letter (y - 1)] (by simp) (by simp)) (-2 : ℤ))) (zsmul_mem (shuffle_mem [letter (x*y*z - 1)] [letter (y*z - 1), letter (z)] (by simp) (by simp)) (-2 : ℤ))) (zsmul_mem (shuffle_mem [letter (x*y*z - 1)] [letter (y*z - 1), letter (z - 1)] (by simp) (by simp)) (2 : ℤ))) (zsmul_mem (shuffle_mem [letter (x*y*z - 1)] [letter (z), letter (x*y*z - 1)] (by simp) (by simp)) (1 : ℤ))) (zsmul_mem (shuffle_mem [letter (x*y*z - 1)] [letter (z), letter (z - 1)] (by simp) (by simp)) (-2 : ℤ))) (zsmul_mem (shuffle_mem [letter (x*y*z - 1)] [letter (z - 1), letter (x*y*z - 1)] (by simp) (by simp)) (-1 : ℤ))) (zsmul_mem (shuffle_mem [letter (x*y*z - 1)] [letter (z - 1), letter (z - 1)] (by simp) (by simp)) (2 : ℤ))
  simp only [shuffles, wordL, List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    mul_one, add_zero, List.map_cons, List.map_nil, List.cons_append, List.nil_append,
    List.singleton_append, List.map_append, List.sum_append] at hmem
  generalize TensorAlgebra.ι ℚ (letter (x)) = a0 at hmem ⊢
  generalize TensorAlgebra.ι ℚ (letter (x - 1)) = a1 at hmem ⊢
  generalize TensorAlgebra.ι ℚ (letter (x*y - 1)) = a2 at hmem ⊢
  generalize TensorAlgebra.ι ℚ (letter (x*y*z - 1)) = a3 at hmem ⊢
  generalize TensorAlgebra.ι ℚ (letter (y)) = a4 at hmem ⊢
  generalize TensorAlgebra.ι ℚ (letter (y - 1)) = a5 at hmem ⊢
  generalize TensorAlgebra.ι ℚ (letter (y*z - 1)) = a6 at hmem ⊢
  generalize TensorAlgebra.ι ℚ (letter (z)) = a7 at hmem ⊢
  generalize TensorAlgebra.ι ℚ (letter (z - 1)) = a8 at hmem ⊢
  convert hmem using 1
  noncomm_ring

/-- **Gangl, Proposition 1(b)**, corrected, holds. -/
theorem prop1b : Prop1b := by
  have h0 : var (0 : Fin 3) ≠ 0 := var_ne 3 (MvPolynomial.X 0) 1 (by simp)
  have h4 : var (1 : Fin 3) ≠ 0 := var_ne 3 (MvPolynomial.X 1) 1 (by simp)
  have h7 : var (2 : Fin 3) ≠ 0 := var_ne 3 (MvPolynomial.X 2) 1 (by simp)
  have h1 : var (0 : Fin 3) - 1 ≠ 0 := by
    have := var_ne 3 (MvPolynomial.X 0 - 1) 0 (by simp); simpa [var] using this
  have h2 : var (0 : Fin 3) * var 1 - 1 ≠ 0 := by
    have := var_ne 3 (MvPolynomial.X 0 * MvPolynomial.X 1 - 1) 0 (by simp); simpa [var] using this
  have h3 : var (0 : Fin 3) * var 1 * var 2 - 1 ≠ 0 := by
    have := var_ne 3 (MvPolynomial.X 0 * MvPolynomial.X 1 * MvPolynomial.X 2 - 1) 0 (by simp); simpa [var] using this
  have h5 : var (1 : Fin 3) - 1 ≠ 0 := by
    have := var_ne 3 (MvPolynomial.X 1 - 1) 0 (by simp); simpa [var] using this
  have h6 : var (1 : Fin 3) * var 2 - 1 ≠ 0 := by
    have := var_ne 3 (MvPolynomial.X 1 * MvPolynomial.X 2 - 1) 0 (by simp); simpa [var] using this
  have h8 : var (2 : Fin 3) - 1 ≠ 0 := by
    have := var_ne 3 (MvPolynomial.X 2 - 1) 0 (by simp); simpa [var] using this
  exact prop1b_of _ _ _ h0 h1 h2 h3 h4 h5 h6 h7 h8

/-- **Gangl, Proposition 1**, with part (b) corrected, holds. -/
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
