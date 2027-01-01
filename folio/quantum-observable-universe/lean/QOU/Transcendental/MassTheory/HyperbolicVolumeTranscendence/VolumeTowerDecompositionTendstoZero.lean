import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.BraidsAndKnots.KnotTheory
import QOU.BraidsAndKnots.KnotRegistry
import QOU.LiftingDescent.YekutieliTriple
import QOU.MassTheory.ArchimedeanMassFormula
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `HyperbolicVolumeTranscendence`, step 2 of 7: `VolumeTowerDecomposition.tendsto_zero`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 VolumeTowerDecomposition.tendsto_zero
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

/-- The level contributions tend to zero.
    Proved: summable ⟹ terms → 0. -/
theorem VolumeTowerDecomposition.tendsto_zero
    (vtd : VolumeTowerDecomposition) :
    Filter.Tendsto vtd.levelContribution Filter.atTop (nhds 0) :=
  vtd.sum_eq.summable.tendsto_atTop_zero


end QOU.Archimedean
