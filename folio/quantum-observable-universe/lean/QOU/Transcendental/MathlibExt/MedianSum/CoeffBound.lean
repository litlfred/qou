import QOU.Transcendental.MathlibExt.MedianSum.CoeffBound.NormCoeffLeOfCircle

/-!
# Cauchy's estimate for a `q`-series

If `f(z) = Σ a_n e^{2πinz}` on the upper half-plane and `|f| ≤ M` on the line `Im z = y`, then
`|a_n| ≤ M e^{2πny}`.

Archimedean step: T2 norm_coeff_le
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- **Cauchy's estimate** on the line `Im z = y`. -/
theorem norm_coeff_le {a : ℕ → ℂ} (ha : QCoeff a) {f : ℂ → ℂ}
    (hf : ∀ z : ℂ, 0 < z.im → HasSum (fun n : ℕ => a n * exp (2 * Real.pi * I * n * z)) (f z))
    {y M : ℝ} (hy : 0 < y) (hM : ∀ z : ℂ, z.im = y → ‖f z‖ ≤ M) (n : ℕ) :
    ‖a n‖ ≤ M * Real.exp (2 * Real.pi * y * n) := by
  have hlog : ∀ ρ : ℝ, 0 < ρ → ρ < 1 → Summable fun n : ℕ => ‖a n‖ * ρ ^ n := fun ρ h0 h1 => by
    have h2 : 0 < -Real.log ρ / (2 * Real.pi) :=
      div_pos (neg_pos.2 (Real.log_neg h0 h1)) (by positivity)
    refine (ha.summable _ h2).congr fun n => ?_
    congr 1
    have : -(2 * Real.pi * (-Real.log ρ / (2 * Real.pi)) * n) = n * Real.log ρ := by
      have := Real.pi_pos; field_simp
    rw [this, Real.exp_nat_mul, Real.exp_log h0]
  have h := norm_coeff_le_of_circle hlog (R := Real.exp (-(2 * Real.pi * y))) (M := M)
    (Real.exp_pos _) (by
      rw [← Real.exp_zero]
      exact Real.exp_lt_exp.2 (by have := mul_pos Real.pi_pos hy; linarith))
    (fun q hq => by
      have hq0 : q ≠ 0 := norm_pos_iff.1 (hq ▸ Real.exp_pos _)
      have h2pi : (2 * Real.pi * I : ℂ) ≠ 0 := two_pi_I_ne_zero
      set z : ℂ := log q / (2 * Real.pi * I) with hz
      have e1 : exp (2 * Real.pi * I * z) = q := by
        rw [hz, mul_div_cancel₀ _ h2pi, exp_log hq0]
      have e2 : z.im = y := by
        have h3 : ‖exp (2 * Real.pi * I * z)‖ = Real.exp (-(2 * Real.pi * z.im)) := by
          have := norm_qexp 1 z
          simpa using this
        rw [e1, hq, Real.exp_eq_exp] at h3
        have := Real.pi_pos
        nlinarith
      have h4 := (hf z (by rw [e2]; exact hy)).tsum_eq
      have h5 : ∑' n : ℕ, a n * q ^ n = f z := by
        rw [← h4]
        refine tsum_congr fun n => ?_
        rw [← e1, ← exp_nat_mul]; congr 2; ring
      rw [h5]; exact hM z e2) n
  rwa [← Real.exp_neg, neg_neg, ← Real.exp_nat_mul, mul_comm (n : ℝ)] at h

end MathlibExt.MedianSum
