import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.Id
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import BraidKnotOctonion.PLPolygonalLink
import QOU.Core.PLPolygonParam
import Mathlib.Topology.Algebra.Order.Floor
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Homeomorph.Defs

/-!
# `PLAmbientIsotopy`, step 3 of 10: `comp`

Split from `QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 comp
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Int
variable {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
  [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

namespace OrientedReparam


theorem comp {φ ψ : ℝ → ℝ} (hψ : OrientedReparam ψ) (hφ : OrientedReparam φ) :
    OrientedReparam (ψ ∘ φ) :=
  ⟨hψ.continuous.comp hφ.continuous, hψ.strictMono.comp hφ.strictMono,
    fun t => by simp [hφ.add_one, hψ.add_one]⟩


end OrientedReparam
end QOU.MathlibExt.PL
