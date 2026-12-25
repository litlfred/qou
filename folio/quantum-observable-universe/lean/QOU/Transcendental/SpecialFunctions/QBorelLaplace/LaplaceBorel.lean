import QOU.Transcendental.SpecialFunctions.QBorelLaplace.HasSumBorel
import QOU.Transcendental.SpecialFunctions.QBorelLaplace.ThetaMulZpow
import QOU.Transcendental.SpecialFunctions.QBorelLaplace.ThetaMulQ
import QOU.Transcendental.SpecialFunctions.QBorelLaplace.ThetaInv
import QOU.Transcendental.SpecialFunctions.QBorelLaplace.PochZMulPochInf

/-!
# The `q`-Laplace transform of the `q`-Borel transform of `₁ψ₀`

By the shift rule of the theta function the sum over the spiral `λ q^ℤ` is again Ramanujan's sum, for
`₁ψ₁(-λ; 0; q, 1/(ax))`.

Archimedean step: T3 hasSum_laplaceTerm_borelSum
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QBorelLaplace

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe MathlibExt.QEulerSeries

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- The `q`-Laplace transform of `borelSum` in closed form. -/
theorem hasSum_laplaceTerm_borelSum {q : Aˣ} (hq : ‖(q : A)‖ < 1) (a l x : Aˣ)
    (ha : ∀ j : ℕ, IsUnit (1 - ((q ^ (j + 1) * a⁻¹ : Aˣ) : A)))
    (hl : ∀ k : ℤ, IsUnit (1 + ((l * q ^ k : Aˣ) : A)))
    (hx : ∀ k : ℤ, IsUnit (1 + ((x * l⁻¹ * q ^ k : Aˣ) : A)))
    (hax : ‖(((a * x)⁻¹ : Aˣ) : A)‖ < 1) :
    HasSum (laplaceTerm q l (borelSum q a) x)
      (pochInf (q : A) q * theta q (a * q * l) * theta q (a * x * l⁻¹) *
        Ring.inverse (pochInf (q : A) ((q * a⁻¹ : Aˣ) : A) * theta q (q * l) * theta q (x * l⁻¹) *
          pochInf (q : A) (((a * x)⁻¹ : Aˣ) : A))) := by
  have uθ : ∀ y : Aˣ, (∀ k : ℤ, IsUnit (1 + ((y * q ^ k : Aˣ) : A))) →
      IsUnit (pochInf (q : A) ((-y : Aˣ) : A)) ∧ IsUnit (pochInf (q : A) ((q * (-y)⁻¹ : Aˣ) : A)) ∧
      (∀ j : ℕ, IsUnit (1 - ((q ^ (j + 1) * (-y)⁻¹ : Aˣ) : A))) := fun y hy => by
    have h3 : ∀ j : ℕ, IsUnit (1 - ((q ^ (j + 1) * (-y)⁻¹ : Aˣ) : A)) := fun j => by
      have h : (1 - ((q ^ (j + 1) * (-y)⁻¹ : Aˣ) : A)) = ((q ^ (j + 1) * y⁻¹ : Aˣ) : A) *
          (1 + ((y * q ^ (-((j + 1 : ℕ) : ℤ)) : Aˣ) : A)) := by
        rw [mul_add, mul_one, ← Units.val_mul]
        have : q ^ (j + 1) * y⁻¹ * (y * q ^ (-((j + 1 : ℕ) : ℤ))) = 1 := by
          rw [mul_assoc, inv_mul_cancel_left, zpow_neg, zpow_natCast, mul_inv_cancel]
        rw [this, inv_neg, mul_neg, Units.val_neg, Units.val_one]; ring
      rw [h]; exact (Units.isUnit _).mul (hy _)
    refine ⟨isUnit_pochInf_of_factors hq fun i => ?_, isUnit_pochInf_of_factors hq fun i => ?_, h3⟩
    · have := hy i
      rw [zpow_natCast, Units.val_mul, Units.val_pow_eq_pow_val] at this
      rwa [Units.val_neg, neg_mul, sub_neg_eq_add]
    · have := h3 i
      rwa [pow_succ', mul_right_comm, Units.val_mul, Units.val_pow_eq_pow_val] at this
  have hqq : IsUnit (pochInf (q : A) (q : A)) := (isUnit_pochInf hq hq).1
  have uth : ∀ y : Aˣ, (∀ k : ℤ, IsUnit (1 + ((y * q ^ k : Aˣ) : A))) → IsUnit (theta q y) :=
    fun y hy => by
      rw [theta]; exact (hqq.mul (uθ y hy).1).mul (uθ y hy).2.1
  have uA : IsUnit (pochInf (q : A) ((q * a⁻¹ : Aˣ) : A)) :=
    isUnit_pochInf_of_factors hq fun i => by
      have := ha i
      rwa [pow_succ', mul_right_comm, Units.val_mul, Units.val_pow_eq_pow_val] at this
  obtain ⟨ul1, ul2, ul3⟩ := uθ l hl
  have uX := uth _ hx
  have uZ : IsUnit (pochInf (q : A) (((a * x)⁻¹ : Aˣ) : A)) := (isUnit_pochInf hq hax).1
  have uL := uth _ hl
  -- `θ(l/x)` and its shifts
  have hinv : theta q (l * x⁻¹) = ((l * x⁻¹ : Aˣ) : A) * theta q (x * l⁻¹) := by
    rw [theta_inv hq (l * x⁻¹), mul_inv, inv_inv, mul_comm l⁻¹ x]
  have uLX : IsUnit (theta q (l * x⁻¹)) := by rw [hinv]; exact (Units.isUnit _).mul uX
  have hbneg := isUnit_neg_pow ul3
  have hR := (ramanujan_b_zero (z := (a * x)⁻¹) hq hax (-l) hbneg).mul_left
    (theta q (a * l) * Ring.inverse (theta q (l * x⁻¹)) * Ring.inverse (pochInf (q : A) ((q * a⁻¹ : Aˣ) : A))
      * Ring.inverse (pochInf (q : A) ((-l : Aˣ) : A)) *
      Ring.inverse (pochInf (q : A) ((q * (-l)⁻¹ : Aˣ) : A)))
  have e1 := Ring.mul_inverse_cancel _ uA
  have e2 := Ring.mul_inverse_cancel _ ul1
  have e3 := Ring.mul_inverse_cancel _ ul2
  convert hR using 1
  · funext n
    have t1 := theta_mul_zpow hq (a * l) n
    have t2 := theta_mul_zpow hq (l * x⁻¹) n
    have t3 := pochZ_mul_pochInf hq (-l) hbneg n
    have hs : thetaTerm q (l * x⁻¹) n = thetaTerm q (a * l) n * ((((a * x)⁻¹) ^ n : Aˣ) : A) := by
      unfold thetaTerm
      rw [← Units.val_mul, mul_assoc, ← mul_zpow]; congr 3
      rw [mul_inv, mul_comm a l, mul_assoc, mul_inv_cancel_left]
    have u3 : IsUnit (pochInf (q : A) ((-l * q ^ n : Aˣ) : A)) :=
      isUnit_of_mul_isUnit_right (by rw [t3]; exact ul1)
    have u4 : IsUnit (theta q (l * x⁻¹ * q ^ n)) :=
      isUnit_of_mul_isUnit_left (by rw [t2]; exact uLX)
    have f1 := Ring.mul_inverse_cancel _ u3
    have f2 := Ring.mul_inverse_cancel _ u4
    have f3 := Ring.mul_inverse_cancel _ uLX
    unfold laplaceTerm borelSum
    rw [show l * q ^ n * x⁻¹ = l * x⁻¹ * q ^ n from mul_right_comm _ _ _, ← mul_assoc a l,
      ← neg_mul, Ring.mul_inverse_rev]
    have g1 : Ring.inverse (theta q (l * x⁻¹ * q ^ n))
        = thetaTerm q (l * x⁻¹) n * Ring.inverse (theta q (l * x⁻¹)) := by
      linear_combination (-(Ring.inverse (theta q (l * x⁻¹ * q ^ n)))) * f3
        - Ring.inverse (theta q (l * x⁻¹)) * Ring.inverse (theta q (l * x⁻¹ * q ^ n)) * t2
        + thetaTerm q (l * x⁻¹) n * Ring.inverse (theta q (l * x⁻¹)) * f2
    have g2 : Ring.inverse (pochInf (q : A) ((-l * q ^ n : Aˣ) : A))
        = pochZ q (-l) n * Ring.inverse (pochInf (q : A) ((-l : Aˣ) : A)) := by
      linear_combination (-(Ring.inverse (pochInf (q : A) ((-l * q ^ n : Aˣ) : A)))) * e2
        - Ring.inverse (pochInf (q : A) ((-l : Aˣ) : A)) *
          Ring.inverse (pochInf (q : A) ((-l * q ^ n : Aˣ) : A)) * t3
        + pochZ q (-l) n * Ring.inverse (pochInf (q : A) ((-l : Aˣ) : A)) * f1
    rw [g1, g2, hs, ← t1]
    linear_combination (-(theta q (a * l * q ^ n) * thetaTerm q (a * l) n *
      Ring.inverse (theta q (l * x⁻¹)) * Ring.inverse (pochInf (q : A) ((q * a⁻¹ : Aˣ) : A)) *
      Ring.inverse (pochInf (q : A) ((-l : Aˣ) : A)) * pochZ q (-l) n *
      ((((a * x)⁻¹) ^ n : Aˣ) : A))) * e3
  · -- the closed forms agree
    have t4 : theta q (a * l) = ((a * l : Aˣ) : A) * theta q (a * q * l) := by
      rw [show a * q * l = a * l * q from mul_right_comm _ _ _, theta_mul_q hq, ← mul_assoc,
        Units.mul_inv, one_mul]
    have t5 : theta q l = (l : A) * theta q (q * l) := by
      rw [mul_comm q l, theta_mul_q hq, ← mul_assoc, Units.mul_inv, one_mul]
    have t6 : theta q l = pochInf (q : A) q * pochInf (q : A) ((-l : Aˣ) : A) *
        pochInf (q : A) ((q * (-l)⁻¹ : Aˣ) : A) := rfl
    rw [t5] at t6
    have t7 : theta q (-(-l * (a * x)⁻¹)) = ((l * (a * x)⁻¹ : Aˣ) : A) * theta q (a * x * l⁻¹) := by
      rw [neg_mul, neg_neg, theta_inv hq (l * (a * x)⁻¹), show (l * (a * x)⁻¹)⁻¹ = a * x * l⁻¹ by
        rw [mul_inv, inv_inv, mul_comm]]
    have uqL : IsUnit (theta q (q * l)) :=
      isUnit_of_mul_isUnit_right (by rw [← t5]; exact uL)
    have k1 := Ring.mul_inverse_cancel _ uqL
    have k2 := Ring.mul_inverse_cancel _ uX
    have k3 := Ring.mul_inverse_cancel _ uLX
    have g1 : Ring.inverse (theta q (l * x⁻¹)) * ((l * x⁻¹ : Aˣ) : A)
        = Ring.inverse (theta q (x * l⁻¹)) := by
      rw [hinv] at k3 ⊢
      linear_combination (-(Ring.inverse (((l * x⁻¹ : Aˣ) : A) * theta q (x * l⁻¹)) *
        ((l * x⁻¹ : Aˣ) : A))) * k2 + Ring.inverse (theta q (x * l⁻¹)) * k3
    have g2 : Ring.inverse (pochInf (q : A) ((-l : Aˣ) : A)) *
        Ring.inverse (pochInf (q : A) ((q * (-l)⁻¹ : Aˣ) : A)) * (l : A)
        = pochInf (q : A) q * Ring.inverse (theta q (q * l)) := by
      linear_combination (-(Ring.inverse (pochInf (q : A) ((-l : Aˣ) : A)) *
        Ring.inverse (pochInf (q : A) ((q * (-l)⁻¹ : Aˣ) : A)) * (l : A))) * k1
        + (Ring.inverse (pochInf (q : A) ((-l : Aˣ) : A)) *
        Ring.inverse (pochInf (q : A) ((q * (-l)⁻¹ : Aˣ) : A)) * Ring.inverse (theta q (q * l))) * t6
        + (pochInf (q : A) q * Ring.inverse (theta q (q * l)) *
          pochInf (q : A) ((q * (-l)⁻¹ : Aˣ) : A) *
          Ring.inverse (pochInf (q : A) ((q * (-l)⁻¹ : Aˣ) : A))) * e2
        + pochInf (q : A) q * Ring.inverse (theta q (q * l)) * e3
    have g3 : ((a * l : Aˣ) : A) * ((l * (a * x)⁻¹ : Aˣ) : A) = ((l * x⁻¹ : Aˣ) : A) * (l : A) := by
      rw [← Units.val_mul, ← Units.val_mul]; congr 1
      rw [mul_inv, show a * l * (l * (a⁻¹ * x⁻¹)) = (a * a⁻¹) * (l * x⁻¹ * l) by
        simp only [mul_comm, mul_left_comm, mul_assoc], mul_inv_cancel, one_mul]
    rw [t4, t7]
    simp only [Ring.mul_inverse_rev]
    rw [← g1]
    linear_combination (-(theta q (a * q * l) * theta q (a * x * l⁻¹) *
        Ring.inverse (pochInf (q : A) ((q * a⁻¹ : Aˣ) : A)) *
        Ring.inverse (pochInf (q : A) (((a * x)⁻¹ : Aˣ) : A)) * Ring.inverse (theta q (l * x⁻¹)))) *
      (((l * x⁻¹ : Aˣ) : A) * g2 + Ring.inverse (pochInf (q : A) ((-l : Aˣ) : A)) *
        Ring.inverse (pochInf (q : A) ((q * (-l)⁻¹ : Aˣ) : A)) * g3)

end QOU.SpecialFunctions.QBorelLaplace
