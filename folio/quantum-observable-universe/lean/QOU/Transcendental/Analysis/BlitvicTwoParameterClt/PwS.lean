import QOU.Transcendental.Analysis.BlitvicTwoParameterClt
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.Words

/-!
# Blitvić's two-parameter central limit theorem

Archimedean step: T3 `pw_S`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open Filter Topology
open InjectionPairs PairPartitionWeight PairPatternWords

namespace QOU.Transcendental.Analysis.BlitvicTwoParameterClt

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A]

/-- The two kinds of factors of a mixed moment. -/
theorem pw_S [StarModule ℂ A] (b : ℕ → A) (N : ℕ) (e : Bool) :
    pw (S b N) e = ((Real.sqrt N)⁻¹ : ℂ) • ∑ j ∈ Finset.range N, letter b (j, e) := by
  cases e
  · rfl
  · show star (((Real.sqrt N)⁻¹ : ℂ) • ∑ i ∈ Finset.range N, b i) = _
    rw [star_smul, star_sum]
    congr 1
    rw [Complex.star_def, map_inv₀, Complex.conj_ofReal]

end QOU.Transcendental.Analysis.BlitvicTwoParameterClt
