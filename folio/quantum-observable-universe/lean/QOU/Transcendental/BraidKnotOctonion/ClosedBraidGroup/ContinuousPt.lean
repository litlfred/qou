/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.ClosedBraidGroup.CoverCocycle

set_option autoImplicit false

/-!
# The sheets of the covering space of a cocycle are continuous

Over a map into one chart, the points with a fixed coordinate depend continuously on the parameter.

Archimedean step: T3 `continuous_pt`
-/

namespace MathlibExt

open Topology Set unitInterval Bundle

namespace CoverCocycle

variable {ι X G : Type*} [TopologicalSpace X] [Group G] (C : CoverCocycle ι X G)

/-- The sheets over a chart are continuous. -/
theorem continuous_pt {T : Type*} [TopologicalSpace T] (i : ι) (g : G) {f : T → X} (hf : Continuous f)
    (h : ∀ s, f s ∈ C.U i) : Continuous fun s => C.pt i (f s) g :=
  (C.core.localTriv i).toOpenPartialHomeomorph.continuousOn_symm.comp_continuous
    (hf.prodMk continuous_const) fun s => (C.core.mem_localTriv_target i (f s, Disc.of g)).mpr (h s)

end CoverCocycle
end MathlibExt
