import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.HasDerivAtInvCombo

/-!
# `ComplexDilogarithmInversion`, step 5 of 11: `invCombo_eq`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmInversion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 invCombo_eq
-/

namespace QOU.MathlibExt

open Complex Filter Topology

/-- **The inversion identity, as a full complex equation on `ℂ ∖ [0,∞)`.**

Route 37 G2 checks it at 16 points — both half planes, the negative reals, both
sides of the cut, near the branch point, and far out — all chosen *off* the 5₂
arc configuration, so nothing peculiar to that locus can be carrying it.

The base point is `−1`, where both dilogarithm terms are `cLiTwoExt (−1) =
−π²/12` (`cLiTwoExt_neg_one`) and `log 1 = 0` kills the third. -/
theorem invCombo_eq {w : ℂ} (hw : w ∈ invDomain) :
    invCombo w = -((Real.pi ^ 2 / 6 : ℝ) : ℂ) := by
  have hconst : invCombo w = invCombo (-1) := by
    refine isOpen_invDomain.is_const_of_fderiv_eq_zero isPreconnected_invDomain
      (fun z hz => ((hasDerivAt_invCombo hz).differentiableAt).differentiableWithinAt)
      (fun z hz => ?_) hw neg_one_mem_invDomain
    simp only [Pi.zero_apply]
    rw [(hasDerivAt_invCombo hz).hasFDerivAt.fderiv]
    ext
    simp
  rw [hconst]
  have hinv : (-1 : ℂ)⁻¹ = -1 := by norm_num
  have hlog : Complex.log (-(-1 : ℂ)) = 0 := by norm_num
  simp only [invCombo, hinv, hlog, QOU.Archimedean.cLiTwoExt_neg_one]
  push_cast
  ring

end QOU.MathlibExt
