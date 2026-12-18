import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.EventuallySmall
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
# `HyperbolicVolumeTranscendence`, step 4 of 7: `volumeTowerDecomp_canonical_levels_ne_zero`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 volumeTowerDecomp_canonical_levels_ne_zero
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

/-- Every level contribution of `volumeTowerDecomp_4_1`, `volumeTowerDecomp_5_2`,
    and `volumeTowerDecomp_B3` is non-zero (`Φ_n ≠ 0` for all `n : ℕ`). -/
theorem volumeTowerDecomp_canonical_levels_ne_zero
    (tower : QOU.Torsion.RecursiveBraneTower) (n : ℕ) :
    (volumeTowerDecomp_4_1 tower).levelContribution n ≠ 0 ∧
    (volumeTowerDecomp_5_2 tower).levelContribution n ≠ 0 ∧
    (volumeTowerDecomp_B3 tower).levelContribution n ≠ 0 :=
  ⟨geometricDecomposition_level_ne_zero tower vol_4_1 vol_4_1_pos n,
   geometricDecomposition_level_ne_zero tower vol_5_2 vol_5_2_pos n,
   geometricDecomposition_level_ne_zero tower vol_B3 vol_B3_pos n⟩

/-! ## §6  Chern–Simons evaluation faithfulness (Proposition)

A non-trivial obstruction κ_n ≠ 0 produces a non-zero volume
contribution Φ_n(K) ≠ 0.  This is the bridge from cohomology
to analysis. -/


end QOU.Archimedean
