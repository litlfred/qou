import QOU.Transcendental.MathlibExt.MultipleZetaReal.MzvNonneg
import QOU.Transcendental.MathlibExt.MultipleZetaReal

/-!
# `MultipleZetaReal`, step 4 of 11: `mzv_nil`

Split from `QOU.Transcendental.MathlibExt.MultipleZetaReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mzv_nil
-/

namespace MZV

open Finset Filter Topology Real

@[simp] theorem mzv_nil : mzv [] = 1 := by simp [mzv]

end MZV
