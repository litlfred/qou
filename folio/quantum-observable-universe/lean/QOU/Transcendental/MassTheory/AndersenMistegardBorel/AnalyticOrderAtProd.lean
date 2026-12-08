import QOU.Transcendental.MassTheory.AndersenMistegardBorel.AnalyticOrderAtEqOne

/-!
# `AndersenMistegardBorel`, step 2 of 17: `analyticOrderAt_prod`

Split from `QOU.Transcendental.MassTheory.AndersenMistegardBorel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AndersenMistegardBorel.lean`.

Archimedean step: T1 analyticOrderAt_prod
-/

namespace QOU.Mass.AndersenMistegard
open Complex Filter Asymptotics Finset
open scoped Real
section Poles

/-- The order of a finite product of analytic functions is the sum of the orders. -/
theorem analyticOrderAt_prod {ι : Type*} (s : Finset ι) (f : ι → ℂ → ℂ) {x : ℂ}
    (hf : ∀ i, AnalyticAt ℂ (f i) x) :
    AnalyticAt ℂ (fun z => ∏ i ∈ s, f i z) x ∧
      analyticOrderAt (fun z => ∏ i ∈ s, f i z) x = ∑ i ∈ s, analyticOrderAt (f i) x := by
  induction s using Finset.cons_induction with
  | empty =>
    simp only [prod_empty, sum_empty]
    exact ⟨analyticAt_const, analyticOrderAt_eq_zero.mpr (Or.inr one_ne_zero)⟩
  | cons a s ha ih =>
    have he : (fun z => ∏ i ∈ Finset.cons a s ha, f i z) = f a * fun z => ∏ i ∈ s, f i z := by
      funext z; simp [prod_cons]
    rw [he, sum_cons, analyticOrderAt_mul (hf a) ih.1, ih.2]
    exact ⟨(hf a).mul ih.1, rfl⟩

end Poles
end QOU.Mass.AndersenMistegard
