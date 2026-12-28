import QOU.Transcendental.MathlibExt.PowerStateIntegral.Defs

/-!
# The decay of the integrand on a line

One step of `PowerStateIntegral.lean`.

Upwards `φ_b` is bounded and the Gaussian decays; downwards `φ_b` is bounded by the Gaussian `gauss`.

Archimedean step: T3 powKernel_le
-/

set_option autoImplicit false

namespace Complex.Faddeev

/-- The two bounds of `extension` at one point give exponential decay of the kernel there. -/
theorem powKernel_le {A D : ℕ} {b ζ : ℂ} {C x y d : ℝ}
    (hA : d ≤ A * ((b + b⁻¹).re / 2 - x) + ζ.re) (hD : d ≤ D * ((b + b⁻¹).re / 2 - x) - ζ.re)
    (h1 : 0 ≤ y → ‖extension b (x + y * I)‖ ≤ C)
    (h2 : y ≤ 0 → ‖extension b (x + y * I)‖ ≤ C * ‖gauss b (x + y * I)‖) :
    ‖powKernel A D b ζ (x + y * I)‖ ≤
      C ^ (A + D) * powConst A D b ζ x * Real.exp (-(2 * Real.pi * d * |y|)) := by
  have hpi := Real.pi_pos
  unfold powKernel powConst
  obtain ⟨G, hG⟩ : ∃ G, G = ‖exp (Real.pi * I * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 6))‖ := ⟨_, rfl⟩
  have hG0 : 0 ≤ G := hG ▸ norm_nonneg _
  set Qr := (b + b⁻¹).re
  set Qi := (b + b⁻¹).im
  have hC : 0 ≤ C ∨ y < 0 := (le_or_gt 0 y).imp (fun h => (norm_nonneg _).trans (h1 h)) id
  have n3 : ‖gauss b (x + y * I)‖ = G * Real.exp (-(Real.pi * (2 * x * y - Qr * y - Qi * x))) := by
    rw [gauss, show Real.pi * I * ((x + y * I : ℂ) ^ 2 - (b + b⁻¹) * (x + y * I) + (b ^ 2 + b⁻¹ ^ 2 + 3) / 6) =
      Real.pi * I * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 6) + Real.pi * I * ((x + y * I : ℂ) ^ 2 - (b + b⁻¹) * (x + y * I)) by
        ring, exp_add, norm_mul, ← hG]
    congr 1
    rw [norm_exp]; congr 1; simp [sq, Qr, Qi]; ring
  have n1 : ‖exp (-(A * (Real.pi * I * ((x + y * I : ℂ) ^ 2 - (b + b⁻¹) * (x + y * I)))))‖ =
      Real.exp (A * (Real.pi * (2 * x * y - Qr * y - Qi * x))) := by
    rw [norm_exp]; congr 1; simp [sq, Qr, Qi]; left; ring
  have n2 : ‖exp (2 * Real.pi * I * ζ * (x + y * I : ℂ))‖ =
      Real.exp (-(2 * Real.pi * (ζ.re * y + ζ.im * x))) := by
    rw [norm_exp]; congr 1; simp; ring
  rw [norm_mul, norm_mul, n1, n2, norm_pow, ← hG, mul_assoc, ← Real.exp_add]
  have xq : |Qi * x| ≤ |x| * |Qi| := by rw [abs_mul, mul_comm]
  have xz : |ζ.im * x| ≤ |x| * |ζ.im| := by rw [abs_mul, mul_comm]
  have xq' := abs_le.1 xq
  have xz' := abs_le.1 xz
  have A0 : (0 : ℝ) ≤ A := A.cast_nonneg
  have D0 : (0 : ℝ) ≤ D := D.cast_nonneg
  have q0 : 0 ≤ Real.pi * (|x| * |Qi|) := by positivity
  have q1 : 0 ≤ Real.pi * (|x| * |Qi| + Qi * x) := mul_nonneg hpi.le (by linarith)
  have q2 : 0 ≤ Real.pi * (|x| * |Qi| - Qi * x) := mul_nonneg hpi.le (by linarith)
  have q3 : 0 ≤ Real.pi * (|x| * |ζ.im| + ζ.im * x) := mul_nonneg hpi.le (by linarith)
  have q1' := mul_nonneg A0 q1
  have q2' := mul_nonneg D0 q2
  have q0' := mul_nonneg D0 q0
  have q0'' := mul_nonneg A0 q0
  rcases le_total 0 y with hy | hy
  · have C0 := (norm_nonneg _).trans (h1 hy)
    refine (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg _) (h1 hy) _)
      (Real.exp_pos _).le).trans ?_
    rw [mul_assoc (C ^ (A + D)) ((1 + _) * _)]
    refine mul_le_mul_of_nonneg_left ?_ (pow_nonneg C0 _)
    rw [mul_assoc (1 + _), ← Real.exp_add]
    refine (Real.exp_le_exp.2 ?_).trans (le_mul_of_one_le_left (Real.exp_pos _).le
      (by have := pow_nonneg hG0 (A + D); linarith))
    rw [abs_of_nonneg hy]
    have : Real.pi * y * (A * (2 * x - Qr) - 2 * ζ.re + 2 * d) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (mul_nonneg hpi.le hy) (by linarith)
    linarith
  · have h2' := h2 hy
    have g0 : 0 < ‖gauss b (x + y * I)‖ := norm_pos_iff.2 (exp_ne_zero _)
    have C0 : 0 ≤ C := nonneg_of_mul_nonneg_left ((norm_nonneg _).trans h2') g0
    refine (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg _) h2' _)
      (Real.exp_pos _).le).trans ?_
    rw [mul_pow, n3, mul_pow G, ← Real.exp_nat_mul, mul_assoc (C ^ (A + D)) (G ^ (A + D) * _),
      mul_assoc (G ^ (A + D)), ← Real.exp_add, mul_assoc (C ^ (A + D)) ((1 + _) * _)]
    refine mul_le_mul_of_nonneg_left ?_ (pow_nonneg C0 _)
    rw [mul_assoc (1 + _), ← Real.exp_add]
    refine mul_le_mul (by linarith) (Real.exp_le_exp.2 ?_) (Real.exp_pos _).le
      (by have := pow_nonneg hG0 (A + D); linarith)
    rw [abs_of_nonpos hy]
    have : Real.pi * -y * (D * (2 * x - Qr) + 2 * ζ.re + 2 * d) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (mul_nonneg hpi.le (neg_nonneg.2 hy)) (by linarith)
    push_cast
    linarith

end Complex.Faddeev
