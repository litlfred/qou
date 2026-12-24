import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.HasDerivAtReCLiTwoExtOfReal

/-!
# `ComplexDilogarithmOnCut`, step 18 of 26: `hasDerivAt_inversionCombo`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T1 hasDerivAt_inversionCombo
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- **The inversion combination is locally constant on `(1,∞)`.**

    G(x) := Re cLiTwoExt(x) + Re cLiTwoExt(1/x) + ½·log²x

has `G' = 0`. The three derivatives are `−log(x−1)/x`, `(log(x−1) − log x)/x` and
`log x / x`, and they cancel identically. Route 35 G3 measures `G ≡ π²/3`. -/
theorem hasDerivAt_inversionCombo {x : ℝ} (hx : 1 < x) :
    HasDerivAt (fun s : ℝ => (cLiTwoExt ((s : ℝ) : ℂ)).re
        + (cLiTwoExt (((1 / s : ℝ)) : ℂ)).re + Real.log s ^ 2 / 2) 0 x := by
  have hx0 : 0 < x := lt_trans zero_lt_one hx
  have hxne : x ≠ 0 := ne_of_gt hx0
  have hx1 : x ≠ 1 := ne_of_gt hx
  -- first term
  have h1 := hasDerivAt_re_cLiTwoExt_ofReal hx0 hx1
  -- second term, through `s ↦ 1/s`
  have hinv : HasDerivAt (fun s : ℝ => 1 / s) (-(x ^ 2)⁻¹) x := by
    simpa [one_div] using hasDerivAt_inv hxne
  have hinvpos : (0 : ℝ) < 1 / x := by positivity
  have hinvne : (1 / x) ≠ 1 := by
    intro h
    have : x = 1 := by field_simp at h; linarith
    exact hx1 this
  have h2raw := (hasDerivAt_re_cLiTwoExt_ofReal hinvpos hinvne).comp x hinv
  -- third term
  have hlog : HasDerivAt Real.log x⁻¹ x := Real.hasDerivAt_log hxne
  have h3 : HasDerivAt (fun s : ℝ => Real.log s ^ 2 / 2) (Real.log x / x) x := by
    have := (hlog.pow 2).div_const 2
    refine this.congr_deriv ?_
    field_simp
    ring
  -- the three cancel
  have hsum := (h1.add h2raw).add h3
  refine hsum.congr_deriv ?_
  have hx1' : (0 : ℝ) < x - 1 := by linarith
  have hlog1x : Real.log (1 - x) = Real.log (x - 1) := by
    rw [← Real.log_neg_eq_log]
    congr 1
    ring
  have hloginv : Real.log (1 - 1 / x) = Real.log (x - 1) - Real.log x := by
    have : (1 : ℝ) - 1 / x = (x - 1) / x := by field_simp
    rw [this, Real.log_div (ne_of_gt hx1') hxne]
  rw [hlog1x, hloginv]
  field_simp
  ring

/-! ## Pinning the constant: `cLiTwoExt 1 = π²/6` -/

end QOU.MathlibExt
