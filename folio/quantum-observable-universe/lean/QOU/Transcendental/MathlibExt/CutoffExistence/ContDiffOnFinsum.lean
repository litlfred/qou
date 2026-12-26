import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension
import Mathlib.Topology.Compactness.SigmaCompact
import QOU.Transcendental.MathlibExt.SmoothFormsAcyclic

/-!
# A properly discontinuous action has a cutoff function, step 1 of 5: `contDiffOn_finsum`

The overview is in `QOU.Transcendental.MathlibExt.CutoffExistence`.

Archimedean step: T3 `SmoothForms.contDiffOn_finsum`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace
open scoped Topology ContDiff

section Sum

variable {E G ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup G]
  [NormedSpace ℝ G] {U : Set E}

/-- A locally finite sum of functions that are smooth on an open set is smooth there. -/
theorem contDiffOn_finsum (hU : IsOpen U) {f : ι → E → G} (hf : ∀ i, ContDiffOn ℝ ∞ (f i) U)
    (h : ∀ x ∈ U, ∃ V ∈ 𝓝 x, {i | ∃ y ∈ V, y ∈ U ∧ f i y ≠ 0}.Finite) :
    ContDiffOn ℝ ∞ (fun x => ∑ᶠ i, f i x) U := by
  intro x hx
  obtain ⟨V, hV, hfin⟩ := h x hx
  have hsum : ContDiffAt ℝ ∞ (fun y => ∑ i ∈ hfin.toFinset, f i y) x :=
    ContDiffAt.sum fun i _ => (hf i).contDiffAt (hU.mem_nhds hx)
  refine (hsum.congr_of_eventuallyEq ?_).contDiffWithinAt
  filter_upwards [hV, hU.mem_nhds hx] with y hy hyU
  refine finsum_eq_sum_of_support_subset _ fun i hi => ?_
  rw [Finite.coe_toFinset]
  exact ⟨y, hy, hyU, hi⟩

end Sum

end MathlibExt.SmoothForms
