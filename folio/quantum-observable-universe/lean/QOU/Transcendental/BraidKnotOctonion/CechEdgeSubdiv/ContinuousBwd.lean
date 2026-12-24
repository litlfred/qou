import QOU.Transcendental.BraidKnotOctonion.CechEdgeSubdiv

/-!
# `CechEdgeSubdiv`, step 2 of 4: `continuous_bwd`

Split from `QOU.Transcendental.BraidKnotOctonion.CechEdgeSubdiv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuous_bwd
-/

open Topology TopologicalSpace

set_option linter.unusedSectionVars false

namespace CentralExtension.Cech.PL

variable {V : Type} [Fintype V] [DecidableEq V]

variable {F : Finset (Finset V)} {a b : V}

theorem continuous_bwd : Continuous (bwd (K := ℝ) (V := V) a b) := by
  have hm : Continuous fun p : V → ℝ => min (p a) (p b) :=
    (continuous_apply a).min (continuous_apply b)
  refine continuous_pi fun x => ?_
  cases x with
  | none => exact continuous_const.mul hm
  | some w => exact (continuous_apply w).sub (continuous_const.mul hm)

end CentralExtension.Cech.PL
