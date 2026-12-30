import QOU.Transcendental.MassTheory.AndersenMistegardBorel.AnalyticOrderAtProd

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `AndersenMistegardBorel`, step 3 of 17: `analyticAt_div_const`

Split from `QOU.Transcendental.MassTheory.AndersenMistegardBorel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AndersenMistegardBorel.lean`.

Archimedean step: T1 analyticAt_div_const
-/

namespace QOU.Mass.AndersenMistegard
open Complex Filter Asymptotics Finset
open scoped Real
section Poles

lemma analyticAt_div_const (c x : ℂ) : AnalyticAt ℂ (fun z : ℂ => z / c) x := by
  simp only [div_eq_mul_inv]
  exact (analyticAt_id (𝕜 := ℂ) (z := x)).mul (analyticAt_const (v := c⁻¹))

end Poles
end QOU.Mass.AndersenMistegard
