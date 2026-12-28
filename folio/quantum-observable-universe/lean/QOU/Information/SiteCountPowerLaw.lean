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

/-- **`thm:site-count-power-law`, every item.** Let `X f' = m f`. (1) The coefficient of `X^k` in
`X f'` is `k` times that of `f`. (2) Without zero divisors, a nonzero coefficient at `X^k` gives
`m = k`. (3) Over a domain of characteristic zero and for `f ≠ 0`: `f = a X^d` with `d = deg f`, `a`
the leading coefficient, `m = d`, and the correction `c` with `m = 1 + c` is an integer `≥ -1`.
The free gas `f = z X` satisfies the law with `c = 0`, and for `z ≠ 0` with no other `c`. -/
theorem power_law_every_item {f : R[X]} {m : R} (h : X * derivative f = C m * f) :
    (∀ (g : R[X]) (k : ℕ), (X * derivative g).coeff k = (k : R) * g.coeff k) ∧
    (∀ [NoZeroDivisors R] (k : ℕ), f.coeff k ≠ 0 → m = k) ∧
    (∀ [IsDomain R] [CharZero R], f ≠ 0 →
      f = C f.leadingCoeff * X ^ f.natDegree ∧ m = (f.natDegree : R) ∧
      ∀ c : R, m = 1 + c → 1 + c = (f.natDegree : R) ∧ ∃ n : ℤ, -1 ≤ n ∧ c = (n : R)) ∧
    ∀ z c : R, (c = 0 → X * derivative (C z * X) = C (1 + c) * (C z * X)) ∧
      ([NoZeroDivisors R] → z ≠ 0 → X * derivative (C z * X) = C (1 + c) * (C z * X) → c = 0) := by
  refine ⟨coeff_X_mul_derivative, fun k hk => eq_natCast_of_coeff_ne_zero h hk, ?_, fun z c =>
    ⟨fun hc => hc ▸ free_gas z, fun hz hc => ?_⟩⟩
  · intro _ _ hf
    obtain ⟨h1, h2⟩ := power_law h hf
    refine ⟨h2, h1, fun c hc => ⟨hc ▸ h1, (f.natDegree : ℤ) - 1, by omega, ?_⟩⟩
    push_cast
    linear_combination h1 - hc
  · have := eq_natCast_of_coeff_ne_zero hc (k := 1) (by simpa using hz)
    rw [Nat.cast_one] at this
    linear_combination this

end QOU.Information.SiteCountPowerLaw
