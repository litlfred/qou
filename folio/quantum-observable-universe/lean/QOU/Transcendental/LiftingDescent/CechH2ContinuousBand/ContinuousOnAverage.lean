/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.CechAveragedCochain

/-!
# The average of a Čech cochain against a partition of unity is continuous

Archimedean step: T3 continuousOn_average

## References
- [leitner2026] lifting-and-descent/yekutieli-lifting
-/

set_option autoImplicit false

open TopologicalSpace CentralExtension.Cech

namespace QOU.Transcendental.LiftingDescent.CechBand

variable {X I E : Type} [TopologicalSpace X] [LinearOrder I] {U : I → Opens X}
  [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E]
  [ContinuousSMul ℝ E]

/-- The average of continuous cochain values is continuous on each double intersection. -/
lemma continuousOn_average (ρ : PartitionOfUnity I X) (hρ : ρ.IsSubordinate fun i => (U i : Set X))
    {l : I → I → I → X → E}
    (hl : ∀ i j k, ContinuousOn (l i j k) {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k}) (i j : I) :
    ContinuousOn (average ρ l i j) {x | x ∈ U i ∧ x ∈ U j} := by
  rw [continuousOn_iff_continuous_restrict]
  refine continuous_finsum (fun m => ?_) ?_
  · refine continuous_iff_continuousAt.mpr fun x => ?_
    by_cases hx : (x : X) ∈ tsupport (ρ m)
    · have ho : IsOpen {x | x ∈ U m ∧ x ∈ U i ∧ x ∈ U j} :=
        (U m).isOpen.inter ((U i).isOpen.inter (U j).isOpen)
      have h1 := (continuousOn_altExtend hl m i j).continuousAt
        (ho.mem_nhds ⟨hρ m hx, x.2.1, x.2.2⟩)
      exact ((ρ m).continuous.continuousAt.smul h1).comp continuousAt_subtype_val
    · have h0 : ∀ᶠ y in nhds (x : X), ρ m y = 0 := by
        filter_upwards [(isClosed_tsupport (ρ m)).isOpen_compl.mem_nhds hx] with y hy
        exact image_eq_zero_of_notMem_tsupport hy
      have h1 := continuousAt_subtype_val.eventually h0
      refine (continuousAt_const (y := (0 : E))).congr ?_
      filter_upwards [h1] with y hy
      rw [hy, zero_smul]
  · refine (ρ.locallyFinite.preimage_continuous continuous_subtype_val).subset fun m x hx => ?_
    simp only [Set.mem_preimage, Function.mem_support] at hx ⊢
    exact fun h => hx (by rw [h, zero_smul])

end QOU.Transcendental.LiftingDescent.CechBand
