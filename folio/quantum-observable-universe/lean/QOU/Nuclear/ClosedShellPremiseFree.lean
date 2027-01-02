import QOU.Nuclear.ClosureCurveShellProfile
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Polynomial.Derivative

/-!
# The energy of a closed shell, and the levels, are not fixed by the closures

`ClosureCurveShellProfile` measures the shell energy against the polynomial curve through the level
sums at the closures. That gives a closed shell no shell energy. Here the premise is examined.

* `existsUnique_curve`: for every polynomial `c` there is exactly one polynomial curve for which the
  closure `n` has the shell energy `c(n)`. So the premise is the choice `c = 0`, and nothing in the
  requirement "the smooth part is a polynomial" prefers it.
* `shell_band`, `mean_primitive`, `mean_value`: for the plain oscillator and the curve through its
  closures, the shell energy inside a shell is an exact polynomial, and its sum over the shell of
  `x (x + 1)` nucleons is `-(105 (x (x + 1))² + 4) / 1260`. So the mean is not zero. It is
  `-x (x + 1) / 12` up to a term that vanishes for large shells.
* `shift_same_degree`: a closed-shell energy `a n²` changes only the coefficient of `n²` in the curve.
  The curve has such a term already. So no statement about the growth of the shell energy removes the
  choice: the two natural rules, "zero at a closure" and "zero on average", differ by a term that
  grows like the shell energy itself.
* `transfer_sum`, `transfer_partial`, `transfer_order`: in a shell with two levels, energy can be moved from one level to
  the other, without changing their order, so that every closure keeps its level sum while the sum inside the shell changes. So the
  energies of the closed shells do not determine the levels.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ClosedShellPremiseFree

open Polynomial

section Premise

variable {R : Type*} [CommRing R]

/-- The closed-shell energy can be prescribed: each polynomial `c` has exactly one curve. -/
theorem existsUnique_curve [IsDomain R] [CharZero R] (E c : R[X]) :
    ∃! g : R[X], ∀ n : ℕ, g.eval (n : R) - E.eval (n : R) = c.eval (n : R) := by
  refine ⟨E + c, fun n => by simp, fun g hg => ?_⟩
  refine ClosureCurveShellProfile.curve_unique g (E + c) 0 fun n _ => ?_
  rw [eval_add]
  linear_combination hg n

/-- Four times the curve through the closures of the plain oscillator. -/
def curve (x : R) : R := x ^ 4 - x ^ 2

/-- Three times the nucleon number along it. -/
def number (x : R) : R := x ^ 3 - x

/-- Twelve times the shell energy at the fraction `t` of the shell after the closure `x`, where every
level has the energy `x + 1/2`. -/
def shellEnergy (x t : R) : R :=
  3 * (curve (x + t) - curve x) - 2 * (number (x + t) - number x) * (2 * x + 1)

theorem shell_band (x t : R) :
    shellEnergy x t = -(t * (1 - t) * (6 * x ^ 2 + 8 * x * t + 2 * x + 3 * t ^ 2 + t - 2)) := by
  unfold shellEnergy curve number; ring

/-- It is zero at both closures. -/
theorem shell_band_ends (x : R) : shellEnergy x 0 = 0 ∧ shellEnergy x 1 = 0 := by
  constructor <;> rw [shell_band] <;> ring

/-- A primitive in `t` of `105` times `shellEnergy` times `d(number)/dt = 3 (x + t)² - 1`. -/
noncomputable def primitive (x : R) : R[X] :=
  C (135 : R) * X ^ 7 + C (735 * x - 105) * X ^ 6 + C (1575 * x ^ 2 - 630 * x - 252) * X ^ 5
    + C (1575 * x ^ 3 - 1575 * x ^ 2 - 840 * x + 210) * X ^ 4
    + C (630 * x ^ 4 - 1890 * x ^ 3 - 945 * x ^ 2 + 630 * x + 105) * X ^ 3
    + C (-945 * x ^ 4 - 315 * x ^ 3 + 630 * x ^ 2 + 105 * x - 105) * X ^ 2

theorem mean_primitive (x : R) :
    derivative (primitive x) = 105 * shellEnergy (C x) X * (3 * (C x + X) ^ 2 - 1) := by
  unfold primitive
  rw [shell_band]
  simp only [derivative_add, derivative_C_mul_X_pow]
  simp only [Nat.cast_ofNat, C_add, C_sub, C_mul, C_neg, C_pow, C_ofNat, Nat.add_one_sub_one,
    Nat.reduceSub, pow_one]
  ring

/-- The sum of the shell energy over the shell. In the units of `shellEnergy` and `number` (`12 · 3`)
and with the factor `105` it is `-3 (105 (x (x + 1))² + 4)`, so the sum itself is
`-(105 (x (x + 1))² + 4) / 1260` for `x (x + 1)` nucleons. -/
theorem mean_value (x : R) :
    (primitive x).eval 1 - (primitive x).eval 0 = -(3 * (105 * (x * (x + 1)) ^ 2 + 4)) := by
  unfold primitive
  simp only [eval_add, eval_mul, eval_C, eval_pow, eval_X]
  ring

/-- A closed-shell energy `a x²` only changes the coefficient that `x²` has in the curve already. -/
theorem shift_same_degree (a x : R) : curve x + 4 * (a * x ^ 2) = x ^ 4 - (1 - 4 * a) * x ^ 2 := by
  unfold curve; ring

end Premise

section Levels

variable {R : Type*} [CommRing R]

/-- Moving energy between two levels with `d₁` and `d₂` places keeps their sum. -/
theorem transfer_sum (d₁ d₂ e₁ e₂ t : R) :
    d₁ * (e₁ + t * d₂) + d₂ * (e₂ - t * d₁) = d₁ * e₁ + d₂ * e₂ := by ring

/-- It changes the sum over the first level. -/
theorem transfer_partial [NoZeroDivisors R] {d₁ d₂ t : R} (h1 : d₁ ≠ 0) (h2 : d₂ ≠ 0) (ht : t ≠ 0)
    (e₁ : R) : d₁ * (e₁ + t * d₂) ≠ d₁ * e₁ := by
  intro h
  have h0 : d₁ * (t * d₂) = 0 := by linear_combination h
  exact mul_ne_zero h1 (mul_ne_zero ht h2) h0

/-- A small transfer keeps the order of the two levels. -/
theorem transfer_order [PartialOrder R] [IsOrderedRing R] (d₁ d₂ e₁ e₂ t : R)
    (h : t * (d₁ + d₂) ≤ e₂ - e₁) : e₁ + t * d₂ ≤ e₂ - t * d₁ := by
  rw [← sub_nonneg] at h ⊢
  have e : e₂ - t * d₁ - (e₁ + t * d₂) = e₂ - e₁ - t * (d₁ + d₂) := by ring
  rwa [e]

end Levels

end QOU.Nuclear.ClosedShellPremiseFree
