import QOU.Transcendental.MathlibExt.CechRealLiftRefinement
import QOU.Transcendental.MathlibExt.CechLocalLog
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.ShrinkingLemma

/-!
# `CechRealLiftRefinement`, step 6 of 6: `exists_refinement_isRealLift`

Split from `QOU.Transcendental.MathlibExt.CechRealLiftRefinement` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_refinement_isRealLift
-/

open CategoryTheory Opposite TopologicalSpace Filter Topology Set
namespace CentralExtension
namespace Cech
variable {X : Type} [TopologicalSpace X] {I : Type} {U : I → Opens X}
section Refinement
variable [ParacompactSpace X] [T2Space X] (hU : ∀ x : X, ∃ i, x ∈ U i)
  (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U)
variable {F : I → Set X} (Fc : ∀ i, IsClosed (F i)) (FU : ∀ i, F i ⊆ U i)
  (Flf : LocallyFinite F)

include hU in
/-- **Local real lifts after refinement.** On a paracompact Hausdorff space,
every `U(1)`-cocycle on an open cover has, on some open refinement `x ↦ Vₓ ∋ x`,
a local real lift `ξ` with `exp(iξ) = γ`. -/
theorem exists_refinement_isRealLift :
    ∃ (V : X → Opens X) (r : X → I) (f : ∀ x, V x ⟶ U (r x)),
      (∀ x, x ∈ V x) ∧
        ∃ ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) V,
          IsRealLift (pullOneCocycle U r f γ) ξ := by
  obtain ⟨F, Fc, FU, Flf, hF⟩ := exists_closed_shrinking hU
  obtain ⟨V, r, f, w, hV, hw⟩ :=
    exists_refinement_avoidsPoints_of_shrinking γ Fc FU Flf hF
  exact ⟨V, r, f, hV, exists_isRealLift_of_avoids _ w hw⟩

end Refinement

end Cech

end CentralExtension
