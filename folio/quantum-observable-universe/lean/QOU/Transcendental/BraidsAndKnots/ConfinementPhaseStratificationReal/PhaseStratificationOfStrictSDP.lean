import QOU.Transcendental.BraidsAndKnots.ConfinementPhaseStratificationReal.MuEqOfIsPreconnected
import QOU.Transcendental.BraidsAndKnots.ConfinementPhaseStratificationReal
import QOU.BraidsAndKnots.ConfinementPhaseStratification
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# `ConfinementPhaseStratificationReal`, step 5 of 6: `phase_stratification_of_strictSDP`

Split from `QOU.Transcendental.BraidsAndKnots.ConfinementPhaseStratificationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 phase_stratification_of_strictSDP
-/


namespace QOU.BraidKnot

open Set QOU.Archimedean


/-- **Derived `ConfinedParticle` Phase Stratification for Continuous SDP Data (`0 sorry`):** -/
theorem phase_stratification_of_strictSDP
    {P : ConfinedParticle} {E ι κ : Type*}
    [TopologicalSpace E] [Finite ι] [Fintype κ]
    (M : StrictSDPAxisModel P E ι κ) :
    letI := M.toOpenModel.toHasRealAxisData
    IsOpen (confinementLocus P) ∧
    ContinuousOn (sigmaFReal P) (confinementLocus P) ∧
    (∀ C ⊆ confinementLocus P, IsPreconnected C →
      (∀ i, ∀ q ∈ C, 0 < M.y i q ∨ 0 < M.s i q) →
      (∀ i, ∀ q ∈ C, M.y i q * M.s i q = 0) →
      ∀ q₁ ∈ C, ∀ q₂ ∈ C,
        activeSupport M.y q₁ = activeSupport M.y q₂ ∧
        muReal P q₁ = muReal P q₂) :=
  phase_stratification_of_open_strictSDP M.toOpenModel


end QOU.BraidKnot
