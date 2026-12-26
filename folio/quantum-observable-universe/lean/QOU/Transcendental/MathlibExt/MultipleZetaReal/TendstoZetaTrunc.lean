import QOU.Transcendental.MathlibExt.MultipleZetaReal

/-!
# `MultipleZetaReal`, step 2 of 11: `tendsto_zetaTrunc`

Split from `QOU.Transcendental.MathlibExt.MultipleZetaReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_zetaTrunc
-/

namespace MZV

open Finset Filter Topology Real

theorem tendsto_zetaTrunc {l : List ℕ} (h : Admissible l) :
    Tendsto (zetaTrunc l) atTop (𝓝 (mzv l)) :=
  tendsto_atTop_ciSup (zetaTrunc_monotone l) (zetaTrunc_bddAbove h)

end MZV
