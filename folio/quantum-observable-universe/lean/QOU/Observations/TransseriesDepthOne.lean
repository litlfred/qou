import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.HahnSeries.Lex
import Mathlib.Algebra.Order.Monoid.Prod

/-!
# QOU.Observations.TransseriesDepthOne — depth-one transseries as Hahn series

Bean `qou-tr5s` (strangulation epic `qou-dk7p`), stage 1. Owner, 2026-11-28:
*"Add transseroes formalism. I bet we need for.polylogarithm work"*, then
*"Use for strangulation"*.

## The object

A depth-one transseries in a small parameter `h > 0` is a formal sum

  `Σ c_{a,n} · e^{-a/h} · hⁿ`,   `a ∈ V`, `n ∈ ℤ`,

with well-ordered support. Here it is literally a Hahn series

  `Trans V R = HahnSeries (V ×ₗ ℤ) R`,

with exponent group `V ×ₗ ℤ` ordered lexicographically: a monomial with a
larger action `a` is *smaller* (it is exponentially small), and at equal action
a larger power of `h` is smaller. Nothing is summed, so this is algebra, not
analysis: no limit, no norm, no ε–δ.

The action group `V` is any linearly ordered additive group. Transcendental
actions such as `Vol(4₁) = 2·Im Li₂(e^{iπ/3})` enter as **elements of `V`**,
that is, as symbols in an ordered group, following the pattern of
`QOU.Core.MassInRing` (where `Vol(4₁)` is the ring symbol `v`). This is the
strangler move for asymptotic statements: their content becomes order facts in
`V ×ₗ ℤ` and coefficient facts in `R`, and only the comparison of `V` with ℝ
(reading `v` as the real volume) sits behind `QOU/Transcendental/`.

## Proved here (sorry-free, over Mathlib only)

* `mono_mul`: monomials multiply by adding exponents (`e^{-a/h}hⁿ · e^{-b/h}hᵐ =
  e^{-(a+b)/h}h^{n+m}`).
* `exp_lt_powers`: for `0 < a`, the exponent of `e^{-a/h}hⁿ` exceeds that of
  every `hᵐ`, whatever `n` and `m` are: the instanton monomial lies beyond all
  orders of the perturbative series.
* `abs_instanton_lt`: hence, in the lexicographic order on `Trans V R`, every
  `c·e^{-a/h}hⁿ` is smaller in absolute value than every nonzero `d·hᵐ`. A
  finite comparison of exponents replaces an asymptotic estimate.
* `pos_iff_leadingCoeff`: an element is positive exactly when its leading
  coefficient is (the sign rule).
* `pos_add_iff_of_orderTop_lt`: adding anything of strictly higher order does
  not change the sign. This is the formal error-tracking statement: the error of
  a truncation is the order of the remainder, and a sign decided by the leading
  term is stable under every remainder past it.
* `leadingCoeff_mul`: leading coefficients multiply (over a ring with no zero
  divisors), so signs of products are decided termwise too.

## What is NOT here

* No claim that any analytic function *has* a given transseries. That is a
  resummation theorem, analytic, and belongs behind `QOU/Transcendental/` as a
  cited statement.
* Depth one only (no `e^{e^{1/h}}`, no `log h`). Écalle's full transseries
  field and its embedding in the surreals (Berarducci–Mantova) are not built;
  the link to the corpus's surreal side is through `HahnOmegaOrder.lean`, which
  already models the ω-adic valuation by `HahnSeries.orderTop`.
* The 4₁ Kashaev asymptotic shape and the alien derivations on this ring are
  stages 2 and 3 of `qou-tr5s`.

No empirical value enters this file.

-- Ref: [ecalle1981]
-- Ref: [costin2020]
-/

namespace QOU.Observations.TransseriesDepthOne

open HahnSeries

variable (V : Type*) [AddCommGroup V] [LinearOrder V]
variable (R : Type*)

/-- Depth-one transseries: Hahn series on the exponent group `V ×ₗ ℤ`, where
`toLex (a, n)` stands for the monomial `e^{-a/h} hⁿ`. -/
abbrev Trans [Zero R] : Type _ := HahnSeries (V ×ₗ ℤ) R

variable {V R}

/-- The monomial `c · e^{-a/h} · hⁿ`. -/
noncomputable def mono [Zero R] (a : V) (n : ℤ) (c : R) : Trans V R :=
  single (toLex (a, n)) c

