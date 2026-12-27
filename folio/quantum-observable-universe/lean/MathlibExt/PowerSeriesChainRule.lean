/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.Substitution

/-!
# The chain rule for formal power series

`PowerSeries.derivative_subst_eq`: `(p(f))′ = p′(f) · f′` for power series `p` and `f` over a commutative ring, where `f` has no constant term.

**Why.** For a polynomial `p` this is the Leibniz rule. Every `p` is a polynomial plus `X^N q`, and both sides for `X^N q` are divisible by
`X^{N-1}`, because `X` divides `f`. So the coefficients agree up to any order.
-/

set_option autoImplicit false

namespace PowerSeries

variable {R : Type*} [CommRing R]

/-- **The chain rule.** -/
theorem derivative_subst_eq {f : R⟦X⟧} (hf : constantCoeff f = 0) (p : R⟦X⟧) :
    d⁄dX R (p.subst f) = (d⁄dX R p).subst f * d⁄dX R f := by
  have hs : HasSubst f := HasSubst.of_constantCoeff_zero' hf
  -- monomials
  have hX : ∀ n : ℕ, d⁄dX R ((X ^ n : R⟦X⟧).subst f) = (d⁄dX R (X ^ n : R⟦X⟧)).subst f * d⁄dX R f := fun n => by
    rw [subst_pow hs, subst_X hs, Derivation.leibniz_pow, Derivation.leibniz_pow, derivative_X, ← coe_substAlgHom hs, map_nsmul,
      smul_eq_mul, smul_eq_mul, mul_one, map_pow, substAlgHom_X hs, smul_mul_assoc]
  have hadd : ∀ p q : R⟦X⟧, d⁄dX R (p.subst f) = (d⁄dX R p).subst f * d⁄dX R f → d⁄dX R (q.subst f) = (d⁄dX R q).subst f * d⁄dX R f →
      d⁄dX R ((p + q).subst f) = (d⁄dX R (p + q)).subst f * d⁄dX R f := fun p q h h' => by
    rw [subst_add hs, map_add, map_add, subst_add hs, h, h', add_mul]
  have hpoly : ∀ P : Polynomial R, d⁄dX R ((P : R⟦X⟧).subst f) = (d⁄dX R (P : R⟦X⟧)).subst f * d⁄dX R f := fun P => by
    induction P using Polynomial.induction_on' with
    | add p q hp hq => rw [Polynomial.coe_add]; exact hadd _ _ hp hq
    | monomial n a =>
      rw [← Polynomial.C_mul_X_pow_eq_monomial, Polynomial.coe_mul, Polynomial.coe_pow, Polynomial.coe_X, Polynomial.coe_C,
        ← smul_eq_C_mul, subst_smul hs, Derivation.map_smul, Derivation.map_smul, subst_smul hs, hX n, smul_mul_assoc]
  ext m
  -- the part of high order
  obtain ⟨q, hq⟩ : (X : R⟦X⟧) ^ (m + 2) ∣ p - ((trunc (m + 2) p : Polynomial R) : R⟦X⟧) := X_pow_dvd_iff.2 fun k hk => by
    rw [map_sub, Polynomial.coeff_coe, coeff_trunc, if_pos hk, sub_self]
  have hp : p = ((trunc (m + 2) p : Polynomial R) : R⟦X⟧) + X ^ (m + 2) * q := by rw [← hq]; ring
  have hXf : X ∣ f := X_dvd_iff.2 hf
  have h1 : coeff m (d⁄dX R ((X ^ (m + 2) * q).subst f)) = 0 := by
    rw [subst_mul hs, subst_pow hs, subst_X hs, coeff_derivative]
    rw [X_pow_dvd_iff.1 ((pow_dvd_pow_of_dvd hXf _).mul_right _) (m + 1) (by omega), zero_mul]
  have h2 : coeff m ((d⁄dX R (X ^ (m + 2) * q)).subst f * d⁄dX R f) = 0 := by
    refine X_pow_dvd_iff.1 (Dvd.dvd.mul_right ?_ _) m (Nat.lt_succ_self m)
    obtain ⟨r, hr⟩ : (X : R⟦X⟧) ^ (m + 1) ∣ d⁄dX R (X ^ (m + 2) * q) := X_pow_dvd_iff.2 fun k hk => by
      rw [coeff_derivative, X_pow_dvd_iff.1 (Dvd.intro _ rfl) (k + 1) (by omega), zero_mul]
    rw [hr, subst_mul hs, subst_pow hs, subst_X hs]
    exact (pow_dvd_pow_of_dvd hXf _).mul_right _
  rw [hp, subst_add hs, map_add, map_add, map_add, subst_add hs, add_mul, map_add, hpoly, h1, h2]

end PowerSeries
