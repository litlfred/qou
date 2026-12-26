import QOU.Observations.CoulombRadialLadder
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.RingTheory.Derivation.Basic

/-!
# QOU.Observations.CoulombLaplacian — the Coulomb states in space, any dimension

`CoulombRadialLadder` solves the radial Coulomb equation. Here the radial equation is derived from
the equation in space, so that the levels rest on the operator `Δ + 2b/r` alone.

`A` is a commutative algebra over the scalars `R` with derivations `∂_a`, `a` in a finite index set
of size `d`, coordinates `x_a`, a radius `r` with inverse `t` and `∂_a r = x_a t`, and an exponential
`e` with `∂_a e = −p x_a t e` (`SpaceData`). `H ∈ A` is harmonic and homogeneous of degree `ℓ`:
`Σ x_a ∂_a H = ℓ H`, `Σ ∂_a ∂_a H = 0`.

* `laplacian_radial_mul`: `Δ(f H) = (f₂ + (2ℓ + d − 1) t f₁) H` for a radial `f` with derivative
  `f₁` and second derivative `f₂`;
* `laplacian_state`: for `ψ = e P(r) H` and `2ν = 2ℓ + d − 1`,
  `r (Δψ + 2b t ψ − p² ψ) = e · (r P″ + 2(ν − pr) P′ + 2(b − pν) P)(r) · H`, the bracket of
  `radialCoulomb_iff`;
* `coulomb_eigenstate`: so `ψ = e · lag ν p n (r) · H` satisfies `Δψ + 2b t ψ = p² ψ` with
  `b = p (n + ν)`. At `d = 3`, `ν = ℓ + 1` and `b = p (n + ℓ + 1)`: the Bohr levels.

No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombLaplacian

open Polynomial Finset QOU.Observations.CoulombRadialLadder

variable {R A ι : Type*} [CommRing R] [CommRing A] [Algebra R A] [Fintype ι] [DecidableEq ι]

/-- Coordinates, radius and exponential in a commutative algebra with derivations. -/
structure SpaceData (R A ι : Type*) [CommRing R] [CommRing A] [Algebra R A] [Fintype ι]
    [DecidableEq ι] (p : R) where
  /-- The partial derivatives. -/
  del : ι → Derivation R A A
  /-- The coordinates. -/
  x : ι → A
  /-- The radius. -/
  r : A
  /-- The inverse radius. -/
  t : A
  /-- The exponential `e^{−pr}`. -/
  e : A
  del_x : ∀ a b, del a (x b) = if a = b then 1 else 0
  sq_sum : ∑ a, x a ^ 2 = r ^ 2
  r_mul_t : r * t = 1
  del_r : ∀ a, del a r = x a * t
  del_e : ∀ a, del a e = -(p • (x a * t * e))

namespace SpaceData

variable {p : R} (S : SpaceData R A ι p)

/-- The Laplacian. -/
def lap (f : A) : A := ∑ a, S.del a (S.del a f)

/-- `∂_a t = −x_a t³`. -/
theorem del_t (a : ι) : S.del a S.t = -(S.x a * S.t ^ 3) := by
  have h := congrArg (S.del a) S.r_mul_t
  rw [Derivation.leibniz, S.del_r, Derivation.map_one_eq_zero, smul_eq_mul, smul_eq_mul] at h
  linear_combination S.t * h - S.del a S.t * S.r_mul_t

/-- `∂_a` on a polynomial in `r`. -/
theorem del_aeval (a : ι) (P : R[X]) :
    S.del a (aeval S.r P) = S.x a * S.t * aeval S.r (derivative P) := by
  induction P using Polynomial.induction_on' with
  | add P Q hP hQ => rw [map_add, map_add, hP, hQ, derivative_add, map_add]; ring
  | monomial k c =>
    rw [← C_mul_X_pow_eq_monomial, derivative_C_mul_X_pow]
    simp only [map_mul, map_pow, aeval_C, aeval_X, map_natCast, Derivation.leibniz,
      Derivation.leibniz_pow, Derivation.map_algebraMap, S.del_r, smul_eq_mul, nsmul_eq_mul]
    ring

/-- **The Laplacian of a radial function times a harmonic one.** -/
theorem laplacian_radial_mul {f f₁ f₂ H : A} {ℓ : ℕ}
    (hf : ∀ a, S.del a f = S.x a * S.t * f₁) (hf₁ : ∀ a, S.del a f₁ = S.x a * S.t * f₂)
    (hE : ∑ a, S.x a * S.del a H = ℓ * H) (hH : S.lap H = 0) :
    S.lap (f * H) = (f₂ + (2 * ℓ + Fintype.card ι - 1) * S.t * f₁) * H := by
  have hterm : ∀ a, S.del a (S.del a (f * H))
      = f * S.del a (S.del a H) + (2 * S.t * f₁) * (S.x a * S.del a H)
        + S.x a ^ 2 * ((S.t ^ 2 * f₂ - S.t ^ 3 * f₁) * H) + S.t * f₁ * H := by
    intro a
    simp only [Derivation.leibniz, map_add, hf, hf₁, S.del_t, S.del_x, if_true, smul_eq_mul]
    ring
  rw [lap, sum_congr rfl fun a _ => hterm a, sum_add_distrib, sum_add_distrib, sum_add_distrib,
    ← mul_sum, ← mul_sum, ← sum_mul, S.sq_sum, hE, sum_const, card_univ, nsmul_eq_mul]
  rw [lap] at hH
  rw [hH]
  linear_combination ((S.r * S.t + 1) * f₂ - S.t * (S.r * S.t + 1) * f₁) * H * S.r_mul_t

