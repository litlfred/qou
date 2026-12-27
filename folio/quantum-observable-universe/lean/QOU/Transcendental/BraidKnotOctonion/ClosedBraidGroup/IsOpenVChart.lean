/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.ClosedBraidGroup.VerticalChart

set_option autoImplicit false

/-!
# Vertical charts are open

The vertical way from a point to the height `h` is compact, so if it misses a closed set then so do the ways from all
nearby points.

Archimedean step: T3 `isOpen_vChart`
-/

namespace MathlibExt

open Topology Set unitInterval

variable {E : Type} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E] [ContinuousAdd E] [ContinuousSMul ℝ E]
  (L : Set (E × ℝ)) (N : Set E) (h : ℝ)

variable {L N h}

omit [AddCommGroup E] [Module ℝ E] [ContinuousAdd E] [ContinuousSMul ℝ E] in
/-- **Vertical charts of a closed set are open.** -/
theorem isOpen_vChart (hL : IsClosed L) (hN : IsOpen N) : IsOpen (vChart L N h) := by
  refine (hN.preimage continuous_fst).inter (isOpen_iff_mem_nhds.2 fun p hp => ?_)
  refine isCompact_Icc.eventually_forall_of_forall_eventually fun s hs => ?_
  have hc : Continuous fun z : (E × ℝ) × ℝ => (z.1.1, (1 - z.2) * z.1.2 + z.2 * h) := by fun_prop
  exact (hL.isOpen_compl.preimage hc).mem_nhds (hp s hs)

end MathlibExt
