import Mathlib.MeasureTheory.Integral.Bochner.Basic
import MathlibExt.InjectionPairs
import MathlibExt.PairPatternWords
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt

/-!
# Blitvić's two-parameter central limit theorem

Archimedean step: T3 `integral_edgeFactor`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory Filter Topology
open InjectionPairs PairPartitionWeight PairPatternWords

namespace QOU.Transcendental.Analysis.BlitvicTwoParameterClt

variable {m : ℕ}

/-- The mean of the factor of an edge does not depend on the order of the labels. -/
theorem integral_edgeFactor {ν : MeasureTheory.Measure ℝ} [IsProbabilityMeasure ν] {q t : ℝ} (ht : 0 < t)
    (h1 : ∫ x : ℝ, x ∂ν = q * t⁻¹) (h2 : ∫ x : ℝ, x ^ 2 ∂ν = 1) (V : Equiv.Perm (Fin m))
    (e : Edge (Opener V)) (o : Bool) : ∫ x, edgeFactor V t e o x ∂ν = edgeMean V q t e.1.1.1 e.1.2.1 := by
  unfold edgeFactor edgeMean
  split_ifs
  · simp
  · rw [integral_const_mul, h1]; field_simp
  · have : (fun x : ℝ => x * (t * x)) = fun x => t * x ^ 2 := by funext x; ring
    rw [this, integral_const_mul, h2, mul_one]
  · simp

end QOU.Transcendental.Analysis.BlitvicTwoParameterClt