/-- The state `e^{−pr} P(r) H`. -/
noncomputable def state (P : R[X]) (H : A) : A := S.e * aeval S.r P * H

/-- **Reduction to the radial equation.** -/
theorem laplacian_state (P : R[X]) {H : A} {ℓ : ℕ} {ν b : R}
    (hν : 2 * ν = 2 * ℓ + Fintype.card ι - 1)
    (hE : ∑ a, S.x a * S.del a H = ℓ * H) (hH : S.lap H = 0) :
    S.r * (S.lap (S.state P H) + (2 * b) • (S.t * S.state P H) - (p ^ 2) • S.state P H)
      = S.e * aeval S.r (X * derivative (derivative P) + 2 * (C ν - C p * X) * derivative P
          + 2 * (C b - C p * C ν) * P) * H := by
  have h1 : ∀ Q : R[X], ∀ a, S.del a (S.e * aeval S.r Q)
      = S.x a * S.t * (S.e * aeval S.r (derivative Q - C p * Q)) := by
    intro Q a
    rw [Derivation.leibniz, S.del_aeval, S.del_e, smul_eq_mul, smul_eq_mul, map_sub, map_mul,
      aeval_C, Algebra.smul_def]
    ring
  have hL := S.laplacian_radial_mul (h1 P) (h1 _) hE hH
  have hν' := congrArg (algebraMap R A) hν
  simp only [map_mul, map_sub, map_add, map_natCast, map_one, map_ofNat] at hν'
  rw [state, hL]
  simp only [Algebra.smul_def, map_add, map_sub, map_mul, map_pow, aeval_X, aeval_C, map_ofNat,
    derivative_mul, derivative_C]
  simp only [map_zero, zero_mul, zero_add]
  generalize aeval S.r (derivative (derivative P)) = P2
  generalize aeval S.r (derivative P) = P1
  generalize aeval S.r P = P0
  rw [← hν']
  linear_combination (S.e * H * (2 * algebraMap R A ν * (P1 - algebraMap R A p * P0)
    + 2 * algebraMap R A b * P0)) * S.r_mul_t

/-- **The Coulomb states in space**, on the ladder `b = p (n + ν)`, `2ν = 2ℓ + d − 1`. -/
theorem coulomb_eigenstate {H : A} {ℓ : ℕ} {ν : R} (n : ℕ)
    (hν : 2 * ν = 2 * ℓ + Fintype.card ι - 1)
    (hE : ∑ a, S.x a * S.del a H = ℓ * H) (hH : S.lap H = 0) :
    S.lap (S.state (lag ν p n) H) + (2 * (p * (n + ν))) • (S.t * S.state (lag ν p n) H)
      = (p ^ 2) • S.state (lag ν p n) H := by
  have h := S.laplacian_state (lag ν p n) (b := p * (n + ν)) hν hE hH
  rw [lag_ode, map_zero, mul_zero, zero_mul] at h
  have h' := congrArg (fun y => S.t * y) h
  beta_reduce at h'
  rw [mul_zero, ← mul_assoc, mul_comm S.t S.r, S.r_mul_t, one_mul] at h'
  exact sub_eq_zero.1 h'

/-- At `d = 3` the exponent is `ν = ℓ + 1`: `Δψ + (2b/r) ψ = p² ψ` with `b = p (n + ℓ + 1)`. -/
theorem coulomb_eigenstate_three (hι : Fintype.card ι = 3) {H : A} {ℓ : ℕ} (n : ℕ)
    (hE : ∑ a, S.x a * S.del a H = ℓ * H) (hH : S.lap H = 0) :
    S.lap (S.state (lag ((ℓ : R) + 1) p n) H)
        + (2 * (p * ((n + ℓ + 1 : ℕ) : R))) • (S.t * S.state (lag ((ℓ : R) + 1) p n) H)
      = (p ^ 2) • S.state (lag ((ℓ : R) + 1) p n) H := by
  have h := S.coulomb_eigenstate (ν := (ℓ : R) + 1) n (by rw [hι]; push_cast; ring) hE hH
  rw [← h]; push_cast; ring_nf

end SpaceData

end QOU.Observations.CoulombLaplacian
