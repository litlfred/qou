import QOU.Transcendental.MassTheory.AndersenMistegardBorel.HasDerivAtSinhDiv

/-!
# `AndersenMistegardBorel`, step 8 of 17: `analyticOrderAt_sinh_div`

Split from `QOU.Transcendental.MassTheory.AndersenMistegardBorel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AndersenMistegardBorel.lean`.

Archimedean step: T1 analyticOrderAt_sinh_div
-/

namespace QOU.Mass.AndersenMistegard
open Complex Filter Asymptotics Finset
open scoped Real
section Poles

/-- Order of `w ↦ sinh(w/p)` at `iπm`: one if `p ∣ m`, zero otherwise. -/
theorem analyticOrderAt_sinh_div {p : ℕ} (hp : p ≠ 0) (m : ℤ) :
    analyticOrderAt (fun z => sinh (z / p)) (polePt m) = if (p : ℤ) ∣ m then 1 else 0 := by
  have hA : AnalyticAt ℂ (fun z => sinh (z / p)) (polePt m) :=
    analyticAt_sinh_div _ _
  split_ifs with h
  · refine analyticOrderAt_eq_one hA ((sinh_div_polePt_eq_zero_iff hp m).2 h) ?_
    rw [(hasDerivAt_sinh_div _ _).deriv]
    have hp' : (p : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hp
    exact mul_ne_zero (cosh_ne_zero_of_sinh_eq_zero ((sinh_div_polePt_eq_zero_iff hp m).2 h))
      (one_div_ne_zero hp')
  · exact analyticOrderAt_eq_zero.mpr (Or.inr ((sinh_div_polePt_eq_zero_iff hp m).not.2 h))

end Poles
end QOU.Mass.AndersenMistegard
