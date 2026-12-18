import QOU.Transcendental.Zeta.GammaMultiplication.ProdGammaAddDiv
import QOU.Transcendental.Zeta.GammaMultiplication
import MathlibExt.RootsOfUnityProduct
import QOU.Core.GammaMultiplicationAlgebra
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# `GammaMultiplication`, step 10 of 10: `gauss_multiplication`

Split from `QOU.Transcendental.Zeta.GammaMultiplication` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GammaMultiplication.lean`, which holds step 1.

Archimedean step: T1 gauss_multiplication
-/

namespace QOU.Transcendental.Zeta.GammaMultiplication
open Complex Finset RootsOfUnityProduct
open scoped Real Topology
noncomputable section

/-- **Gauss multiplication formula** over `ℂ`. -/
theorem gauss_multiplication (n : ℕ) (hn : 1 ≤ n) (z : ℂ) :
    ∏ k ∈ range n, Gamma (z + k / n) =
      (2 * π) ^ (((n : ℂ) - 1) / 2) * (n : ℂ) ^ ((1 : ℂ) / 2 - n * z) * Gamma (n * z) := by
  have hn0 : (n : ℂ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
  suffices (fun z : ℂ => ∏ k ∈ range n, (Gamma (z + k / n))⁻¹) = fun z : ℂ =>
      ((2 * π : ℂ) ^ (((n : ℂ) - 1) / 2))⁻¹ * (n : ℂ) ^ ((n : ℂ) * z - 1 / 2) *
        (Gamma ((n : ℂ) * z))⁻¹ by
    have h := congr_arg Inv.inv (congr_fun this z)
    simp only [prod_inv_distrib, inv_inv, mul_inv] at h
    rw [h, ← cpow_neg, neg_sub]
  have h1 : AnalyticOnNhd ℂ (fun z : ℂ => ∏ k ∈ range n, (Gamma (z + k / n))⁻¹) Set.univ := by
    refine DifferentiableOn.analyticOnNhd ?_ isOpen_univ
    refine (Differentiable.fun_finset_prod fun k _ => ?_).differentiableOn
    exact differentiable_one_div_Gamma.comp (differentiable_id.add (differentiable_const _))
  have h2 : AnalyticOnNhd ℂ (fun z : ℂ =>
      ((2 * π : ℂ) ^ (((n : ℂ) - 1) / 2))⁻¹ * (n : ℂ) ^ ((n : ℂ) * z - 1 / 2) *
        (Gamma ((n : ℂ) * z))⁻¹) Set.univ := by
    refine DifferentiableOn.analyticOnNhd ?_ isOpen_univ
    refine (Differentiable.mul ?_ ?_).differentiableOn
    · refine (differentiable_const _).mul fun t => ?_
      exact DifferentiableAt.const_cpow ((differentiableAt_id.const_mul _).sub_const _) (Or.inl hn0)
    · exact differentiable_one_div_Gamma.comp (differentiable_id.const_mul _)
  have h3 : Filter.Tendsto ((↑) : ℝ → ℂ) (𝓝[≠] 1) (𝓝[≠] 1) := by
    rw [tendsto_nhdsWithin_iff]; constructor
    · exact tendsto_nhdsWithin_of_tendsto_nhds continuous_ofReal.continuousAt
    · exact eventually_nhdsWithin_iff.mpr (Filter.Eventually.of_forall fun t ht => ofReal_ne_one.mpr ht)
  refine AnalyticOnNhd.eq_of_frequently_eq h1 h2 (h3.frequently ?_)
  refine ((Filter.Eventually.filter_mono nhdsWithin_le_nhds) ?_).frequently
  refine (eventually_gt_nhds zero_lt_one).mp (Filter.Eventually.of_forall fun t ht => ?_)
  have hR := GaussReal.prod_Gamma_add_div n (by omega) ht
  have hR' := congrArg ((↑) : ℝ → ℂ) hR
  push_cast [← Gamma_ofReal] at hR'
  rw [ofReal_cpow (by positivity), ofReal_cpow (by positivity)] at hR'
  push_cast at hR'
  rw [prod_inv_distrib, hR', mul_inv, mul_inv, ← cpow_neg (n : ℂ), neg_sub]

end
end QOU.Transcendental.Zeta.GammaMultiplication
