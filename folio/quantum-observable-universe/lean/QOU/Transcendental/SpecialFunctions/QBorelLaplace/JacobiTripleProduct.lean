import QOU.Transcendental.SpecialFunctions.QBorelLaplace.HasSumThetaMul
import QOU.Transcendental.SpecialFunctions.QBorelLaplace.ThetaSeriesShift
import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfMulTsumRecTerm
import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfSelfSplit
import QOU.Transcendental.MathlibExt.QEulerSeries.PochInfShift
import QOU.Transcendental.MathlibExt.QEulerSeries.IsUnitQPoch

/-!
# The Jacobi triple product in a commutative Banach ring

For `‖z‖ < 1` it is the case `a = 1` of `hasSum_theta_mul`, where the terms with `n ≥ 1` vanish. Both
sides change by the same factor under `z ↦ zq`, which gives every unit `z`.

Archimedean step: T3 tsum_thetaTerm_neg
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QBorelLaplace

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe MathlibExt.QEulerSeries

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- **The Jacobi triple product** in a commutative Banach ring:
`∑_{n ∈ ℤ} q^{n(n-1)/2} (-z)ⁿ = (q; q)_∞ (z; q)_∞ (q/z; q)_∞`. -/
theorem tsum_thetaTerm_neg {q : Aˣ} (hq : ‖(q : A)‖ < 1) (z : Aˣ) :
    (∑' n, thetaTerm q (-z) n) = pochInf (q : A) q * pochInf (q : A) z * pochInf (q : A) ((q * z⁻¹ : Aˣ) : A) := by
  have small : ∀ z : Aˣ, ‖(z : A)‖ < 1 → (∑' n, thetaTerm q (-z) n)
      = pochInf (q : A) q * pochInf (q : A) z * pochInf (q : A) ((q * z⁻¹ : Aˣ) : A) := by
    intro z hz
    have h := hasSum_theta_mul hq hz 1
    have hzero : ∀ n : ℕ, pochInf (q : A) ((q ^ (1 - ((n + 1 : ℕ) : ℤ)) * 1⁻¹ : Aˣ) : A) = 0 := by
      intro n
      induction n with
      | zero => rw [pochInf_shift hq]; simp
      | succ n ih =>
        rw [pochInf_shift hq, ← Units.val_mul, show q ^ (1 - ((n + 1 + 1 : ℕ) : ℤ)) * 1⁻¹ * q
          = q ^ (1 - ((n + 1 : ℕ) : ℤ)) * 1⁻¹ by
            rw [mul_right_comm, ← zpow_add_one]; congr 2, ih, mul_zero]
    have hneg : HasSum (fun k : ℕ => pochInf (q : A) q * eulerTerm (q : A) ((q * z⁻¹ : Aˣ) : A) k)
        ((∑' n, thetaTerm q (-(1 * z)) n) * ∑' m, recTerm (q : A) (z : A) m) := by
      have hinj : Function.Injective fun k : ℕ => (-(k : ℤ)) := fun a b h => by simpa using h
      refine ((hinj.hasSum_iff fun n hn => ?_).mpr h).congr_fun fun k => ?_
      · obtain ⟨m, rfl⟩ : ∃ m : ℕ, n = ((m + 1 : ℕ) : ℤ) := by
          rcases lt_or_ge 0 n with h0 | h0
          · exact ⟨(n - 1).toNat, by push_cast; omega⟩
          · exact absurd ⟨(-n).toNat, by simp only; omega⟩ hn
        rw [hzero, mul_zero]
      · simp only [Function.comp]
        rw [thetaTerm_neg, one_mul, inv_one, mul_one, eulerTerm]
        have h1 := pochInf_self_split hq k
        have h2 := Ring.mul_inverse_cancel _ (isUnit_qPoch hq k)
        have h3 : ((q ^ (1 - -(k : ℤ)) : Aˣ) : A) = (q : A) ^ (k + 1) := by
          rw [← Units.val_pow_eq_pow_val, ← zpow_natCast]; congr 2; push_cast; ring
        have h4 : ((q * (-z)⁻¹ : Aˣ) : A) ^ k = (-1) ^ k * ((q * z⁻¹ : Aˣ) : A) ^ k := by
          rw [← mul_pow]; congr 1
          rw [inv_neg, mul_neg, Units.val_neg]; ring
        rw [h3, h4]
        linear_combination ((-1) ^ k * (q : A) ^ tri k * ((q * z⁻¹ : Aˣ) : A) ^ k *
            Ring.inverse (qPoch (q : A) k)) * h1
          + ((-1) ^ k * (q : A) ^ tri k * ((q * z⁻¹ : Aˣ) : A) ^ k * pochInf (q : A) (q ^ (k + 1))) * h2
    have hE := ((summable_eulerTerm hq ((q * z⁻¹ : Aˣ) : A)).of_norm.hasSum.mul_left
      (pochInf (q : A) q))
    rw [← pochInf_eq_tsum_eulerTerm hq] at hE
    have h5 := hneg.unique hE
    rw [one_mul] at h5
    have h6 := pochInf_mul_tsum_recTerm hq hz
    linear_combination (pochInf (q : A) z) * h5 - (∑' n, thetaTerm q (-z) n) * h6
  have step : ∀ z : Aˣ, ((∑' n, thetaTerm q (-(z * q)) n) = pochInf (q : A) q * pochInf (q : A) ((z * q : Aˣ) : A)
        * pochInf (q : A) ((q * (z * q)⁻¹ : Aˣ) : A)) →
      (∑' n, thetaTerm q (-z) n) = pochInf (q : A) q * pochInf (q : A) z * pochInf (q : A) ((q * z⁻¹ : Aˣ) : A) := by
    intro z hz
    rw [← neg_mul, tsum_thetaTerm_mul_q hq, show q * (z * q)⁻¹ = z⁻¹ by
      rw [mul_inv, mul_left_comm, mul_inv_cancel, mul_one]] at hz
    have h1 := pochInf_shift hq (z : A)
    have h2 := pochInf_shift hq ((z⁻¹ : Aˣ) : A)
    rw [← Units.val_mul] at h1 h2
    rw [mul_comm z⁻¹ q] at h2
    have h3 : (z : A) * ((z⁻¹ : Aˣ) : A) = 1 := Units.mul_inv z
    rw [inv_neg, Units.val_neg] at hz
    rw [h2] at hz
    rw [h1]
    linear_combination (-(z : A)) * hz + (pochInf (q : A) q * pochInf (q : A) ((z * q : Aˣ) : A)
      * pochInf (q : A) ((q * z⁻¹ : Aˣ) : A) - (∑' n, thetaTerm q (-z) n)) * h3
  obtain ⟨N, hN⟩ : ∃ N : ℕ, ‖((z * q ^ N : Aˣ) : A)‖ < 1 := by
    have : Tendsto (fun N : ℕ => ‖(z : A) * (q : A) ^ N‖) atTop (𝓝 0) := by
      simpa using ((tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).const_mul (z : A)).norm
    obtain ⟨N, hN⟩ := (this.eventually (gt_mem_nhds one_pos)).exists
    exact ⟨N, by simpa using hN⟩
  have : ∀ N : ℕ, ∀ z : Aˣ, ‖((z * q ^ N : Aˣ) : A)‖ < 1 → (∑' n, thetaTerm q (-z) n)
      = pochInf (q : A) q * pochInf (q : A) z * pochInf (q : A) ((q * z⁻¹ : Aˣ) : A) := by
    intro N
    induction N with
    | zero => intro z hz; exact small z (by simpa using hz)
    | succ N ih => intro z hz; exact step z (ih (z * q) (by rwa [mul_assoc, ← pow_succ']))
  exact this N z hN

end QOU.SpecialFunctions.QBorelLaplace