theorem mono_mul [IsOrderedAddMonoid V] [NonUnitalNonAssocSemiring R] (a b : V) (n m : ℤ) (c d : R) :
    mono a n c * mono b m d = mono (a + b) (n + m) (c * d) := by
  simp only [mono, single_mul_single]
  rfl

/-- Beyond all orders: for a positive action `a`, the exponent of
`e^{-a/h} hⁿ` is strictly above the exponent of every `hᵐ`. -/
theorem exp_lt_powers {a : V} (ha : 0 < a) (n m : ℤ) :
    (toLex ((0 : V), m) : V ×ₗ ℤ) < toLex (a, n) :=
  Prod.Lex.lt_iff.mpr (Or.inl (by simpa using ha))

section Order

variable [AddCommGroup R] [LinearOrder R] [IsOrderedAddMonoid R]

omit [AddCommGroup V] [IsOrderedAddMonoid R] in
/-- The sign rule: a transseries is positive exactly when its leading coefficient is. -/
theorem pos_iff_leadingCoeff (x : Trans V R) :
    0 < toLex x ↔ 0 < x.leadingCoeff :=
  (leadingCoeff_pos_iff (x := toLex x)).symm

/-- Every instanton term `c·e^{-a/h}hⁿ` (`a > 0`) is smaller in absolute value
than every nonzero perturbative term `d·hᵐ`. -/
theorem abs_instanton_lt {a : V} (ha : 0 < a) (n m : ℤ) (c : R) {d : R} (hd : d ≠ 0) :
    |toLex (mono a n c)| < |toLex (mono (0 : V) m d)| := by
  apply abs_lt_abs_of_orderTop_ofLex
  simp only [ofLex_toLex, mono]
  rw [orderTop_single hd]
  by_cases hc : c = 0
  · simp [hc]
  · rw [orderTop_single hc]
    exact WithTop.coe_lt_coe.mpr (exp_lt_powers ha n m)

omit [AddCommGroup V] [IsOrderedAddMonoid R] in
/-- Error tracking: a remainder of strictly higher order cannot change the sign. -/
theorem pos_add_iff_of_orderTop_lt {x e : Trans V R} (h : x.orderTop < e.orderTop) :
    0 < toLex (x + e) ↔ 0 < toLex x := by
  rw [pos_iff_leadingCoeff, pos_iff_leadingCoeff, leadingCoeff_add_eq_left h]

end Order

/-- Leading coefficients multiply over a ring without zero divisors. -/
theorem leadingCoeff_mul [IsOrderedAddMonoid V] [Ring R] [NoZeroDivisors R] (x y : Trans V R) :
    (x * y).leadingCoeff = x.leadingCoeff * y.leadingCoeff := by
  by_cases hxy : x.leadingCoeff * y.leadingCoeff = 0
  · rcases mul_eq_zero.mp hxy with h | h <;>
      simp [leadingCoeff_eq_zero.mp h]
  · have hx : x ≠ 0 := fun h => hxy (by simp [h])
    have hy : y ≠ 0 := fun h => hxy (by simp [h])
    rw [leadingCoeff_eq, HahnSeries.order_mul hx hy, coeff_mul_order_add_order]

universe u v

/-- **`prop:transseries-sign-rule`, all three items.** (1) the sign of a depth-one
transseries is the sign of its leading coefficient; (2) a remainder whose order is
strictly later does not change the sign; (3) over a ring without zero divisors the
leading coefficient of a product is the product of the leading coefficients. -/
theorem transseries_sign_rule {V' : Type u} [AddCommGroup V'] [LinearOrder V']
    [IsOrderedAddMonoid V'] :
    (∀ {R' : Type v} [AddCommGroup R'] [LinearOrder R'] [IsOrderedAddMonoid R']
        (x : Trans V' R'), 0 < toLex x ↔ 0 < x.leadingCoeff) ∧
    (∀ {R' : Type v} [AddCommGroup R'] [LinearOrder R'] [IsOrderedAddMonoid R']
        (x e : Trans V' R'), x.orderTop < e.orderTop → (0 < toLex (x + e) ↔ 0 < toLex x)) ∧
    (∀ {R' : Type v} [Ring R'] [NoZeroDivisors R'] (x y : Trans V' R'),
        (x * y).leadingCoeff = x.leadingCoeff * y.leadingCoeff) :=
  ⟨fun x => pos_iff_leadingCoeff x, fun _ _ h => pos_add_iff_of_orderTop_lt h,
    fun x y => leadingCoeff_mul x y⟩

end QOU.Observations.TransseriesDepthOne
