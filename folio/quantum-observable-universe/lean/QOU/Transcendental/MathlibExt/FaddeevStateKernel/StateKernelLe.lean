import QOU.Transcendental.MathlibExt.FaddeevStateKernel.Defs

/-!
# `FaddeevStateKernel`, step 4 of 7: `stateKernel_le`

One archimedean step per module; the overview is in `FaddeevStateKernel.lean`.

Archimedean step: T2 stateKernel_le
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory Metric

/-- The two bounds of `extension` at one point give exponential decay of the kernel there. -/
theorem stateKernel_le {b ζ : ℂ} {C x y d : ℝ} (hd : d ≤ (b + b⁻¹).re / 2 - x - |ζ.re|)
    (h1 : 0 ≤ y → ‖extension b (x + y * I)‖ ≤ C)
    (h2 : y ≤ 0 → ‖extension b (x + y * I)‖ ≤ C * ‖gauss b (x + y * I)‖) :
    ‖stateKernel b ζ (x + y * I)‖ ≤
      C ^ 2 * kernelConst b ζ x * Real.exp (-(2 * Real.pi * d * |y|)) := by
  have hpi := Real.pi_pos
  unfold stateKernel kernelConst
  obtain ⟨G, hG⟩ : ∃ G, G = ‖exp (2 * (Real.pi * I * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 6)))‖ := ⟨_, rfl⟩
  have hG0 : 0 ≤ G := hG ▸ norm_nonneg _
  have n3 : ‖gauss b (x + y * I)‖ ^ 2 = G *
      Real.exp (-(2 * Real.pi * (2 * x * y - (b + b⁻¹).re * y - (b + b⁻¹).im * x))) := by
    have : gauss b (x + y * I) ^ 2 = exp (2 * (Real.pi * I * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 6))) *
        exp (2 * (Real.pi * I * ((x + y * I : ℂ) ^ 2 - (b + b⁻¹) * (x + y * I)))) := by
      rw [gauss, ← exp_nat_mul, ← exp_add]; congr 1; push_cast; ring
    rw [← norm_pow, this, norm_mul, hG]
    congr 1
    rw [norm_exp]; congr 1; simp [sq]; ring
  have n1 : ‖exp (-(Real.pi * I * ((x + y * I : ℂ) ^ 2 - (b + b⁻¹) * (x + y * I))))‖ =
      Real.exp (Real.pi * (2 * x * y - (b + b⁻¹).re * y - (b + b⁻¹).im * x)) := by
    rw [norm_exp]; congr 1; simp [sq]; ring
  have n2 : ‖exp (2 * Real.pi * I * ζ * (x + y * I : ℂ))‖ =
      Real.exp (-(2 * Real.pi * (ζ.re * y + ζ.im * x))) := by
    rw [norm_exp]; congr 1; simp; ring
  rw [norm_mul, norm_mul, n1, n2, norm_pow, ← hG, mul_assoc, ← Real.exp_add]
  set Qr := (b + b⁻¹).re
  set Qi := (b + b⁻¹).im
  have xq : |Qi * x| ≤ |x| * |Qi| := by rw [abs_mul, mul_comm]
  have xz : |ζ.im * x| ≤ |x| * |ζ.im| := by rw [abs_mul, mul_comm]
  have xq' := abs_le.1 xq
  have xz' := abs_le.1 xz
  have q1 : Real.pi * (|x| * |Qi| + Qi * x) ≥ 0 := by
    refine mul_nonneg hpi.le ?_; linarith
  have q2 : Real.pi * (|x| * |Qi| - Qi * x) ≥ 0 := by
    refine mul_nonneg hpi.le ?_; linarith
  have q3 : Real.pi * (|x| * |ζ.im| + ζ.im * x) ≥ 0 := by
    refine mul_nonneg hpi.le ?_; linarith
  have za := neg_abs_le ζ.re
  have zb := le_abs_self ζ.re
  rcases le_total 0 y with hy | hy
  · have hb := pow_le_pow_left₀ (norm_nonneg _) (h1 hy) 2
    refine (mul_le_mul_of_nonneg_right hb (Real.exp_pos _).le).trans ?_
    rw [mul_assoc (C ^ 2) ((1 + G) * _)]
    refine mul_le_mul_of_nonneg_left ?_ (sq_nonneg C)
    rw [mul_assoc (1 + G), ← Real.exp_add]
    refine (Real.exp_le_exp.2 ?_).trans (le_mul_of_one_le_left (Real.exp_pos _).le (by linarith))
    rw [abs_of_nonneg hy]
    have : Real.pi * y * (2 * x - Qr - 2 * ζ.re + 2 * d) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (mul_nonneg hpi.le hy) (by linarith)
    linarith
  · have hb := pow_le_pow_left₀ (norm_nonneg _) (h2 hy) 2
    refine (mul_le_mul_of_nonneg_right hb (Real.exp_pos _).le).trans ?_
    rw [mul_pow, n3, mul_assoc (C ^ 2) (G * _), mul_assoc G, ← Real.exp_add,
      mul_assoc (C ^ 2) ((1 + G) * _)]
    refine mul_le_mul_of_nonneg_left ?_ (sq_nonneg C)
    rw [mul_assoc (1 + G), ← Real.exp_add]
    refine mul_le_mul (by linarith) (Real.exp_le_exp.2 ?_) (Real.exp_pos _).le (by linarith)
    rw [abs_of_nonpos hy]
    have : Real.pi * -y * (2 * x - Qr + 2 * ζ.re + 2 * d) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (mul_nonneg hpi.le (neg_nonneg.2 hy)) (by linarith)
    linarith

end Complex.Faddeev
