import QOU.Core.RothArithmetic
import QOU.Transcendental.MathlibExt.RothAuxiliaryInt
import MathlibExt.RothHouseBound
import MathlibExt.RothSelection

/-!
# `RothSiegelBound`: `‖auxMatrixInt‖ ≤ C · (2B)^{Σ r_h}` from coordinate house comparison

Split from `QOU.Transcendental.MathlibExt.RothSiegelBound` so that each module carries one
archimedean step (issue #12834, bean `qou-tnz0`).

Archimedean step: T3 norm_auxMatrixInt_le
-/

open NumberField Finset
open scoped RothSiegelNorm

namespace MvPolynomial

variable {K : Type*} [Field K] [NumberField K] {m : ℕ}

/-- **The matrix, in the same currency.**  `‖auxMatrixInt‖ ≤ C·(2B)^{Σ r_h}`, with `C` a constant
of `K` and `B` a bound on the `house` of the `α_h`. -/
theorem norm_auxMatrixInt_le (r : Fin m → ℕ) (α : Fin m → 𝓞 K) (μ : ℚ)
    {C B : ℝ} (hC0 : 0 ≤ C) (hB1 : 1 ≤ B)
    (hα : ∀ h, house ((algebraMap (𝓞 K) K) (α h)) ≤ B)
    (hC : ∀ (x : 𝓞 K) (l : Module.Free.ChooseBasisIndex ℤ (𝓞 K)),
      |(((RingOfIntegers.basis K).repr x l : ℤ) : ℝ)|
        ≤ C * house ((algebraMap (𝓞 K) K) x)) :
    ‖auxMatrixInt r α μ‖ ≤ C * (2 * B) ^ (∑ h, r h) := by
  have hB0 : (0 : ℝ) ≤ 2 * B := by linarith
  have hB1' : (1 : ℝ) ≤ 2 * B := by linarith
  have hCB0 : 0 ≤ C * (2 * B) ^ (∑ h, r h) := by positivity
  refine (pi_norm_le_iff_of_nonneg hCB0).mpr fun il =>
    (pi_norm_le_iff_of_nonneg hCB0).mpr fun n => ?_
  have hentry : ‖auxMatrixInt r α μ il n‖
      = |(((RingOfIntegers.basis K).repr
          (translateMatrix α (il.1 : Fin m →₀ ℕ) (n : Fin m →₀ ℕ)) il.2 : ℤ) : ℝ)| := by
    rw [auxMatrixInt, Int.norm_eq_abs]
  rw [hentry]
  refine le_trans (hC _ _) ?_
  have hhouse : house ((algebraMap (𝓞 K) K)
      (translateMatrix α (il.1 : Fin m →₀ ℕ) (n : Fin m →₀ ℕ)))
      ≤ (2 * B) ^ ((n : Fin m →₀ ℕ).sum fun _ e => e) := by
    rw [translateMatrix_map (algebraMap (𝓞 K) K) α]
    exact seminorm_translateMatrix_le submultSeminorm_house _ hB1 hα _ _ rfl _
  have hdeg : ((n : Fin m →₀ ℕ).sum fun _ e => e) ≤ ∑ h, r h := by
    rw [Finsupp.sum_fintype _ _ (fun _ => rfl)]
    exact Finset.sum_le_sum (fun h _ => (mem_idxBoxF r _).mp n.2 h)
  exact mul_le_mul_of_nonneg_left
    (le_trans hhouse (pow_le_pow_right₀ hB1' hdeg)) hC0

end MvPolynomial
