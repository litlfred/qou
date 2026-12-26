import Mathlib.MeasureTheory.Integral.Bochner.Basic
import MathlibExt.InjectionPairs
import MathlibExt.PairPatternWords
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt

/-!
# Blitvić's two-parameter central limit theorem

Archimedean step: T3 `integrable_edgeFactor`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory Filter Topology
open InjectionPairs PairPartitionWeight PairPatternWords

namespace QOU.Transcendental.Analysis.BlitvicTwoParameterClt

variable {m : ℕ}

/-- The factor of an edge is integrable, given two moments. -/
theorem integrable_edgeFactor {ν : MeasureTheory.Measure ℝ} [IsProbabilityMeasure ν] (h1 : MeasureTheory.Integrable (fun x : ℝ => x) ν)
    (h2 : MeasureTheory.Integrable (fun x : ℝ => x ^ 2) ν) (V : Equiv.Perm (Fin m)) (t : ℝ) (e : Edge (Opener V))
    (o : Bool) : MeasureTheory.Integrable (edgeFactor V t e o) ν := by
  unfold edgeFactor
  split_ifs
  · exact integrable_const _
  · exact h1.const_mul t
  · exact (h2.const_mul t).congr (Eventually.of_forall fun x => by ring)
  · exact integrable_const _

end QOU.Transcendental.Analysis.BlitvicTwoParameterClt
