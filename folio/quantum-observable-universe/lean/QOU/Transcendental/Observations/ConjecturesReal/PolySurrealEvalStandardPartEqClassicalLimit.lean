import QOU.Transcendental.Observations.ConjecturesReal.ClassicalLimitId
import QOU.Observations.Conjectures
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.Order.Basic

/-!
# `ConjecturesReal`, step 4 of 5: `polySurrealEval_standardPart_eq_classicalLimit`

Split from `QOU.Transcendental.Observations.ConjecturesReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 polySurrealEval_standardPart_eq_classicalLimit
-/


namespace QOU.AppendixSurreals

open SurrealField Polynomial
universe u

variable (K : Type u) [SurrealField K]


theorem polySurrealEval_standardPart_eq_classicalLimit (p : ℝ[X]) :
    standardPart (polySurrealEval (K := K) p (1 + epsilonSurreal K))
      = classicalLimit (fun r => p.eval r) 1 :=
  ClassicalLimitIsStandardPart.limit_eq_standardPart
    (fun r => p.eval r) (polySurrealEval p)
    ((p.continuous.tendsto 1).mono_left nhdsWithin_le_nhds)
    (polySurrealEval_witness p (epsilonSurreal_isInfinitesimal K))


end QOU.AppendixSurreals
