import QOU.Transcendental.MassTheory.AndersenMistegardBorel.AnalyticAtDivConst
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# `AndersenMistegardBorel`, step 4 of 17: `analyticAt_sinh_div`

Split from `QOU.Transcendental.MassTheory.AndersenMistegardBorel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AndersenMistegardBorel.lean`.

Archimedean step: T1 analyticAt_sinh_div
-/

namespace QOU.Mass.AndersenMistegard
open Complex Filter Asymptotics Finset
open scoped Real
section Poles

lemma analyticAt_sinh_div (c x : ℂ) : AnalyticAt ℂ (fun z : ℂ => sinh (z / c)) x :=
  analyticAt_sinh.comp (analyticAt_div_const c x)

end Poles
end QOU.Mass.AndersenMistegard
