import QOU.Transcendental.MassTheory.AndersenMistegardBorel.CoshNeZeroOfSinhEqZero

/-!
# `AndersenMistegardBorel`, step 7 of 17: `hasDerivAt_sinh_div`

Split from `QOU.Transcendental.MassTheory.AndersenMistegardBorel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AndersenMistegardBorel.lean`.

Archimedean step: T3 hasDerivAt_sinh_div
-/

namespace QOU.Mass.AndersenMistegard
open Complex Filter Asymptotics Finset
open scoped Real
section Poles

lemma hasDerivAt_sinh_div (p w : ℂ) :
    HasDerivAt (fun z => sinh (z / p)) (cosh (w / p) * (1 / p)) w := by
  have := ((hasDerivAt_id w).div_const p).csinh
  simpa [div_eq_mul_inv] using this

end Poles
end QOU.Mass.AndersenMistegard
