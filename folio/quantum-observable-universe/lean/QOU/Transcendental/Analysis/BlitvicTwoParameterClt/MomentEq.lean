import Mathlib.LinearAlgebra.Multilinear.Basic
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.PwS
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt.Words

/-!
# Blitvić's two-parameter central limit theorem

Archimedean step: T3 `moment_eq`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open Filter Topology
open InjectionPairs PairPartitionWeight PairPatternWords

namespace QOU.Transcendental.Analysis.BlitvicTwoParameterClt

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A]

/-- A mixed moment, expanded over words. -/
theorem moment_eq [StarModule ℂ A] (φ : A →ₗ[ℂ] ℂ) (b : ℕ → A) (N : ℕ) {m : ℕ} (ε : Fin m → Bool) :
    moment φ b N ε = ((Real.sqrt N : ℂ) ^ m)⁻¹ *
      ∑ i ∈ Fintype.piFinset fun _ : Fin m => Finset.range N, wordMoment φ b ε i := by
  unfold moment wordMoment
  simp only [pw_S]
  have h := (MultilinearMap.mkPiAlgebraFin ℂ m A).map_smul_univ
    (fun _ => ((Real.sqrt N)⁻¹ : ℂ)) fun k => ∑ j ∈ Finset.range N, letter b (j, ε k)
  simp only [MultilinearMap.mkPiAlgebraFin_apply] at h
  rw [h, map_smul, prod_sum_expand (Finset.range N) fun k j => letter b (j, ε k), map_sum, smul_eq_mul,
    Finset.prod_const, Finset.card_univ, Fintype.card_fin, inv_pow]

end QOU.Transcendental.Analysis.BlitvicTwoParameterClt
