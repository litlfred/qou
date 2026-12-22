import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.Comp
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import BraidKnotOctonion.PLPolygonalLink
import QOU.Core.PLPolygonParam
import Mathlib.Topology.Algebra.Order.Floor
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Homeomorph.Defs

/-!
# `PLAmbientIsotopy`, step 4 of 10: `add_const`

Split from `QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 add_const
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Int
variable {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
  [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

namespace OrientedReparam


theorem add_const (c : ℝ) : OrientedReparam (fun t => t + c) :=
  ⟨continuous_id.add continuous_const, fun _ _ h => by simpa using h, fun t => by ring⟩

variable {φ : ℝ → ℝ} (h : OrientedReparam φ)
include h

/-- The order isomorphism `ℝ ≃o ℝ` defined by an oriented reparametrization. -/
noncomputable def toOrderIso : ℝ ≃o ℝ :=
  StrictMono.orderIsoOfSurjective φ h.strictMono h.surjective


end OrientedReparam
end QOU.MathlibExt.PL
