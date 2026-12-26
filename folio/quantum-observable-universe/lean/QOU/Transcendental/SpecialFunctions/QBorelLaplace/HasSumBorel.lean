import QOU.Transcendental.SpecialFunctions.QBorelLaplace.Defs
import QOU.Transcendental.SpecialFunctions.QBorelLaplace.RamanujanSum
import QOU.Transcendental.SpecialFunctions.QBorelLaplace.IsUnitPochInfOfFactors

/-!
# The `q`-Borel transform of `₁ψ₀`

Ramanujan's sum at `z = -ξ`.

Archimedean step: T3 hasSum_borel
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QBorelLaplace

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe MathlibExt.QEulerSeries

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- For `‖ξ‖ < 1` the `q`-Borel transform `∑_{n ∈ ℤ} cₙ q^{n(n-1)/2} ξⁿ` of `₁ψ₀(a; -; q, x) = ∑ cₙ xⁿ`
converges to `borelSum q a ξ`. -/
theorem hasSum_borel {q : Aˣ} (hq : ‖(q : A)‖ < 1) (a : Aˣ)
    (ha : ∀ j : ℕ, IsUnit (1 - ((q ^ (j + 1) * a⁻¹ : Aˣ) : A))) {ξ : Aˣ} (hξ : ‖(ξ : A)‖ < 1) :
    HasSum (fun n : ℤ => psiCoeff q a n * ((q ^ triZ n * ξ ^ n : Aˣ) : A)) (borelSum q a ξ) := by
  have hU : IsUnit (pochInf (q : A) ((q * a⁻¹ : Aˣ) : A)) :=
    isUnit_pochInf_of_factors hq fun i => by
      have := ha i
      rwa [pow_succ', mul_right_comm, Units.val_mul, Units.val_pow_eq_pow_val] at this
  have h := (ramanujan_b_zero (z := -ξ) hq (by simpa using hξ) a (isUnit_neg_pow ha)).mul_left
    (Ring.inverse (pochInf (q : A) ((q * a⁻¹ : Aˣ) : A)))
  have h2 := Ring.inverse_mul_cancel _ hU
  convert h using 1
  · funext n
    have e : (((-1) ^ n * q ^ triZ n : Aˣ)⁻¹ : Aˣ) * (q ^ triZ n * ξ ^ n) = (-ξ) ^ n := by
      rw [mul_inv, neg_eq_neg_one_mul ξ, mul_zpow, ← inv_zpow, inv_neg_one]
      have : (-1 : Aˣ) ^ n * (q ^ triZ n)⁻¹ * (q ^ triZ n * ξ ^ n)
        = (-1 : Aˣ) ^ n * ((q ^ triZ n)⁻¹ * q ^ triZ n) * ξ ^ n := by simp only [mul_assoc]
      rw [this, inv_mul_cancel, mul_one]
    rw [psiCoeff, mul_assoc, ← Units.val_mul, e]
    linear_combination (-(pochZ q a n * (((-ξ) ^ n : Aˣ) : A))) * h2
  · rw [borelSum, Ring.mul_inverse_rev, mul_neg, neg_neg]; ring

end QOU.SpecialFunctions.QBorelLaplace
