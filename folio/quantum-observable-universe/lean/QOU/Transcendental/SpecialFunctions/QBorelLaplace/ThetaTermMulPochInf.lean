import QOU.SpecialFunctions.QThetaTerm
import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfShift

/-!
# The coefficients in the sum of Ramanujan

Both sides satisfy `G(n+1) = (1 - a qⁿ) G(n)`.

Archimedean step: T3 thetaTerm_mul_pochInf
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QBorelLaplace

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe MathlibExt.QEulerSeries

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- `q^{n(n-1)/2} (-az)ⁿ (q^{1-n}/a; q)_∞ = (q/a; q)_∞ (a; q)_n zⁿ`. -/
theorem thetaTerm_mul_pochInf {q : Aˣ} (hq : ‖(q : A)‖ < 1) (a z : Aˣ)
    (ha : ∀ j : ℕ, IsUnit (1 - ((a * q ^ (-(j + 1 : ℤ)) : Aˣ) : A))) (n : ℤ) :
    thetaTerm q (-(a * z)) n * pochInf (q : A) ((q ^ (1 - n) * a⁻¹ : Aˣ) : A)
      = pochInf (q : A) ((q * a⁻¹ : Aˣ) : A) * pochZ q a n * ((z ^ n : Aˣ) : A) := by
  have h := eq_mul_pochZ q a (fun n => thetaTerm q (-(a * z)) n *
      pochInf (q : A) ((q ^ (1 - n) * a⁻¹ : Aˣ) : A) * ((z ^ (-n) : Aˣ) : A)) (fun n => ?_) ha n
  · simp only [thetaTerm, triZ, sub_zero, zpow_one, zpow_zero, mul_one, neg_zero, Units.val_one,
      zero_mul, Int.zero_ediv, one_mul] at h ⊢
    rw [← h, mul_assoc, ← Units.val_mul, ← zpow_add, neg_add_cancel, zpow_zero, Units.val_one,
      mul_one]
  · have h1 := pochInf_shift hq ((q ^ (-n) * a⁻¹ : Aˣ) : A)
    rw [← Units.val_mul, show q ^ (-n) * a⁻¹ * q = q ^ (1 - n) * a⁻¹ by
      rw [mul_right_comm, ← zpow_add_one]; congr 2; ring] at h1
    (try simp only)
    rw [show 1 - (n + 1) = -n by ring, h1, thetaTerm_succ]
    have h2 : ((q ^ n * -(a * z) : Aˣ) : A) * ((z ^ (-(n + 1)) : Aˣ) : A)
        = -(((a * q ^ n : Aˣ) : A) * ((z ^ (-n) : Aˣ) : A)) := by
      rw [← Units.val_mul, ← Units.val_mul, ← Units.val_neg]; congr 1
      rw [mul_neg, neg_mul]; congr 1
      rw [neg_add, zpow_add, zpow_neg_one]
      have : q ^ n * (a * z) * (z ^ (-n) * z⁻¹) = a * q ^ n * z ^ (-n) * (z * z⁻¹) := by
        simp only [mul_comm, mul_left_comm, mul_assoc]
      rw [this, mul_inv_cancel, mul_one]
    have h3 : ((a * q ^ n : Aˣ) : A) * ((q ^ (-n) * a⁻¹ : Aˣ) : A) = 1 := by
      rw [← Units.val_mul]
      have : a * q ^ n * (q ^ (-n) * a⁻¹) = (a * a⁻¹) * (q ^ n * q ^ (-n)) := by
        simp only [mul_comm, mul_left_comm, mul_assoc]
      rw [this, mul_inv_cancel, ← zpow_add, add_neg_cancel, zpow_zero, mul_one, Units.val_one]
    linear_combination (thetaTerm q (-(a * z)) n * (1 - ((q ^ (-n) * a⁻¹ : Aˣ) : A)) *
      pochInf (q : A) ((q ^ (1 - n) * a⁻¹ : Aˣ) : A)) * h2
      + (thetaTerm q (-(a * z)) n * pochInf (q : A) ((q ^ (1 - n) * a⁻¹ : Aˣ) : A)
        * ((z ^ (-n) : Aˣ) : A)) * h3

end QOU.SpecialFunctions.QBorelLaplace
