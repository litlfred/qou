import QOU.Transcendental.MathlibExt.SingularModuli.Quadratic.IsIntegralOfFixed

/-!
# Singular moduli are algebraic integers

The modular invariant `j` takes an algebraic integer as value at each point `τ` of the upper
half-plane that satisfies a quadratic equation over `ℤ`: `isIntegral_jInv`.

## The proof

* `jInv = 32 (θ₂⁸ + θ₃⁸ + θ₄⁸)³ / (θ₂ θ₃ θ₄)⁸` with the theta nullvalues. The functional
  equation of the theta function gives the invariance under `τ ↦ τ + 1` and `τ ↦ -1 / τ`
  (`isInv_jInv`). The nullvalues have no zeros (`th3_ne`, from the Jacobi triple product).
* In the nome `p = exp (π i τ)`, the function `p² j` is a power series with integral coefficients
  and constant term `1` (`isSer_serJ`, `jInv_eq`).
* An invariant holomorphic function `f` for which `f(τ) exp (π i N τ / n)` is a power series in
  `exp (π i τ / n)` with coefficients in a ring `A` is a polynomial in `j` with coefficients in
  `A`. Its leading coefficient is the constant term of the series (`exists_poly`).
* For a number `n` that is not a square, the product of `j(τ) - j(M τ)` over the finitely many
  classes of integral transformations `M` of determinant `n` is such a function, over the ring of
  algebraic integers. The constant term is a unit (`factor_series`).
* A quadratic `τ` is fixed by some `M` whose determinant is not a square
  (`IntMob.exists_isMob_fixed`). There the product vanishes, so `j(τ)` is a root of a polynomial
  whose leading coefficient is a unit.

`no_quadratic` is the consequence for points at which `j` is rational and not an integer.

Source: D. A. Cox, *Primes of the form x² + ny²*, §11.

Archimedean step: T3 `isIntegral_jInv`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Polynomial MathlibExt.IntegralMobius
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {n : ℤ} {f : ℂ → ℂ}

/-- **Complex multiplication.** If `τ` in the upper half-plane is a root of a quadratic equation
over the integers, then `j(τ)` is an algebraic integer. -/
theorem isIntegral_jInv {τ : ℂ} (h : 0 < τ.im) {x y z : ℤ} (hz : z ≠ 0)
    (e : (x : ℂ) + y * τ + z * τ ^ 2 = 0) : IsIntegral ℤ (jInv τ) := by
  -- the discriminant is negative
  have hD : y ^ 2 < 4 * x * z := by
    have h1 := congrArg Complex.re e
    have h2 := congrArg Complex.im e
    simp [sq] at h1 h2
    have h3 : (y : ℝ) = -(2 * z * τ.re) :=
      mul_right_cancel₀ h.ne' (by linear_combination h2)
    have hz' : (0 : ℝ) < z ^ 2 := by positivity
    have h4 : (4 * x * z - y ^ 2 : ℝ) = 4 * (z ^ 2 * τ.im ^ 2) := by
      have h5 : (x : ℝ) = -(y * τ.re) - z * (τ.re * τ.re - τ.im * τ.im) := by linear_combination h1
      rw [h5, h3]; ring
    have h6 : (0 : ℝ) < 4 * (z ^ 2 * τ.im ^ 2) := by positivity
    have h7 : ((y ^ 2 : ℤ) : ℝ) < ((4 * x * z : ℤ) : ℝ) := by push_cast; linarith
    exact_mod_cast h7
  have hu : 0 < 4 * x * z - y ^ 2 := by linarith
  have key : ∀ (m : ℤ) (n : ℕ), 0 < m → m = n → ¬ IsSquare n → ∀ M : IntMob m,
      IntMob.IsMob M τ τ → IsIntegral ℤ (jInv τ) := by
    rintro _ n hm rfl hsq M hM
    exact isIntegral_of_fixed (by exact_mod_cast hm) hsq M h hM
  obtain ⟨M, hM⟩ := IntMob.exists_isMob_fixed e
  obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le
    (a := (4 * x * z - y ^ 2) ^ 2 + (4 * x * z - y ^ 2)) (by positivity)
  exact key _ n (by positivity) hn (IntMob.not_isSquare hu hn) M hM

end

end MathlibExt.SingularModuli
