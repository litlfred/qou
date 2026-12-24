import QOU.Transcendental.BraidsAndKnots.ConfinementPhaseStratificationReal.PosDichotomyOfIsPreconnected
import QOU.Transcendental.BraidsAndKnots.ConfinementPhaseStratificationReal
import QOU.BraidsAndKnots.ConfinementPhaseStratification
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# `ConfinementPhaseStratificationReal`, step 3 of 6: `activeSupport_eq_of_isPreconnected`

Split from `QOU.Transcendental.BraidsAndKnots.ConfinementPhaseStratificationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 activeSupport_eq_of_isPreconnected
-/


namespace QOU.BraidKnot

open Set QOU.Archimedean


/-- **Claim (2a) — Constancy of `activeSupport y` from `Continuous (y i)` and `Continuous (s i)` (`0 sorry`):** -/
theorem activeSupport_eq_of_isPreconnected {Q R κ : Type*}
    [TopologicalSpace Q]
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [TopologicalSpace R] [OrderTopology R]
    [Fintype κ]
    (y s : κ → Q → R) (hy : ∀ i, Continuous (y i)) (hs : ∀ i, Continuous (s i))
    {C : Set Q} (hC : IsPreconnected C)
    (hstrict : ∀ i, ∀ q ∈ C, 0 < y i q ∨ 0 < s i q)
    (hcomp : ∀ i, ∀ q ∈ C, y i q * s i q = 0)
    {q₁ q₂ : Q} (h₁ : q₁ ∈ C) (h₂ : q₂ ∈ C) :
    activeSupport y q₁ = activeSupport y q₂ :=
  activeSupport_eq_of_isOpen y s
    (fun i => isOpen_lt continuous_const (hy i))
    (fun i => isOpen_lt continuous_const (hs i))
    hC hstrict hcomp h₁ h₂


end QOU.BraidKnot
