import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.VolumeTowerDecompCanonicalLevelsNeZero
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
# `HyperbolicVolumeTranscendence`, step 5 of 7: `infinitely_many_nonzero`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 infinitely_many_nonzero
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

/-- Given faithfulness and a non-collapsing tower, infinitely many
    level contributions are non-zero.  (Proved from the structure.) -/
theorem infinitely_many_nonzero
    (csf : CSEvaluationFaithful)
    (h_tower : ∀ n, Nonempty (csf.ylc.obstructionClass n)) :
    ∀ n, csf.vtd.levelContribution n ≠ 0 :=
  fun n => csf.faithful n (h_tower n)

/-! ## §7  Algebraic independence conjecture

The conjecture is stated as a class following the conjectural propagation
convention: the `sorry` on any instance IS the conjecture itself.  A
polynomial relation P(Vol(4₁), Vol(5₂), Vol(𝓑₃)) = 0 with P ≠ 0
would contradict the conjecture.

We state this without importing `MvPolynomial` to keep the build light.
The predicate is expressed directly: no non-trivial integer-coefficient
polynomial relation holds among the three volumes.

(Declared before §8's implication chain because the conditional theorems
there consume it; the class previously sat after its first use, which
broke the file under top-to-bottom elaboration.) -/

/-! ## §8  Number-theoretic conjectures (chain of implications)

  irrationality ⟸ ℚ-linear independence ⟸ algebraic independence -/


end QOU.Archimedean
