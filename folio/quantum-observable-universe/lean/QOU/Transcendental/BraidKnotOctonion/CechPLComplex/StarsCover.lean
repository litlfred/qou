import QOU.Transcendental.BraidKnotOctonion.CechPLComplex

/-!
# `CechPLComplex`, step 2 of 3: `stars_cover`

Split from `QOU.Transcendental.BraidKnotOctonion.CechPLComplex` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 stars_cover
-/

open Topology TopologicalSpace

set_option linter.unusedSectionVars false

namespace CentralExtension.Cech.PL

variable {V : Type} [Fintype V] [DecidableEq V] (F : Finset (Finset V))

theorem stars_cover (x : PSpace F) : ∃ v, x ∈ star F v := by
  by_contra h; push_neg at h
  have : ∑ i, x.1 i ≤ 0 := Finset.sum_nonpos fun i _ => not_lt.mp (h i)
  rw [x.2.2.1] at this; linarith

end CentralExtension.Cech.PL
