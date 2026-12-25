import QOU.Transcendental.MathlibExt.CechRealLiftRefinement.CircleMulNeNeg
import QOU.Transcendental.MathlibExt.CechLocalLog
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.ShrinkingLemma

/-!
# `CechRealLiftRefinement`, step 2 of 6: `nhds_close`

Split from `QOU.Transcendental.MathlibExt.CechRealLiftRefinement` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 nhds_close
-/

open CategoryTheory Opposite TopologicalSpace Filter Topology Set
namespace CentralExtension
namespace Cech

/-- For a continuous map `g` on an open set `O`, the points of `O` where `g` is
within `1/2` of `g p` form a neighbourhood of `p` in `X`. -/
theorem nhds_close {X : Type} [TopologicalSpace X] (O : Opens X) (g : C(O, _root_.Circle))
    (p : O) :
    {z : X | ∃ hz : z ∈ O, ‖(g ⟨z, hz⟩ : ℂ) - g p‖ < 1 / 2} ∈ 𝓝 (p : X) := by
  have ho : IsOpen (Subtype.val '' (g ⁻¹' {u : _root_.Circle | ‖(u : ℂ) - g p‖ < 1 / 2})) := by
    refine O.isOpen.isOpenMap_subtype_val _ (IsOpen.preimage g.continuous ?_)
    exact isOpen_lt ((continuous_subtype_val.sub continuous_const).norm) continuous_const
  refine Filter.mem_of_superset (ho.mem_nhds ⟨p, by simp, rfl⟩) ?_
  rintro z ⟨q, hq, rfl⟩
  exact ⟨q.2, hq⟩
end Cech
end CentralExtension
