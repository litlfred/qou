import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.EventuallyMoveConds

/-!
# `PLMoveVertexGlue`, step 2 of 11: `pathCarrier_path`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pathCarrier_path
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Fin.CommRing Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]


variable {N : ℕ}

lemma pathCarrier_path (V : Fin (N + 3) → E) :
    pathCarrier (V 0 :: (midList V ++ [V (iA N)])) = coreSet V := by
  rw [← ofFn_path, pathCarrier_ofFn]
  rfl


end QOU.MathlibExt.PL
