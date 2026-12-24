import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.SinΑPos
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
import QOU.Core.OrderedRingConvexity

/-!
# `IdealTetrahedronConcavity`, step 5 of 12: `sin_β_pos`

Split from `QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sin_β_pos
-/


namespace IdealTetrahedronConcavity

open Real

namespace AngleTriple

variable (t : AngleTriple)


theorem sin_β_pos : 0 < Real.sin t.β := Real.sin_pos_of_pos_of_lt_pi t.hβ t.β_lt_pi


end AngleTriple
end IdealTetrahedronConcavity
