import QOU.Transcendental.MathlibExt.QGammaClassicalLimit.HasSumReal

/-!
# `QGammaClassicalLimit`, step 9 of 18: `qGammaReal_logConvex`

One archimedean step per module; the overview is in `QGammaClassicalLimit.lean`.

Archimedean step: T1 qGammaReal_logConvex
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower

variable {q : ℝ}

/-- **`Γ_q` is log-convex**: `Γ_q(ax + by) ≤ Γ_q(x)^a Γ_q(y)^b`, by Hölder on the Jackson sum. -/
theorem qGammaReal_logConvex (h0 : 0 < q) (h1 : q < 1) {x y a b : ℝ} (hx : 0 < x) (hy : 0 < y)
    (ha : 0 < a) (hb : 0 < b) (hab : a + b = 1) :
    qGammaReal q (a * x + b * y) ≤ qGammaReal q x ^ a * qGammaReal q y ^ b := by
  have hw : ∀ n : ℕ, 0 < pochInf q (q ^ (n + 1)) := fun n =>
    pochInf_pos h0 h1 (by positivity) (pow_lt_one₀ h0.le h1 (Nat.succ_ne_zero n))
  have hpos : ∀ (t : ℝ) (n : ℕ), 0 < (q ^ t) ^ n * pochInf q (q ^ (n + 1)) := fun t n =>
    mul_pos (pow_pos (Real.rpow_pos_of_pos h0 t) n) (hw n)
  have hinv : ∀ {c : ℝ}, 0 < c → ∀ (t : ℝ) (n : ℕ),
      (((q ^ t) ^ n * pochInf q (q ^ (n + 1))) ^ c) ^ (1 / c) =
        (q ^ t) ^ n * pochInf q (q ^ (n + 1)) := fun hc t n => by
    rw [← Real.rpow_mul (hpos t n).le, mul_one_div_cancel hc.ne', Real.rpow_one]
  have hpq : (1 / a).HolderConjugate (1 / b) := by
    refine Real.holderConjugate_iff.mpr ⟨?_, by simpa using hab⟩
    rw [lt_div_iff₀ ha]; linarith
  have H := Real.inner_le_Lp_mul_Lq_tsum_of_nonneg' hpq
    (f := fun n : ℕ => ((q ^ x) ^ n * pochInf q (q ^ (n + 1))) ^ a)
    (g := fun n : ℕ => ((q ^ y) ^ n * pochInf q (q ^ (n + 1))) ^ b)
    (fun n => Real.rpow_nonneg (hpos x n).le _) (fun n => Real.rpow_nonneg (hpos y n).le _)
    (by simpa only [hinv ha] using (hasSum_real h0 h1 hx).summable)
    (by simpa only [hinv hb] using (hasSum_real h0 h1 hy).summable)
  simp only [hinv ha, hinv hb, (hasSum_real h0 h1 hx).tsum_eq, (hasSum_real h0 h1 hy).tsum_eq,
    one_div_one_div] at H
  have hterm : ∀ n : ℕ, ((q ^ x) ^ n * pochInf q (q ^ (n + 1))) ^ a *
      ((q ^ y) ^ n * pochInf q (q ^ (n + 1))) ^ b =
      (q ^ (a * x + b * y)) ^ n * pochInf q (q ^ (n + 1)) := fun n => by
    have e1 : ∀ t : ℝ, (q ^ t) ^ n = q ^ (t * n) := fun t => by
      rw [Real.rpow_mul h0.le, Real.rpow_natCast]
    rw [e1, e1, e1, Real.mul_rpow (Real.rpow_nonneg h0.le _) (hw n).le,
      Real.mul_rpow (Real.rpow_nonneg h0.le _) (hw n).le, ← Real.rpow_mul h0.le,
      ← Real.rpow_mul h0.le, mul_mul_mul_comm, ← Real.rpow_add h0, ← Real.rpow_add (hw n), hab,
      Real.rpow_one]
    congr 2; ring
  simp only [hterm, (hasSum_real h0 h1 (by positivity : 0 < a * x + b * y)).tsum_eq] at H
  have hc : (0 : ℝ) < 1 - q := by linarith
  have hQ : ∀ {t : ℝ}, 0 < t → 0 ≤ pochInf q q / pochInf q (q ^ t) := fun ht =>
    (hasSum_real h0 h1 ht).nonneg fun n => (hpos _ n).le
  have e2 : (1 - q) ^ (1 - (a * x + b * y)) =
      ((1 - q) ^ (1 - x)) ^ a * ((1 - q) ^ (1 - y)) ^ b := by
    rw [← Real.rpow_mul hc.le, ← Real.rpow_mul hc.le, ← Real.rpow_add hc]
    congr 1; linear_combination (-1 : ℝ) * hab
  rw [qGammaReal, qGammaReal, qGammaReal, Real.mul_rpow (Real.rpow_nonneg hc.le _) (hQ hx),
    Real.mul_rpow (Real.rpow_nonneg hc.le _) (hQ hy), e2, mul_mul_mul_comm]
  exact mul_le_mul_of_nonneg_left H (by positivity)

end MathlibExt.QGammaClassicalLimit
