import QOU.Transcendental.BraidKnotOctonion.CechPLComplex.StarsCover
import QOU.Transcendental.BraidKnotOctonion.CechPLComplex

/-!
# `CechPLComplex`, step 3 of 3: `connFamily_star`

Split from `QOU.Transcendental.BraidKnotOctonion.CechPLComplex` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 connFamily_star
-/

open Topology TopologicalSpace

set_option linter.unusedSectionVars false

namespace CentralExtension.Cech.PL

variable {V : Type} [Fintype V] [DecidableEq V] (F : Finset (Finset V))

/-- **The open-star cover is a `ConnFamily`.** -/
theorem connFamily_star : ConnFamily (star F) where
  pre3 i j k := by
    rw [star_inter3]; exact piece_isPreconnected F (by simp) (admissible_empty _)
  pre2 i j := by
    rw [star_inter2]; exact piece_isPreconnected F (by simp) (admissible_empty _)

end CentralExtension.Cech.PL
