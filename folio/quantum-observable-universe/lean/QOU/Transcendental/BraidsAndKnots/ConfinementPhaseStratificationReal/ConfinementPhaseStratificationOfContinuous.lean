import QOU.Transcendental.BraidsAndKnots.ConfinementPhaseStratificationReal.PhaseStratificationOfStrictSDP
import QOU.Transcendental.BraidsAndKnots.ConfinementPhaseStratificationReal
import QOU.BraidsAndKnots.ConfinementPhaseStratification
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# `ConfinementPhaseStratificationReal`, step 6 of 6: `ConfinementPhaseStratification_of_continuous`

Split from `QOU.Transcendental.BraidsAndKnots.ConfinementPhaseStratificationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ConfinementPhaseStratification_of_continuous
-/


namespace QOU.BraidKnot

open Set QOU.Archimedean


/-- **Continuous-Hypothesis Headline (`prop:confinement-phase-stratification`, `0 sorry`):** -/
theorem ConfinementPhaseStratification_of_continuous
    {Q E R ι κ : Type*}
    [TopologicalSpace Q] [TopologicalSpace E]
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [TopologicalSpace R] [OrderTopology R]
    [Finite ι] [Fintype κ]
    (g : ι → Q × E → R) (hg : ∀ i, Continuous (g i))
    (y s : κ → Q → R) (hy : ∀ i, Continuous (y i)) (hs : ∀ i, Continuous (s i)) :
    IsOpen (strictLocus g) ∧
    ∀ C ⊆ strictLocus g, IsPreconnected C →
      (∀ i, ∀ q ∈ C, 0 < y i q ∨ 0 < s i q) →
      (∀ i, ∀ q ∈ C, y i q * s i q = 0) →
      ∀ q₁ ∈ C, ∀ q₂ ∈ C,
        activeSupport y q₁ = activeSupport y q₂ ∧
        (activeSupport y q₁).card = (activeSupport y q₂).card :=
  ConfinementPhaseStratification g
    (fun i => isOpen_lt continuous_const (hg i))
    y s
    (fun i => isOpen_lt continuous_const (hy i))
    (fun i => isOpen_lt continuous_const (hs i))


end QOU.BraidKnot
