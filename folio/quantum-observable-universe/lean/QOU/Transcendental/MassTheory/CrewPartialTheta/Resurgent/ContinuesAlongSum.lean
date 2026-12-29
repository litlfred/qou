import QOU.Transcendental.MassTheory.CrewPartialTheta.Resurgent.ContinuesAlongConstMul

/-!
# `continuesAlong_sum`

A step of `Resurgent`.

Archimedean step: T2 continuesAlong_sum
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

theorem continuesAlong_sum {G : ℕ → ℂ → ℂ} {γ : ℝ → ℂ} (s : Finset ℕ)
    (h : ∀ i ∈ s, ContinuesAlong (G i) γ) : ContinuesAlong (fun p => ∑ i ∈ s, G i p) γ := by
  induction s using Finset.induction_on with
  | empty => simpa using continuesAlong_of_analytic fun _ _ => analyticAt_const
  | insert i s hi ih =>
    simp only [Finset.sum_insert hi]
    exact (h i (Finset.mem_insert_self i s)).add
      (ih fun j hj => h j (Finset.mem_insert_of_mem hj))

end MathlibExt.PartialTheta
