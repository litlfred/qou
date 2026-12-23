import QOU.Transcendental.Observations.ConjecturesReal
import QOU.Observations.Conjectures
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.Order.Basic

/-!
# `ConjecturesReal`, step 2 of 5: `classicalLimit_const`

Split from `QOU.Transcendental.Observations.ConjecturesReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 classicalLimit_const
-/


namespace QOU.AppendixSurreals

open SurrealField Polynomial
universe u

variable (K : Type u) [SurrealField K]


theorem classicalLimit_const (c x : ℝ) :
    classicalLimit (fun _ => c) x = c :=
  classicalLimit_of_tendsto (tendsto_const_nhds (α := ℝ))


end QOU.AppendixSurreals
