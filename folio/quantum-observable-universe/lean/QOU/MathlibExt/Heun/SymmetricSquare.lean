import Mathlib.RingTheory.PowerSeries.Inverse
import QOU.MathlibExt.Heun.Equation

/-!
# The square of a Heun function: Appell's third-order equation

If `F` satisfies `A θ²F + B θF + C F = 0` for a derivation `θ` of a commutative ring, then `G = F²`
satisfies a third-order equation (`appell`). For the derivation `X d/dX` of power series this turns
Heun's equation for `F` into a recurrence for the coefficients of `F²`. The three-dimensional
lattices are in `LatticeSquares`.
-/

namespace Heun

open PowerSeries

/-- **Appell's equation for a square.** The multipliers `w`, `v` with `v A = 2 w (2 B − θA)` cancel
common factors; `w = A` always works. -/
theorem appell {k S : Type*} [CommRing k] [CommRing S] [Algebra k S] (θ : Derivation k S S) {A B C A' B' C' w v F : S}
    (h : A * θ (θ F) + B * θ F + C * F = 0) (hA : θ A = A') (hB : θ B = B') (hC : θ C = C')
    (hv : v * A = 2 * w * (2 * B - A')) :
    2 * w * A * θ (θ (θ (F ^ 2))) + 6 * w * B * θ (θ (F ^ 2)) + (2 * w * (B' + C) + v * B + 6 * w * C) * θ (F ^ 2)
      + 2 * (2 * w * C' + v * C) * F ^ 2 = 0 := by
  subst hA hB hC
  have h' := congrArg θ h
  simp only [map_add, Derivation.leibniz, smul_eq_mul, map_zero] at h'
  have e1 : θ (F ^ 2) = 2 * F * θ F := by rw [pow_two, Derivation.leibniz, smul_eq_mul]; ring
  have e2 : θ (θ (F ^ 2)) = 2 * θ F ^ 2 + 2 * F * θ (θ F) := by
    rw [e1, show 2 * F * θ F = F * θ F + F * θ F by ring, map_add, Derivation.leibniz, smul_eq_mul, smul_eq_mul]; ring
  have e3 : θ (θ (θ (F ^ 2))) = 6 * θ F * θ (θ F) + 2 * F * θ (θ (θ F)) := by
    rw [e2, show 2 * θ F ^ 2 + 2 * F * θ (θ F) = θ F * θ F + θ F * θ F + (F * θ (θ F) + F * θ (θ F)) by ring]
    simp only [map_add, Derivation.leibniz, smul_eq_mul]; ring
  rw [e3, e2, e1]
  linear_combination 4 * w * F * h' + (12 * w * θ F + 2 * v * F) * h - 2 * F * θ (θ F) * hv

variable {R : Type*} [CommRing R]

/-- The Euler derivation `X d/dX`. -/
noncomputable def euler (R : Type*) [CommRing R] : Derivation R R⟦X⟧ R⟦X⟧ :=
  (X : R⟦X⟧) • (PowerSeries.derivative : Derivation R R⟦X⟧ R⟦X⟧)

theorem euler_apply (F : R⟦X⟧) : euler R F = X * d⁄dX F := rfl

@[simp] theorem coeff_euler (F : R⟦X⟧) (n : ℕ) : coeff n (euler R F) = n * coeff n F := by
  rcases n with _ | n
  · simp [euler_apply]
  · rw [euler_apply, coeff_succ_X_mul, coeff_derivative]; push_cast; ring

@[simp] theorem euler_X : euler R X = X := by rw [euler_apply, derivative_X, mul_one]
@[simp] theorem euler_ofNat (n : ℕ) [n.AtLeastTwo] : euler R (OfNat.ofNat n) = 0 := by
  rw [← map_ofNat (C (R := R)) n, euler_apply, derivative_C, mul_zero]
@[simp] theorem euler_C (r : R) : euler R (C r) = 0 := by rw [euler_apply, derivative_C, mul_zero]

/-- Heun's equation in terms of the Euler derivation. -/
theorem IsHeun.euler {a q α β γ δ : R} {F : R⟦X⟧} (h : IsHeun a q α β γ δ F) :
    (X - 1) * (X - C a) * Heun.euler R (Heun.euler R F)
      + (C γ * (X - 1) * (X - C a) + C δ * X * (X - C a) + C (α + β + 1 - γ - δ) * X * (X - 1) - (X - 1) * (X - C a))
        * Heun.euler R F + X * (C (α * β) * X - C q) * F = 0 := by
  have e : Heun.euler R (Heun.euler R F) = X * (X * d⁄dX (d⁄dX F)) + X * d⁄dX F := by
    rw [euler_apply, euler_apply, Derivation.leibniz, derivative_X, smul_eq_mul, smul_eq_mul]; ring
  rw [IsHeun] at h
  rw [e, euler_apply]
  linear_combination X * h

/-- **Gauss's equation is a case of Heun's**: if `δ = α + β + 1 − γ` and `q = aαβ`, then the
singular point `a` drops out. -/
theorem IsHeun.gauss {a α β γ : R} {F : R⟦X⟧} (ha : IsUnit a) (h : IsHeun a (a * (α * β)) α β γ (α + β + 1 - γ) F) :
    X * (X - 1) * d⁄dX (d⁄dX F) + (C (α + β + 1) * X - C γ) * d⁄dX F + C (α * β) * F = 0 := by
  have hu : IsUnit (X - C a : R⟦X⟧) := by
    rw [PowerSeries.isUnit_iff_constantCoeff]; simpa using ha
  refine hu.mul_left_cancel ?_
  rw [IsHeun, show α + β + 1 - γ - (α + β + 1 - γ) = 0 by ring] at h
  simp only [map_zero, map_mul, map_sub, map_add, map_one] at h ⊢
  linear_combination h

end Heun
