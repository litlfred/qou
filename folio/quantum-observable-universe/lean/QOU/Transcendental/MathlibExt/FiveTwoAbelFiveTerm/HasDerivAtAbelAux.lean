import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.HasDerivAtInnerRight

/-!
# `FiveTwoAbelFiveTerm`, step 7 of 16: `hasDerivAt_abelAux`

Split from `QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm`. Names and namespaces are unchanged.

Archimedean step: `hasDerivAt_abelAux`
-/

set_option autoImplicit false

namespace FiveTwoAbelFiveTerm
open QPochhammer DilogReflection FiveTwoRogersReflection
open Filter Topology
variable {x y : ℝ}

/-- **The derivative vanishes.** Every `log` the chain rule produces splits into
`log x, log (1-x), log y, log (1-y), log (1-xy)`; after that the whole expression
is a linear form in those five with rational coefficients, and each coefficient
is identically zero. -/
theorem hasDerivAt_abelAux (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    HasDerivAt (abelAux y) 0 x := by
  have hd : 0 < 1 - x * y := one_sub_mul_pos hx0 hx1 hy0 hy1
  have hdne : 1 - x * y ≠ 0 := ne_of_gt hd
  have hxy0 : 0 < x * y := mul_pos hx0 hy0
  have hxy1 : x * y < 1 := by nlinarith
  have hinv := mul_inv_cancel₀ hdne
  have hl0 : 0 < x * (1 - y) / (1 - x * y) := by
    simpa only [div_eq_mul_inv] using inner_left_pos hx0 hx1 hy0 hy1 hinv
  have hl1 : x * (1 - y) / (1 - x * y) < 1 := by
    simpa only [div_eq_mul_inv] using inner_left_lt_one hx0 hx1 hy0 hy1 hinv
  have hr0 : 0 < y * (1 - x) / (1 - x * y) := by
    simpa only [div_eq_mul_inv] using inner_right_pos hx0 hx1 hy0 hy1 hinv
  have hr1 : y * (1 - x) / (1 - x * y) < 1 := by
    simpa only [div_eq_mul_inv] using inner_right_lt_one hx0 hx1 hy0 hy1 hinv
  -- the five pieces
  have t1 := hasDerivAt_rogersL hx0 hx1
  have t2 : HasDerivAt (fun _ : ℝ => rogersL y) 0 x := hasDerivAt_const x _
  have t3 := (hasDerivAt_rogersL hxy0 hxy1).comp x ((hasDerivAt_id x).mul_const y)
  have t4 := (hasDerivAt_rogersL hl0 hl1).comp x (hasDerivAt_inner_left hdne)
  have t5 := (hasDerivAt_rogersL hr0 hr1).comp x (hasDerivAt_inner_right hdne)
  simp only [Function.comp_def, one_mul] at t3 t4 t5
  have h := (((t1.add t2).sub t3).sub t4).sub t5
  refine h.congr_deriv ?_
  -- split every log, and rewrite the two complements
  rw [log_inner_left hx0 hx1 hy0 hy1, log_one_sub_inner_left hx0 hx1 hy0 hy1,
    log_inner_right hx0 hx1 hy0 hy1, log_one_sub_inner_right hx0 hx1 hy0 hy1,
    (show 1 - x * (1 - y) / (1 - x * y) = (1 - x) / (1 - x * y) by
      simpa only [div_eq_mul_inv] using QOU.Core.PolylogArgumentAlgebra.one_sub_inner_left (mul_inv_cancel₀ hdne)),
    (show 1 - y * (1 - x) / (1 - x * y) = (1 - y) / (1 - x * y) by
      simpa only [div_eq_mul_inv] using QOU.Core.PolylogArgumentAlgebra.one_sub_inner_right (mul_inv_cancel₀ hdne)),
    Real.log_mul (ne_of_gt hx0) (ne_of_gt hy0)]
  have hx1' : (1 : ℝ) - x ≠ 0 := by linarith
  have hy1' : (1 : ℝ) - y ≠ 0 := by linarith
  field_simp
  ring

/-! ### Constancy on `(0,1)` -/

end FiveTwoAbelFiveTerm
