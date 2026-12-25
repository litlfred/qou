import QOU.Transcendental.MathlibExt.QGamma
import QOU.Transcendental.MathlibExt.QGammaClassicalLimit
import QOU.Transcendental.MathlibExt.VitaliPorter

/-!
# `QGammaClassicalLimitComplex`, step 1 of 8: `norm_qGamma_le`

One archimedean step per module; the overview is in `QGammaClassicalLimitComplex.lean`.

Archimedean step: T1 norm_qGamma_le
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower MathlibExt.QGamma

variable {q : ℝ}

/-- `|Γ_q(s)| ≤ Γ_q(re s)`: the Jackson weights are positive. -/
theorem norm_qGamma_le (h0 : 0 < q) (h1 : q < 1) {s : ℂ} (hs : 0 < s.re) :
    ‖qGamma q s‖ ≤ qGammaReal q s.re := by
  have hc := hasSum_jackson (𝕜 := ℂ) (norm_q_lt h0 h1) (norm_cpow_q_lt h0 h1 hs)
  have hr := hasSum_real h0 h1 hs
  have hcast : ∀ n : ℕ, pochInf (q : ℂ) ((q : ℂ) ^ (n + 1)) = ((pochInf q (q ^ (n + 1)) : ℝ) : ℂ) :=
    fun n => by
      rw [pochInf_eq_tsum_eulerTerm (norm_q_lt h0 h1), pochInf_eq_tsum_eulerTerm (norm_lt h0 h1),
        Complex.ofReal_tsum]
      refine tsum_congr fun k => ?_
      simp [eulerTerm, qPoch]
  have hw : ∀ n : ℕ, 0 < pochInf q (q ^ (n + 1)) := fun n =>
    pochInf_pos h0 h1 (by positivity) (pow_lt_one₀ h0.le h1 (Nat.succ_ne_zero n))
  have hn : ∀ n : ℕ, ‖((q : ℂ) ^ s) ^ n * pochInf (q : ℂ) ((q : ℂ) ^ (n + 1))‖ =
      (q ^ s.re) ^ n * pochInf q (q ^ (n + 1)) := fun n => by
    rw [hcast, norm_mul, norm_pow, norm_cpow_q h0, Complex.norm_real,
      Real.norm_of_nonneg (hw n).le]
  rw [qGamma, qGammaReal, norm_mul, Complex.norm_cpow_eq_rpow_re_of_pos (by linarith)]
  have hre : (1 - s).re = 1 - s.re := by simp
  rw [hre, ← hc.tsum_eq, ← hr.tsum_eq]
  refine mul_le_mul_of_nonneg_left ?_ (Real.rpow_nonneg (by linarith) _)
  refine tsum_of_norm_bounded hr.summable.hasSum fun n => (hn n).le

end MathlibExt.QGammaClassicalLimit
