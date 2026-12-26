import QOU.Transcendental.SpecialFunctions.QBorelLaplace.SummableThetaTerm
import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfEqTsumEulerTerm
import QOU.Transcendental.MathlibExt.QEulerSeries.SummableRecTerm
import QOU.Transcendental.MathlibExt.QEulerSeries.SummableEulerTerm

/-!
# The theta series times the second Euler series

The double sum converges absolutely, so it can be sorted by the power of `z`; the inner sum is the
first Euler series.

Archimedean step: T3 hasSum_theta_mul
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QBorelLaplace

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe MathlibExt.QEulerSeries

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- The theta series at `-az` times `∑ zᵐ/(q; q)_m`, sorted by powers of `z`: the coefficient is given
by the first Euler series. -/
theorem hasSum_theta_mul {q z : Aˣ} (hq : ‖(q : A)‖ < 1) (hz : ‖(z : A)‖ < 1) (a : Aˣ) :
    HasSum (fun n : ℤ => thetaTerm q (-(a * z)) n * pochInf (q : A) ((q ^ (1 - n) * a⁻¹ : Aˣ) : A))
      ((∑' n, thetaTerm q (-(a * z)) n) * ∑' m, recTerm (q : A) (z : A) m) := by
  have s1 := summable_thetaTerm hq (-(a * z))
  have s2 : Summable fun m => ‖recTerm (q : A) (z : A) m‖ := summable_recTerm hq hz
  have h := s1.of_norm.hasSum.mul s2.of_norm.hasSum (summable_mul_of_summable_norm s1 s2)
  let e : ℤ × ℕ ≃ ℤ × ℕ :=
    ⟨fun p => (p.1 - p.2, p.2), fun p => (p.1 + p.2, p.2), fun p => by simp, fun p => by simp⟩
  rw [← e.hasSum_iff] at h
  refine h.prod_fiberwise fun n => ?_
  rw [pochInf_eq_tsum_eulerTerm hq]
  refine ((summable_eulerTerm hq _).of_norm.hasSum.mul_left _).congr_fun fun m => ?_
  show thetaTerm q (-(a * z)) (n - m) * recTerm (q : A) z m = _
  unfold recTerm eulerTerm
  have key : thetaTerm q (-(a * z)) (n - m) * (z : A) ^ m = thetaTerm q (-(a * z)) n *
      ((-1) ^ m * (q : A) ^ tri m * ((q ^ (1 - n) * a⁻¹ : Aˣ) : A) ^ m) := by
    induction m with
    | zero => simp
    | succ m ih =>
      have h1 := thetaTerm_succ q (-(a * z)) (n - (m + 1 : ℕ))
      rw [show n - ((m + 1 : ℕ) : ℤ) + 1 = n - m by push_cast; ring] at h1
      have h2 : ((q ^ (n - ((m + 1 : ℕ) : ℤ)) * -(a * z) : Aˣ) : A)
          * ((q : A) ^ m * ((q ^ (1 - n) * a⁻¹ : Aˣ) : A)) = -(z : A) := by
        rw [← Units.val_pow_eq_pow_val, ← Units.val_mul, ← Units.val_mul, ← Units.val_neg]
        congr 1
        rw [mul_neg, neg_mul]; congr 1
        have : q ^ (n - ((m + 1 : ℕ) : ℤ)) * (a * z) * (q ^ m * (q ^ (1 - n) * a⁻¹))
            = q ^ (n - ((m + 1 : ℕ) : ℤ)) * q ^ (m : ℤ) * q ^ (1 - n) * (a * a⁻¹) * z := by
          rw [zpow_natCast]; simp only [mul_comm, mul_left_comm, mul_assoc]
        rw [this, ← zpow_add, ← zpow_add,
          show n - ((m + 1 : ℕ) : ℤ) + m + (1 - n) = 0 by push_cast; ring, zpow_zero,
          mul_inv_cancel, one_mul, one_mul]
      rw [h1] at ih
      rw [tri_succ, pow_add, pow_succ, pow_succ, pow_succ]
      linear_combination (-(q : A) ^ m * ((q ^ (1 - n) * a⁻¹ : Aˣ) : A)) * ih
        + ((thetaTerm q (-(a * z)) (n - (m + 1 : ℕ)) * (z : A) ^ m)) * h2
  linear_combination Ring.inverse (qPoch (q : A) m) * key

end QOU.SpecialFunctions.QBorelLaplace
