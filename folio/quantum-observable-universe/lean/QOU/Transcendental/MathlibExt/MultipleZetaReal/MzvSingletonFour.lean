import QOU.Transcendental.MathlibExt.MultipleZetaReal.MzvSingletonTwo
import QOU.Transcendental.MathlibExt.MultipleZetaReal

/-!
# `MultipleZetaReal`, step 9 of 11: `mzv_singleton_four`

Split from `QOU.Transcendental.MathlibExt.MultipleZetaReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mzv_singleton_four
-/

namespace MZV

open Finset Filter Topology Real

/-- `ζ(4) = π⁴/90`. -/
theorem mzv_singleton_four : mzv [4] = π ^ 4 / 90 :=
  mzv_singleton_eq_of_hasSum (by norm_num) (hasSum_shift (by norm_num) hasSum_zeta_four)

end MZV
