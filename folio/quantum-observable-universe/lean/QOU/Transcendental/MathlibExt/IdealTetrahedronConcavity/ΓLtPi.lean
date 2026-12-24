import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.ΒLtPi
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
import QOU.Core.OrderedRingConvexity

/-!
# `IdealTetrahedronConcavity`, step 3 of 12: `γ_lt_pi`

Split from `QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 γ_lt_pi
-/


namespace IdealTetrahedronConcavity

open Real

namespace AngleTriple

variable (t : AngleTriple)


theorem γ_lt_pi : t.γ < Real.pi := by have := t.sum; linarith [t.hα, t.hβ]


end AngleTriple
end IdealTetrahedronConcavity
