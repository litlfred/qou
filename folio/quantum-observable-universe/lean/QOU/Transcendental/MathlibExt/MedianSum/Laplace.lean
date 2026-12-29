import QOU.Transcendental.MathlibExt.MedianSum.Laplace.HasSumLapKerSum

/-!
# The Laplace integral of a kernel sum

`lap B θ w = w⁻¹ ∫ e^{-u/w} B(u) du` along `arg u = θ`. The Laplace integral of a monomial `u^n /
n!`
is `w^n`, and the Laplace integral of a kernel sum is taken term by term.

Archimedean step: T2 lap_term
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- One term, in the coordinate `s = 1/t` of the ray `arg t = β` with `θ + β = π/2 + arg w`. -/
theorem lap_term (R : ℂ → ℂ) {lam : ℝ} (hl : 0 < lam) {m : ℕ} (hm : 0 < m) {θ β : ℝ} {w : ℂ}
    (hw : w ≠ 0) (h : θ + β = Real.pi / 2 + w.arg) (b : ℂ) :
    w⁻¹ * ∫ t in Ioi (0 : ℝ), lapIntg (fun u => b / (I * lam * m) * R (u / (I * lam * m))) θ w t =
      b * ∫ s in Ioi (0 : ℝ), exp (-(I * lam * m * exp (-(β * I)) * s)) *
        (exp (-(β * I)) * R (w * (exp (-(β * I)) * s))) := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have hwn : 0 < ‖w‖ := norm_pos_iff.2 hw
  have hc : 0 < lam * m * ‖w‖ := by positivity
  have he : exp (θ * I) * ‖w‖ = I * w * exp (-(β * I)) := by
    have h1 : (θ : ℂ) * I = Real.pi / 2 * I + w.arg * I + -(β * I) := by
      have : (θ : ℂ) = Real.pi / 2 + w.arg - β := by
        rw [← ofReal_ofNat, ← ofReal_div, ← ofReal_add, ← ofReal_sub]; congr 1; linarith
      rw [this]; ring
    rw [h1, exp_add, exp_add, exp_pi_div_two_mul_I]
    conv_rhs => rw [← norm_mul_exp_arg_mul_I w]
    ring
  have hl0 : (lam : ℂ) ≠ 0 := by exact_mod_cast hl.ne'
  have hm0 : (m : ℂ) ≠ 0 := by exact_mod_cast hm.ne'
  have hw1 : (‖w‖ : ℂ) ≠ 0 := by exact_mod_cast hwn.ne'
  have h2 := integral_comp_mul_left_Ioi
    (lapIntg (fun u => b / (I * lam * m) * R (u / (I * lam * m))) θ w) 0 hc
  rw [mul_zero] at h2
  have h3 : ∫ t in Ioi (0 : ℝ), lapIntg (fun u => b / (I * lam * m) * R (u / (I * lam * m))) θ w t =
      ((lam * m * ‖w‖ : ℝ) : ℂ) * ∫ s in Ioi (0 : ℝ),
        lapIntg (fun u => b / (I * lam * m) * R (u / (I * lam * m))) θ w (lam * m * ‖w‖ * s) := by
    rw [h2, real_smul, ← mul_assoc, ← ofReal_mul, mul_inv_cancel₀ hc.ne', ofReal_one, one_mul]
  rw [h3, ← mul_assoc, ← integral_const_mul, ← integral_const_mul]
  refine integral_congr_ae (.of_forall fun s => ?_)
  have e1 : (((lam * m * ‖w‖ * s : ℝ) : ℂ)) * exp (θ * I) =
      lam * m * s * (I * w * exp (-(β * I))) := by rw [← he]; push_cast; ring
  have e2 : exp (θ * I) = I * w * exp (-(β * I)) / ‖w‖ := by rw [← he]; field_simp
  simp only [lapIntg]
  rw [e1]
  have e3 : exp (θ * I) / w * ((lam * m * ‖w‖ * s : ℝ) : ℂ) = I * lam * m * exp (-(β * I)) * s := by
    rw [e2]; push_cast; field_simp
  have e4 : lam * m * s * (I * w * exp (-(β * I))) / (I * lam * m) = w * (exp (-(β * I)) * s) := by
    field_simp
  rw [e3, e4, e2]
  push_cast
  field_simp

end MathlibExt.MedianSum
