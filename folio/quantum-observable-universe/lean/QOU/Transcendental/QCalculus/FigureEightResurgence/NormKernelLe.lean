import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelEqExp

/-!
# The size of the integrand

One step of the chain in `FigureEightResurgence.lean`.

The absolute value of an exponential is the exponential of the real part.

Archimedean step: T3 norm_kernel_le
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- A pointwise bound of the real part of the exponent bounds the integrand. -/
theorem norm_kernel_le {b : ℝ} (hb : 0 < b) {y ω : ℝ} (hy : |y| < 1 + b ^ 2) {w : ℂ}
    (hw : 2 * b * w = 1 + b ^ 2 + y + ω * I) {M : ℝ → ℝ} (hM : IntegrableOn M (Ioi 0))
    (h : ∀ s : ℝ, 0 < s → y / (b ^ 2 * s ^ 2) - Real.sinh (y * s) * Real.cos (ω * s) /
      (s * Real.sinh (b ^ 2 * s) * Real.sinh s) ≤ M s) :
    ‖nrm b * Complex.Faddeev.stateKernel b 0 w‖ ≤ Real.exp (∫ s in Ioi (0 : ℝ), M s) := by
  have hτ : 0 < b ^ 2 := by positivity
  have hr : 2 * b * w.re = 1 + b ^ 2 + y := by
    have := congrArg re hw
    rw [show (2 * b * w : ℂ) = ((2 * b : ℝ) : ℂ) * w by push_cast; ring, re_ofReal_mul,
      show (1 + b ^ 2 + y + ω * I : ℂ) = ((1 + b ^ 2 + y : ℝ) : ℂ) + (ω : ℂ) * I by push_cast; ring,
      add_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero] at this
    exact this
  have hy' := abs_lt.1 hy
  have bb : b * b⁻¹ = 1 := mul_inv_cancel₀ hb.ne'
  have h0 : 0 < w.re := by
    have : 0 < b * w.re := by linarith
    exact (pos_iff_pos_of_mul_pos this).1 hb
  have h1 : w.re < b + b⁻¹ := by
    have : b * w.re < b * (b + b⁻¹) := by nlinarith
    exact lt_of_mul_lt_mul_left this hb.le
  rw [kernel_eq_exp hb h0 h1, show (2 * b * w - 1 - b ^ 2 : ℂ) = y + ω * I by rw [hw]; ring, norm_exp, neg_re]
  have rθ : ((y : ℂ) + ω * I).re = y := by simp
  obtain ⟨C, hC⟩ := expo_bound hτ (sub_pos.2 hy) (R := ‖(y : ℂ) + ω * I‖) (norm_nonneg _)
  have i : IntegrableOn (expo (b ^ 2) (y + ω * I)) (Ioi 0) := by
    refine ((integrable_inv_one_add_sq.const_mul C).integrableOn).mono' ?_
      ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun s hs =>
        hC _ le_rfl (by rw [rθ]; linarith) s hs))
    exact (by unfold expo; fun_prop : Measurable (expo (b ^ 2) (y + ω * I))).aestronglyMeasurable
  have re_eq : ∀ s : ℝ, (expo (b ^ 2) (y + ω * I) s).re =
      Real.sinh (y * s) * Real.cos (ω * s) / (s * Real.sinh (b ^ 2 * s) * Real.sinh s) - y / (b ^ 2 * s ^ 2) := by
    intro s
    unfold expo
    rw [sub_re, show (s * Real.sinh (b ^ 2 * s) * Real.sinh s : ℂ) =
      ((s * Real.sinh (b ^ 2 * s) * Real.sinh s : ℝ) : ℂ) by push_cast; ring, div_ofReal_re,
      show (((b ^ 2 : ℝ) : ℂ) * (s : ℂ) ^ 2) = ((b ^ 2 * s ^ 2 : ℝ) : ℂ) by push_cast; ring, div_ofReal_re, rθ,
      show ((y : ℂ) + ω * I) * s = ((y * s : ℝ) : ℂ) + ((ω * s : ℝ) : ℂ) * I by push_cast; ring,
      sinh_add, cosh_mul_I, sinh_mul_I, ← ofReal_sinh, ← ofReal_cos, ← ofReal_cosh, ← ofReal_sin]
    generalize Real.sinh (y * s) = p
    generalize Real.cosh (y * s) = q
    generalize Real.cos (ω * s) = u
    generalize Real.sin (ω * s) = v
    rw [show (p : ℂ) * u + q * (v * I) = ((p * u : ℝ) : ℂ) + ((q * v : ℝ) : ℂ) * I by push_cast; ring,
      add_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero]
  refine Real.exp_le_exp.2 ?_
  have e : (∫ s in Ioi (0 : ℝ), expo (b ^ 2) (y + ω * I) s).re =
      ∫ s in Ioi (0 : ℝ), (expo (b ^ 2) (y + ω * I) s).re := (reCLM.integral_comp_comm i).symm
  have ire : IntegrableOn (fun s => (expo (b ^ 2) (y + ω * I) s).re) (Ioi 0) := reCLM.integrable_comp i
  rw [e, ← integral_neg]
  refine setIntegral_mono_on ire.neg hM measurableSet_Ioi fun s hs => ?_
  have := h s hs
  rw [re_eq]; linarith

end QOU.QCalculus.FigureEightResurgence
