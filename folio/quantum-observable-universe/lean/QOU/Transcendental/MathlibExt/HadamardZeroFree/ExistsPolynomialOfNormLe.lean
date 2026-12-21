import QOU.Transcendental.MathlibExt.HadamardZeroFree
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Algebra.Polynomial.BigOperators
import QOU.Transcendental.MathlibExt.BorelCaratheodory
import QOU.Transcendental.MathlibExt.BorelCaratheodory.NormLeOfReLe
import QOU.Transcendental.MathlibExt.HadamardFactorization
import QOU.Transcendental.MathlibExt.HadamardFactorization.HadamardFactorization

/-!
# `HadamardZeroFree`, step 2 of 5: `exists_polynomial_of_norm_le`

Split from `QOU.Transcendental.MathlibExt.HadamardZeroFree` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_polynomial_of_norm_le
-/


open Complex Metric Set Filter Topology
open scoped NNReal ENNReal Real

namespace HadamardZeroFree


/-- **Generalised Liouville.** An entire function with `‖h z‖ ≤ K (1 + ‖z‖)^ρ`, `0 ≤ ρ`,
is a polynomial of `natDegree ≤ ρ`. -/
theorem exists_polynomial_of_norm_le {h : ℂ → ℂ} (hh : Differentiable ℂ h) {ρ K : ℝ}
    (hρ : 0 ≤ ρ) (hb : ∀ z, ‖h z‖ ≤ K * (1 + ‖z‖) ^ ρ) :
    ∃ g : Polynomial ℂ, (g.natDegree : ℝ) ≤ ρ ∧ ∀ z, h z = g.eval z := by
  set N := ⌊ρ⌋₊ with hN
  set p := cauchyPowerSeries h 0 ((1 : ℝ≥0) : ℝ) with hp
  refine ⟨∑ n ∈ Finset.range (N + 1), Polynomial.C (p.coeff n) * Polynomial.X ^ n, ?_, ?_⟩
  · have hdeg : (∑ n ∈ Finset.range (N + 1), Polynomial.C (p.coeff n) * Polynomial.X ^ n).natDegree
        ≤ N := by
      refine Polynomial.natDegree_sum_le_of_forall_le _ _ (fun n hn => ?_)
      refine (Polynomial.natDegree_C_mul_X_pow_le _ _).trans ?_
      simp only [Finset.mem_range] at hn; omega
    exact (Nat.cast_le.mpr hdeg).trans (Nat.floor_le hρ)
  · intro z
    have hs := (hh.hasFPowerSeriesOnBall 0 (R := 1) one_pos).hasSum
      (y := z) (by simp)
    rw [zero_add] at hs
    have hz : ∀ n ∉ Finset.range (N + 1), (p n fun _ => z) = 0 := by
      intro n hn
      simp only [Finset.mem_range, not_lt] at hn
      have hlt : ρ < n := lt_of_lt_of_le (Nat.lt_floor_add_one ρ) (by exact_mod_cast hn)
      rw [FormalMultilinearSeries.apply_eq_pow_smul_coeff,
        coeff_eq_zero_of_norm_le hh hρ hb hlt, smul_zero]
    rw [hs.unique (hasSum_sum_of_ne_finset_zero hz)]
    rw [Polynomial.eval_finset_sum]
    refine Finset.sum_congr rfl (fun n _ => ?_)
    rw [FormalMultilinearSeries.apply_eq_pow_smul_coeff, smul_eq_mul, Polynomial.eval_mul,
      Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X, mul_comm]


end HadamardZeroFree
