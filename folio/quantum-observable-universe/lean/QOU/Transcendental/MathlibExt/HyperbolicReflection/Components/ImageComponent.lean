import QOU.Transcendental.MathlibExt.HyperbolicReflection.Folding.ExistsLocal
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TriangleCrossing.FalseOfTouch
import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Tactic.Group
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Components.ExistsOfMemComponent

/-!
# Components of an open set that is invariant under a reflection group

Archimedean step: T3 `image_component`
-/

set_option autoImplicit false

namespace MathlibExt.CoxeterChamber

open CoxeterSystem Metric Set

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} {cs : CoxeterSystem M W}
variable {X : Type*} [MetricSpace X] [MulAction W X] {l : B → X → ℝ} {c : B → B → ℝ}

namespace IsReflectionAction

/-- The group permutes the components of an invariant set. -/
theorem image_component (h : IsReflectionAction cs l c)
    {Ω : Set X} (hinv : ∀ (w : W) (x : X), w • x ∈ Ω ↔ x ∈ Ω)
    (w : W) (x : X) :
    connectedComponentIn Ω (w • x) = (w • ·) '' connectedComponentIn Ω x := by
  have hc : ∀ w : W, Continuous (fun x : X => w • x) := fun w =>
    (Isometry.of_dist_eq (h.isometry w)).continuous
  have key : ∀ (w : W) (x : X), x ∈ Ω →
      (w • ·) '' connectedComponentIn Ω x ⊆ connectedComponentIn Ω (w • x) := by
    intro w x hx
    refine (isPreconnected_connectedComponentIn.image _
      (hc w).continuousOn).subset_connectedComponentIn
      ⟨x, mem_connectedComponentIn hx, rfl⟩ ?_
    rintro _ ⟨y, hy, rfl⟩
    exact (hinv w y).2 (connectedComponentIn_subset _ _ hy)
  by_cases hx : x ∈ Ω
  · refine Subset.antisymm (fun y hy => ⟨w⁻¹ • y, ?_, smul_inv_smul w y⟩) (key w x hx)
    have := key w⁻¹ (w • x) ((hinv w x).2 hx) ⟨y, hy, rfl⟩
    rwa [inv_smul_smul] at this
  · rw [connectedComponentIn_eq_empty hx, connectedComponentIn_eq_empty (by rwa [hinv]),
      image_empty]

end IsReflectionAction

end MathlibExt.CoxeterChamber
