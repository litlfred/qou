import QOU.Transcendental.MathlibExt.QGammaClassicalLimitComplex.TendstoQGammaOfRePos

/-!
# `QGammaClassicalLimitComplex`, step 6 of 8: `tendsto_qBracket_complex`

One archimedean step per module; the overview is in `QGammaClassicalLimitComplex.lean`.

Archimedean step: T1 tendsto_qBracket_complex
-/

set_option autoImplicit false

namespace MathlibExt.QGammaClassicalLimit

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower MathlibExt.QGamma

/-- `[s]_q → s` for complex `s`. -/
theorem tendsto_qBracket_complex (s : ℂ) :
    Tendsto (fun q : ℝ => (1 - (q : ℂ) ^ s) / (1 - q)) (𝓝[<] 1) (𝓝 s) := by
  have h1 : HasDerivAt (fun z : ℂ => z ^ s) (s * 1 ^ (s - 1)) ((1 : ℝ) : ℂ) := by
    have := (hasDerivAt_id (1 : ℂ)).cpow_const (c := s) (Or.inl (by simp))
    simpa using this
  have h2 := h1.comp_ofReal
  rw [Complex.one_cpow, mul_one] at h2
  have h3 := (hasDerivAt_iff_tendsto_slope.mp h2).mono_left
    (nhdsWithin_mono (1 : ℝ) (fun x (hx : x < 1) => hx.ne) : 𝓝[<] (1 : ℝ) ≤ _)
  refine h3.congr fun q => ?_
  rw [slope_def_module, Complex.ofReal_one, Complex.one_cpow, Complex.real_smul,
    Complex.ofReal_inv, Complex.ofReal_sub, Complex.ofReal_one, ← div_eq_inv_mul,
    ← neg_div_neg_eq, neg_sub, neg_sub]

end MathlibExt.QGammaClassicalLimit
