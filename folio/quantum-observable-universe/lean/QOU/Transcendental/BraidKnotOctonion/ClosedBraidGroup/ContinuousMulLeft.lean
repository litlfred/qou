/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.ClosedBraidGroup.CoverCocycle

set_option autoImplicit false

/-!
# Left multiplication on the covering space of a cocycle is continuous

In a chart it is the map `(y, g) ↦ (y, a * g)`, and the fibre is discrete.

Archimedean step: T3 `continuous_mulLeft`
-/

namespace MathlibExt

open Topology Set unitInterval Bundle

namespace CoverCocycle

variable {ι X G : Type*} [TopologicalSpace X] [Group G] (C : CoverCocycle ι X G)

/-- Left multiplication on the covering space is continuous. -/
theorem continuous_mulLeft (a : G) : Continuous (C.mulLeft a) := by
  refine continuous_iff_continuousAt.mpr fun p₀ => ?_
  rw [FiberBundle.continuousAt_totalSpace]
  refine ⟨(FiberBundle.continuous_proj (Disc G) C.core.Fiber).continuousAt, ?_⟩
  have h := ((FiberBundle.continuousAt_totalSpace (F := Disc G) (E := C.core.Fiber) id
    (x₀ := p₀)).mp continuousAt_id).2
  have hm : Continuous fun g : Disc G => Disc.of (a * g.val) := continuous_of_discreteTopology
  refine (hm.continuousAt.comp h).congr (Filter.Eventually.of_forall fun p => ?_)
  show Disc.of (a * (Disc.val (Disc.of (Disc.val (G := G) p.2 * _)))) = Disc.of (a * Disc.val (G := G) p.2 * _)
  simp only [Disc.val_of, mul_assoc]; rfl

end CoverCocycle
end MathlibExt
