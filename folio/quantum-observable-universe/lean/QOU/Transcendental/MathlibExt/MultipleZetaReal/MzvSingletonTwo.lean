import QOU.Transcendental.MathlibExt.MultipleZetaReal.HasSumShift
import QOU.Transcendental.MathlibExt.MultipleZetaReal

/-!
# `MultipleZetaReal`, step 8 of 11: `mzv_singleton_two`

Split from `QOU.Transcendental.MathlibExt.MultipleZetaReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mzv_singleton_two
-/

namespace MZV

open Finset Filter Topology Real

/-- `ζ(2) = π²/6`. -/
theorem mzv_singleton_two : mzv [2] = π ^ 2 / 6 :=
  mzv_singleton_eq_of_hasSum le_rfl (hasSum_shift (by norm_num) hasSum_zeta_two)

end MZV
