import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Tactic

/-!
# A constant correction to `PV = NT` needs a power law in the site count

Content block: `prop:site-count-power-law`.

For a gas of `N` independent particles whose one-particle sum is `f(U)` in the number
`U` of sites, the free energy is `F = -T (N log f(U) - log N!)`, so
`-U ∂F/∂U = N T · U f'(U) / f(U)`. The law `P V = N T (1 + c)` for every `U` is therefore
the equation `U f' = (1 + c) f`. Here `f` is a polynomial over a commutative ring `R`, as
any site count is, and `m = 1 + c`. Over a domain of characteristic zero:

* `coeff_X_mul_derivative`: the coefficient of `U^k` in `U f'` is `k` times that of `f`;
* `eq_natCast_of_coeff_ne_zero`: every monomial of `f` forces `m = k`;
* `power_law`: if `f ≠ 0` then `m = d` for a natural number `d` and `f = a U^d`;
* `correction_natCast`: so `c = d - 1` is an integer `≥ -1`: no non-integer constant
  correction comes from any polynomial site count, boundary sites included.

Ring-first: no field, no fractions; the logarithm is not used.
-/

namespace QOU.Information.SiteCountPowerLaw

open Polynomial

variable {R : Type*} [CommRing R]

/-- The coefficient of `X^k` in `X · f'` is `k` times the coefficient of `X^k` in `f`. -/
theorem coeff_X_mul_derivative (f : R[X]) (k : ℕ) :
    (X * derivative f).coeff k = (k : R) * f.coeff k := by
  cases k with
  | zero => simp [coeff_X_mul_zero]
  | succ k =>
    rw [coeff_X_mul, coeff_derivative]
    push_cast
    ring

/-- **One monomial fixes the exponent.** If `X f' = m f` and `f` has a nonzero coefficient
    at `X^k`, then `m = k`. -/
theorem eq_natCast_of_coeff_ne_zero [NoZeroDivisors R] {f : R[X]} {m : R}
    (h : X * derivative f = C m * f) {k : ℕ} (hk : f.coeff k ≠ 0) : m = k := by
  have := congrArg (fun p => p.coeff k) h
  simp only [coeff_X_mul_derivative, coeff_C_mul] at this
  exact (mul_right_cancel₀ hk this).symm

/-- **Power law.** Over a domain of characteristic zero, a nonzero polynomial with
    `X f' = m f` is a single monomial `a X^d`, and `m = d`. -/
theorem power_law [IsDomain R] [CharZero R] {f : R[X]} {m : R}
    (h : X * derivative f = C m * f) (hf : f ≠ 0) :
    m = (f.natDegree : R) ∧ f = C f.leadingCoeff * X ^ f.natDegree := by
  have hlead : f.coeff f.natDegree ≠ 0 := by
    rw [← leadingCoeff]; exact leadingCoeff_ne_zero.mpr hf
  have hm := eq_natCast_of_coeff_ne_zero h hlead
  refine ⟨hm, ?_⟩
  ext k
  rw [coeff_C_mul_X_pow]
  split_ifs with hk
  · subst hk; rfl
  · by_contra hne
    have := eq_natCast_of_coeff_ne_zero h hne
    rw [hm] at this
    exact hk (Nat.cast_injective this).symm

/-- **The correction is an integer.** If the one-particle site count `f ≠ 0` satisfies
    `X f' = (1 + c) f`, then `1 + c` is the natural number `natDegree f`. -/
theorem correction_natCast [IsDomain R] [CharZero R] {f : R[X]} {c : R}
    (h : X * derivative f = C (1 + c) * f) (hf : f ≠ 0) :
    1 + c = (f.natDegree : R) :=
  (power_law h hf).1

/-- The free site count `f = z X` has correction `c = 0`, the law `PV = NT`. -/
theorem free_gas (z : R) : X * derivative (C z * X) = C (1 + 0) * (C z * X) := by
  simp only [derivative_C_mul_X, add_zero, map_one, one_mul]
  ring

end QOU.Information.SiteCountPowerLaw
