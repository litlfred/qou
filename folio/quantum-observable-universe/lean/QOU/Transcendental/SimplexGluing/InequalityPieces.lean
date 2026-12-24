import Mathlib.Topology.Instances.Real.Lemmas

/-!
# SimplexGluing: continuity on two pieces given by an inequality

* `continuousOn_pieces`: a map is continuous on `A` if it is so on the parts of `A` where `u ≤ v` and where `v ≤ u`.

Archimedean step: T3 `continuousOn_pieces`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- Continuity on two pieces that are given by an inequality. -/
theorem continuousOn_pieces {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    {A : Set X} {u v : X → ℝ} (cu : Continuous u) (cv : Continuous v) (f₁ : ContinuousOn f (A ∩ {x | u x ≤ v x}))
    (f₂ : ContinuousOn f (A ∩ {x | v x ≤ u x})) : ContinuousOn f A := by
  have key : ∀ {K : Set X}, IsClosed K → ContinuousOn f (A ∩ K) → ∀ x ∈ A, ContinuousWithinAt f (A ∩ K) x := by
    intro K hK hf x hx
    by_cases hx' : x ∈ K
    · exact hf x ⟨hx, hx'⟩
    · refine continuousWithinAt_of_notMem_closure fun hc => hx' ?_
      exact closure_minimal inter_subset_right hK hc
  intro x hx
  have := (key (isClosed_le cu cv) f₁ x hx).union (key (isClosed_le cv cu) f₂ x hx)
  have e : {x | u x ≤ v x} ∪ {x | v x ≤ u x} = univ := eq_univ_of_forall fun y => le_total (u y) (v y)
  rwa [← inter_union_distrib_left, e, inter_univ] at this

end QOU.Core.SimplexGluing
