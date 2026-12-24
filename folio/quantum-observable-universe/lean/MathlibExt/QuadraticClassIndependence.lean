/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.IntervalCases

/-!
# Three quadratic classes over `ℚ(d)` are independent

Quadratic étale algebras over a field `k` of characteristic `≠ 2`, equivalently `ℤ/2`-torsors over
`Spec k`, are classified by their discriminant in `k× / k×²` (Kummer theory). Two such torsors
are isomorphic exactly when their discriminants agree modulo squares. This file proves, in
polynomial form, that over `k = ℚ(d)` with `d` an indeterminate the three classes

* `d² − 4`  (the roots `q, q⁻¹` of `t² + d t + 1`),
* `−1`      (the roots `± i` of `x² + 1`),
* `5`       (the two rulings of a rank-4 quadratic form of determinant `5`)

are independent: no non-empty product of them is a square. A product is a square in `ℚ(d)` iff it
is `f² / g²` for polynomials `f, g` with `g ≠ 0`, so the statement is about `ℚ[X]`:

* `sq_ne_C_mul_quadratic_mul_sq`: over any integral domain, `f² ≠ c · (X − a)(X − b) · g²` when `c ≠ 0`,
  `a ≠ b`, `g ≠ 0` (the root multiplicity at `a` is even on the left and odd on the right). This
  covers the four products containing `d² − 4`.
* `exists_sq_eq_mul_sq_of_sq_eq_C_mul_sq`: `f² = c · g²` with `g ≠ 0` gives `a² = c b²`,
  `b ≠ 0`, in the coefficient ring (compare leading coefficients); over `ℚ` this makes `c` a
  square. With `−1`, `5`, `−5` not squares in `ℚ` this covers the other three.
* `quadraticClasses_independent`: the seven non-square statements together.

Sorry-free; no empirical input. Used by the E3 one-bit torsor audit
(`docs/audits/2026-12-13-one-bit-torsors-e3.md`).

## Sources

Serre, *Galois Cohomology*, I §5 (Kummer theory); Knus–Merkurjev–Rost–Tignol, *The Book of
Involutions*, §18 (quadratic étale algebras and the discriminant), §8 (rulings over
`k(√disc)`).
-/

namespace MathlibExt.QuadraticClassIndependence

open Polynomial

variable {K : Type*} [CommRing K] [IsDomain K]

/-- The root multiplicity at `a` separates `f²` from `c (X − a)(X − b) g²`. -/
theorem sq_ne_C_mul_quadratic_mul_sq {a b c : K} (hab : a ≠ b) (hc : c ≠ 0)
    {f g : K[X]} (hg : g ≠ 0) : f ^ 2 ≠ C c * ((X - C a) * (X - C b)) * g ^ 2 := by
  intro h
  have hXa : (X - C a : K[X]) ≠ 0 := X_sub_C_ne_zero a
  have hXb : (X - C b : K[X]) ≠ 0 := X_sub_C_ne_zero b
  have hC : (C c : K[X]) ≠ 0 := C_ne_zero.mpr hc
  have hR : C c * ((X - C a) * (X - C b)) * g ^ 2 ≠ 0 :=
    mul_ne_zero (mul_ne_zero hC (mul_ne_zero hXa hXb)) (pow_ne_zero 2 hg)
  have hf : f ≠ 0 := by
    rintro rfl; apply hR; rw [← h]; simp
  have hL := congrArg (rootMultiplicity a) h
  have hff : f * f ≠ 0 := mul_ne_zero hf hf
  have hgg : g * g ≠ 0 := mul_ne_zero hg hg
  rw [pow_two, pow_two, rootMultiplicity_mul hff] at hL
  have hR' : C c * ((X - C a) * (X - C b)) * (g * g) ≠ 0 := by rwa [pow_two] at hR
  rw [rootMultiplicity_mul hR', rootMultiplicity_mul (mul_ne_zero hC (mul_ne_zero hXa hXb)),
    rootMultiplicity_mul (mul_ne_zero hXa hXb), rootMultiplicity_mul hgg, rootMultiplicity_C,
    rootMultiplicity_X_sub_C_self] at hL
  have hb0 : rootMultiplicity a (X - C b) = 0 := by
    apply rootMultiplicity_eq_zero
    simp [IsRoot, sub_eq_zero, hab]
  rw [hb0] at hL
  omega

