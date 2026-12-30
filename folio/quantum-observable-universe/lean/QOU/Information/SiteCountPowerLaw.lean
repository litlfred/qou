import MathlibContrib.Algebra.Information.SiteCountPowerLaw

/-!
# `QOU.Information.SiteCountPowerLaw` (import shim)

This module moved to `MathlibContrib.Algebra.Information.SiteCountPowerLaw` in the `MathlibContrib` package of
litlfred/mathlib4 (epic qou-tcvs). This module re-exports it, so existing
`import QOU.Information.SiteCountPowerLaw` lines keep working.
-/

namespace QOU.Information.SiteCountPowerLaw
open Polynomial
variable {R : Type*} [CommRing R]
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

