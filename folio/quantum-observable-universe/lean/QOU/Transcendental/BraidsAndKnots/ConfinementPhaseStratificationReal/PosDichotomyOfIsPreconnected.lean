import QOU.Transcendental.BraidsAndKnots.ConfinementPhaseStratificationReal
import QOU.BraidsAndKnots.ConfinementPhaseStratification
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# `ConfinementPhaseStratificationReal`, step 2 of 6: `pos_dichotomy_of_isPreconnected`

Split from `QOU.Transcendental.BraidsAndKnots.ConfinementPhaseStratificationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pos_dichotomy_of_isPreconnected
-/


namespace QOU.BraidKnot

open Set QOU.Archimedean


/-- **Sign dichotomy on preconnected sets from `Continuous y` and `Continuous s` (`0 sorry`):** -/
theorem pos_dichotomy_of_isPreconnected {Q R : Type*}
    [TopologicalSpace Q]
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [TopologicalSpace R] [OrderTopology R]
    {y s : Q → R} (hy : Continuous y) (hs : Continuous s)
    {C : Set Q} (hC : IsPreconnected C)
    (hstrict : ∀ q ∈ C, 0 < y q ∨ 0 < s q)
    (hcomp : ∀ q ∈ C, y q * s q = 0) :
    (∀ q ∈ C, 0 < y q) ∨ (∀ q ∈ C, ¬ 0 < y q) :=
  pos_dichotomy_of_isOpen
    (isOpen_lt continuous_const hy) (isOpen_lt continuous_const hs)
    hC hstrict hcomp


end QOU.BraidKnot