/-- `f² = c g²` with `g ≠ 0` gives `a² = c b²` in the coefficient ring with `b ≠ 0` (compare
leading coefficients). Over a field this says `c` is a square. -/
theorem exists_sq_eq_mul_sq_of_sq_eq_C_mul_sq {c : K} {f g : K[X]} (hg : g ≠ 0)
    (h : f ^ 2 = C c * g ^ 2) : ∃ a b : K, b ≠ 0 ∧ a ^ 2 = c * b ^ 2 := by
  have hl := congrArg leadingCoeff h
  rw [leadingCoeff_pow, leadingCoeff_mul, leadingCoeff_C, leadingCoeff_pow] at hl
  exact ⟨leadingCoeff f, leadingCoeff g, leadingCoeff_ne_zero.mpr hg, hl⟩

/-- Over `ℚ`, `a² = c b²` with `b ≠ 0` makes `c` a square. -/
theorem isSquare_of_sq_eq_mul_sq_rat {a b c : ℚ} (hb : b ≠ 0) (h : a ^ 2 = c * b ^ 2) :
    IsSquare c := by
  refine ⟨a / b, ?_⟩
  rw [div_mul_div_comm, ← pow_two, ← pow_two, h, mul_div_assoc,
    div_self (pow_ne_zero 2 hb), mul_one]

theorem not_isSquare_neg_one_rat : ¬ IsSquare (-1 : ℚ) := by
  rintro ⟨r, hr⟩; nlinarith [sq_nonneg r]

theorem not_isSquare_five_int : ¬ IsSquare (5 : ℤ) := by
  rintro ⟨r, hr⟩
  have h1 : r ≤ 2 := by nlinarith
  have h2 : -2 ≤ r := by nlinarith
  interval_cases r <;> omega

theorem not_isSquare_five_rat : ¬ IsSquare (5 : ℚ) := by
  rw [Rat.isSquare_iff]; rintro ⟨h, -⟩
  exact not_isSquare_five_int (by simpa using h)

theorem not_isSquare_neg_five_rat : ¬ IsSquare (-5 : ℚ) := by
  rintro ⟨r, hr⟩; nlinarith [sq_nonneg r]

/-- `X² − 4 = (X − 2)(X + 2)` with distinct roots over `ℚ`. -/
theorem X_sq_sub_four : (X ^ 2 - C 4 : ℚ[X]) = (X - C 2) * (X - C (-2)) := by
  simp only [map_neg, sub_neg_eq_add]
  have : (C 4 : ℚ[X]) = C 2 * C 2 := by rw [← C_mul]; norm_num
  rw [this]; ring

/-- **The three classes `d² − 4`, `−1`, `5` are independent in `ℚ(d)× / ℚ(d)×²`.** For every
non-empty subset, the product of its members is not of the form `f² / g²`. Written as
`f² ≠ c · (d² − 4)^e · g²` with `c ∈ {1, −1, 5, −5}` and `e ∈ {0, 1}`, excluding
`(c, e) = (1, 0)`. -/
theorem quadraticClasses_independent (f g : ℚ[X]) (hg : g ≠ 0) :
    -- the four products containing `d² − 4`
    (∀ c ∈ ({1, -1, 5, -5} : Finset ℚ), f ^ 2 ≠ C c * (X ^ 2 - C 4) * g ^ 2) ∧
    -- `−1`, `5`, `−5`
    (∀ c ∈ ({-1, 5, -5} : Finset ℚ), f ^ 2 ≠ C c * g ^ 2) := by
  refine ⟨fun c hc => ?_, fun c hc h => ?_⟩
  · have hc0 : c ≠ 0 := by
      simp only [Finset.mem_insert, Finset.mem_singleton] at hc
      rcases hc with rfl | rfl | rfl | rfl <;> norm_num
    rw [X_sq_sub_four]
    exact sq_ne_C_mul_quadratic_mul_sq (by norm_num) hc0 hg
  · obtain ⟨a, b, hb, hab⟩ := exists_sq_eq_mul_sq_of_sq_eq_C_mul_sq hg h
    have hs := isSquare_of_sq_eq_mul_sq_rat hb hab
    simp only [Finset.mem_insert, Finset.mem_singleton] at hc
    rcases hc with rfl | rfl | rfl
    · exact not_isSquare_neg_one_rat hs
    · exact not_isSquare_five_rat hs
    · exact not_isSquare_neg_five_rat hs

end MathlibExt.QuadraticClassIndependence
