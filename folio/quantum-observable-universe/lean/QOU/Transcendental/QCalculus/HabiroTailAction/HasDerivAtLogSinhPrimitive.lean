import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.HasDerivAtReCLiTwoExtOfReal

/-!
# A primitive of `ln(2 sinh s)`

From `d/dx Li₂(x) = -ln(1-x)/x` at `x = e^{-2s}` and the chain rule.

Archimedean step: T3 hasDerivAt_logSinhPrimitive
-/

namespace QOU.QBeta.HabiroTailAction

open Real QOU.MathlibExt

/-- The primitive `s²/2 + Li₂(e^{-2s})/2` of `ln(2 sinh s) = s + ln(1 - e^{-2s})` on `s > 0`. -/
noncomputable def logSinhPrimitive (s : ℝ) : ℝ :=
  s ^ 2 / 2 + (cLiTwoExt ((Real.exp (-2 * s) : ℝ) : ℂ)).re / 2

/-- `d/ds (s²/2 + Li₂(e^{-2s})/2) = ln(2 sinh s)` for `s > 0`. -/
theorem hasDerivAt_logSinhPrimitive {s : ℝ} (hs : 0 < s) :
    HasDerivAt logSinhPrimitive (Real.log (2 * Real.sinh s)) s := by
  have hu1 : Real.exp (-2 * s) < 1 := Real.exp_zero ▸ Real.exp_lt_exp.2 (by linarith)
  have hu : HasDerivAt (fun s : ℝ => Real.exp (-2 * s)) (Real.exp (-2 * s) * -2) s := by
    simpa using ((hasDerivAt_id s).const_mul (-2)).exp
  have h := (((hasDerivAt_pow 2 s).div_const 2).add
    (((hasDerivAt_re_cLiTwoExt_ofReal (Real.exp_pos _) hu1.ne).comp s hu).div_const 2))
  refine h.congr_deriv ?_
  have hsinh : 2 * Real.sinh s = Real.exp s * (1 - Real.exp (-2 * s)) := by
    rw [Real.sinh_eq, mul_sub, ← Real.exp_add, show s + -2 * s = -s by ring]; ring
  rw [hsinh, Real.log_mul (Real.exp_pos s).ne' (by linarith), Real.log_exp]
  have := (Real.exp_pos (-2 * s)).ne'
  field_simp
  ring

end QOU.QBeta.HabiroTailAction
