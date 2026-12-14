import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SinhDivPolePtEqZeroIff

/-!
# `AndersenMistegardBorel`, step 6 of 17: `cosh_ne_zero_of_sinh_eq_zero`

Split from `QOU.Transcendental.MassTheory.AndersenMistegardBorel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AndersenMistegardBorel.lean`.

Archimedean step: T1 cosh_ne_zero_of_sinh_eq_zero
-/

namespace QOU.Mass.AndersenMistegard
open Complex Filter Asymptotics Finset
open scoped Real
section Poles

lemma cosh_ne_zero_of_sinh_eq_zero {z : ℂ} (h : sinh z = 0) : cosh z ≠ 0 := by
  intro hc
  have := cosh_sq z
  rw [h, hc] at this
  norm_num at this

end Poles
end QOU.Mass.AndersenMistegard
