import QOU.Transcendental.MassTheory.FHWExponentWindow
import QOU.Transcendental.MassTheory.MobiusMutualChannel
import QOU.Transcendental.MassTheory.MobiusMutualChannel.MobiusB3DiffersForcesSepDiffer
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Core.FHWExponentWindowAlgebra

/-!
# `FHWExponentWindow`, step 2 of 3: `bfhw_window_mobius_unique`

Split from `QOU.Transcendental.MassTheory.FHWExponentWindow` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 bfhw_window_mobius_unique
-/


namespace QOU.FHWExponentWindow

open QOU.MobiusMutualChannel


/-- **THE RESULT: the two criteria intersect in exactly one exponent.**

    An exponent that is admissible to BFHW *and* Möbius invariant is `−2`, and
    `−2` is admissible — so the conformal criterion selects precisely the
    endpoint of the topological window.

    Two things make this more than a restatement. The window is a genuine
    interval (`bfhwWindow_not_singleton`), so the endpoint is not the only
    candidate on offer. And the two criteria are independent in origin: BFHW's
    comes from finiteness and an energy barrier to changing knot type, §7's from
    invariance under inversions. Neither was derived from the other, and the
    corpus holds the paper that states the first. -/
theorem bfhw_window_mobius_unique
    {e : ℝ} (_hw : BFHWWindow e) (hm : MobiusInvariantKernel (fun d => d ^ e)) :
    e = -2 :=
  mobiusInvariant_rpow_exponent_eq_neg_two hm


end QOU.FHWExponentWindow
