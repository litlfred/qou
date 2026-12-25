import QOU.Transcendental.MathlibExt.CechRealLiftRefinement.NhdsClose
import QOU.Transcendental.MathlibExt.CechLocalLog
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.ShrinkingLemma

/-!
# `CechRealLiftRefinement`, step 3 of 6: `exists_closed_shrinking`

Split from `QOU.Transcendental.MathlibExt.CechRealLiftRefinement` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_closed_shrinking
-/

open CategoryTheory Opposite TopologicalSpace Filter Topology Set
namespace CentralExtension
namespace Cech

variable {X : Type} [TopologicalSpace X] {I : Type} {U : I → Opens X}

/-- The transition function `γᵢⱼ` on the whole overlap `Uᵢ ⊓ Uⱼ`. -/
noncomputable def overlapFn (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U)
    (i j : I) : C((U i ⊓ U j : Opens X), _root_.Circle) :=
  sec (γ.ev i j (homOfLE inf_le_left) (homOfLE inf_le_right))

/-! ### The refinement -/

section Refinement

variable [ParacompactSpace X] [T2Space X] (hU : ∀ x : X, ∃ i, x ∈ U i)
  (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U)

include hU in
/-- A locally finite cover by closed sets `Fᵢ ⊆ Uᵢ`. -/
theorem exists_closed_shrinking :
    ∃ F : I → Set X, (∀ i, IsClosed (F i)) ∧ (∀ i, F i ⊆ U i) ∧ LocallyFinite F ∧
      ∀ x, ∃ i, x ∈ F i := by
  obtain ⟨v, vo, vc, vlf, vU⟩ := precise_refinement (fun i => (U i : Set X))
    (fun i => (U i).isOpen) (by
      refine eq_univ_of_forall fun x => ?_
      obtain ⟨i, hi⟩ := hU x
      exact mem_iUnion.2 ⟨i, hi⟩)
  obtain ⟨w, wc, wo, wv⟩ := exists_iUnion_eq_closure_subset vo (fun x => vlf.point_finite x) vc
  refine ⟨fun i => closure (w i), fun i => isClosed_closure, fun i => (wv i).trans (vU i),
    vlf.subset wv, fun x => ?_⟩
  have : x ∈ ⋃ i, w i := by rw [wc]; trivial
  obtain ⟨i, hi⟩ := mem_iUnion.1 this
  exact ⟨i, subset_closure hi⟩
end Refinement
end Cech
end CentralExtension
