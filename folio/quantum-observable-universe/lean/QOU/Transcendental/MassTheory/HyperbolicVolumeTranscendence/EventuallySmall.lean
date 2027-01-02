import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.VolumeTowerDecompositionTendstoZero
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
# `HyperbolicVolumeTranscendence`, step 3 of 7: `eventually_small`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eventually_small
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

/-- For any ε > 0, eventually |Φ_n(K)| < ε. -/
theorem eventually_small
    (vtd : VolumeTowerDecomposition) (ε : ℝ) (hε : 0 < ε) :
    ∃ N, ∀ n, n ≥ N → |vtd.levelContribution n| < ε := by
  have h := vtd.tendsto_zero
  rw [Metric.tendsto_atTop] at h
  obtain ⟨N, hN⟩ := h ε hε
  refine ⟨N, fun n hn => ?_⟩
  have := hN n hn
  -- `dist x 0 = |x|` on ℝ
  simpa [Real.dist_eq, sub_zero] using this


end QOU.Archimedean
