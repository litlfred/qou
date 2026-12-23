import QOU.Transcendental.MathlibExt.FormGrowth.ExistsNormIteratedFDerivClmCompLe

/-!
# Forms whose derivatives grow at most like a power of a weight, step 2 of 11: `iteratedFDeriv_sum_apply_of_contDiffAt`

The overview is in `QOU.Transcendental.MathlibExt.FormGrowth`.

Archimedean step: T3 `SmoothForms.iteratedFDeriv_sum_apply_of_contDiffAt`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace Poincare ManifoldForms
open scoped ContDiff Topology

theorem iteratedFDeriv_sum_apply_of_contDiffAt {ι E V : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [NormedAddCommGroup V] [NormedSpace ℝ V] {T : Finset ι} {f : ι → E → V}
    {j : ℕ} {x : E} (h : ∀ i ∈ T, ContDiffAt ℝ j (f i) x) :
    iteratedFDeriv ℝ j (fun y => ∑ i ∈ T, f i y) x = ∑ i ∈ T, iteratedFDeriv ℝ j (f i) x := by
  simp only [← iteratedFDerivWithin_univ]
  exact iteratedFDerivWithin_sum_apply uniqueDiffOn_univ (mem_univ x) fun i hi =>
    (h i hi).contDiffWithinAt

end MathlibExt.SmoothForms
