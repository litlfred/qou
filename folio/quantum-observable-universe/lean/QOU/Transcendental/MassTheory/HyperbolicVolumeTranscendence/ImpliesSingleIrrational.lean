import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.InfinitelyManyNonzero
import QOU.BraidsAndKnots.KnotTheory
import QOU.BraidsAndKnots.KnotRegistry
import QOU.LiftingDescent.YekutieliTriple
import QOU.MassTheory.ArchimedeanMassFormula
import QOU.Core.MonomialNotRational
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `HyperbolicVolumeTranscendence`, step 6 of 7: `implies_single_irrational`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 implies_single_irrational
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

/-- **Algebraic independence implies irrationality of each volume.**

    The proof is a 2-monomial contradiction: if `vol_v = (r : ℝ)` for some
    `r : ℚ`, then the polynomial `P(v) = v − r` (support `{(1,0,0),(0,0,0)}`
    resp. the appropriate unit index) gives a nontrivial zero polynomial
    relation, contradicting `HyperbolicVolumeIndependence.no_relation`.

    Note: `BorelZagierQOU` alone is insufficient for this implication.
    ℚ-linear independence of {vol_4_1, vol_5_2, vol_B3} does not exclude the
    possibility that some volume equals a rational (counterexample: {1, π, e}
    is ℚ-linearly independent yet 1 ∈ ℚ).  Algebraic independence is needed,
    and is the correct hypothesis here.

    Ref: [zagier1986] https://doi.org/10.1007/BFb0084581 -/
theorem implies_single_irrational
    [hvi : HyperbolicVolumeIndependence] : SingleVolumeIrrational where
  vol_4_1_irrational := by
    rintro ⟨r, hr⟩
    exact QOU.Core.monomial_ne_algebraMap (R := ℚ) hvi.no_relation (e := (1, 0, 0)) (by decide) r (by simpa using hr)
  vol_5_2_irrational := by
    rintro ⟨r, hr⟩
    exact QOU.Core.monomial_ne_algebraMap (R := ℚ) hvi.no_relation (e := (0, 1, 0)) (by decide) r (by simpa using hr)
  vol_B3_irrational := by
    rintro ⟨r, hr⟩
    exact QOU.Core.monomial_ne_algebraMap (R := ℚ) hvi.no_relation (e := (0, 0, 1)) (by decide) r (by simpa using hr)

end QOU.Archimedean
