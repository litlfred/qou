import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.HasDerivAtInnerLeft

/-!
# `FiveTwoAbelFiveTerm`, step 6 of 16: `hasDerivAt_inner_right`

Split from `QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm`. Names and namespaces are unchanged.

Archimedean step: `hasDerivAt_inner_right`
-/

set_option autoImplicit false

namespace FiveTwoAbelFiveTerm
open QPochhammer DilogReflection FiveTwoRogersReflection
open Filter Topology
variable {x y : ℝ}

theorem hasDerivAt_inner_right (hd : 1 - x * y ≠ 0) :
    HasDerivAt (fun t : ℝ => y * (1 - t) / (1 - t * y))
      (y * (y - 1) / (1 - x * y) ^ 2) x := by
  have hn : HasDerivAt (fun t : ℝ => y * (1 - t)) (-y) x := by
    simpa using ((hasDerivAt_id x).const_sub 1).const_mul y
  have hdd : HasDerivAt (fun t : ℝ => 1 - t * y) (-y) x := by
    simpa using ((hasDerivAt_id x).mul_const y).const_sub 1
  have h := hn.div hdd hd
  convert h using 1
  field_simp
  ring

/-! ### The auxiliary function and its vanishing derivative -/

/-- The five-term expression, as a function of `x` with `y` held fixed. -/
noncomputable def abelAux (y : ℝ) : ℝ → ℝ := fun t =>
  rogersL t + rogersL y - rogersL (t * y)
    - rogersL (t * (1 - y) / (1 - t * y)) - rogersL (y * (1 - t) / (1 - t * y))

end FiveTwoAbelFiveTerm
