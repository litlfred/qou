import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.LogOneSubInvAddLogNeg

/-!
# `ComplexDilogarithmInversion`, step 4 of 11: `hasDerivAt_invCombo`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmInversion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_invCombo
-/

namespace QOU.MathlibExt

open Complex Filter Topology

/-! ## The inversion combination and its constancy -/

/-- `invCombo w = Li₂(w) + Li₂(1/w) + ½·log(−w)²`. Constant on `ℂ ∖ [0,∞)`. -/
noncomputable def invCombo (w : ℂ) : ℂ :=
  cLiTwoExt w + cLiTwoExt w⁻¹ + Complex.log (-w) ^ 2 / 2

/-- **The derivative of the inversion combination vanishes on `ℂ ∖ [0,∞)`.**

Three derivatives, each already in the tree or in Mathlib, whose sum is
`(−log(1−w) + log(1−1/w) + log(−w))/w`. The bracket vanishes by
`log_one_sub_inv_add_log_neg`, and that is the entire content. -/
theorem hasDerivAt_invCombo {w : ℂ} (hw : w ∈ invDomain) : HasDerivAt invCombo 0 w := by
  have hw0 : w ≠ 0 := ne_zero_of_mem_invDomain hw
  have hnc : w ∈ notCut := mem_notCut_of_mem_invDomain hw
  have hwi : w⁻¹ ∈ invDomain := inv_mem_invDomain hw
  have hnci : w⁻¹ ∈ notCut := mem_notCut_of_mem_invDomain hwi
  have hwi0 : w⁻¹ ≠ 0 := inv_ne_zero hw0
  have hs2 : -w ∈ Complex.slitPlane := neg_mem_slitPlane_of_mem_invDomain hw
  have d1 : HasDerivAt cLiTwoExt (-(Complex.log (1 - w) / w)) w :=
    hasDerivAt_cLiTwoExt' hnc hw0
  have d2 : HasDerivAt (fun z : ℂ => cLiTwoExt z⁻¹)
      (-(Complex.log (1 - w⁻¹) / w⁻¹) * -(w ^ 2)⁻¹) w :=
    (hasDerivAt_cLiTwoExt' hnci hwi0).comp w (hasDerivAt_inv hw0)
  have dneg : HasDerivAt (fun z : ℂ => -z) (-1 : ℂ) w := (hasDerivAt_id w).neg
  have dlog : HasDerivAt (fun z : ℂ => Complex.log (-z)) (-1 / -w) w := dneg.clog hs2
  have d3 : HasDerivAt (fun z : ℂ => Complex.log (-z) ^ 2 / 2)
      (2 * Complex.log (-w) ^ 1 * (-1 / -w) / 2) w := (dlog.pow 2).div_const 2
  have hval : -(Complex.log (1 - w) / w)
      + -(Complex.log (1 - w⁻¹) / w⁻¹) * -(w ^ 2)⁻¹
      + 2 * Complex.log (-w) ^ 1 * (-1 / -w) / 2 = 0 := by
    rw [← log_one_sub_inv_add_log_neg hw]
    field_simp
    ring
  have := (d1.add d2).add d3
  rwa [hval] at this

end QOU.MathlibExt
