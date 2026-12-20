import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.AddConst
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import BraidKnotOctonion.PLPolygonalLink
import QOU.Core.PLPolygonParam
import Mathlib.Topology.Algebra.Order.Floor
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Homeomorph.Defs

/-!
# `PLAmbientIsotopy`, step 5 of 10: `symm`

Split from `QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 symm
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Int
variable {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
  [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

namespace OrientedReparam

variable {φ : ℝ → ℝ} (h : OrientedReparam φ)
include h


/-- **The inverse of an oriented reparametrization is one.** -/
theorem symm : OrientedReparam h.toOrderIso.symm :=
  ⟨h.toOrderIso.symm.continuous, h.toOrderIso.symm.strictMono, fun t => by
    apply h.strictMono.injective
    have e1 : ∀ s, φ (h.toOrderIso.symm s) = s := fun s => h.toOrderIso.apply_symm_apply s
    rw [h.add_one, e1, e1]⟩


end OrientedReparam
end QOU.MathlibExt.PL
