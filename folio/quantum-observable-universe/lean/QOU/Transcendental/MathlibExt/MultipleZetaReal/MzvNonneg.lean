import QOU.Transcendental.MathlibExt.MultipleZetaReal.TendstoZetaTrunc
import QOU.Transcendental.MathlibExt.MultipleZetaReal

/-!
# `MultipleZetaReal`, step 3 of 11: `mzv_nonneg`

Split from `QOU.Transcendental.MathlibExt.MultipleZetaReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mzv_nonneg
-/

namespace MZV

open Finset Filter Topology Real

theorem mzv_nonneg (l : List ℕ) : 0 ≤ mzv l :=
  Real.iSup_nonneg fun N => zetaTrunc_nonneg l N

end MZV
