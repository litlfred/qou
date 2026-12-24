import QOU.Transcendental.MassTheory.MTower.ColourFidelityReal.ColourWeightHasSum

/-!
# `ColourFidelityReal`, step 2 of 3: `verma_weights_hasSum`

Split from `QOU.Transcendental.MassTheory.MTower.ColourFidelityReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ColourFidelityReal.lean`.

Archimedean step: T2 verma_weights_hasSum
-/

set_option autoImplicit false
namespace QOU.MTower.ColourFidelity

theorem verma_weights_hasSum {q : ℝ} (hq : 1 < q) :
    HasSum (fun m : ℕ => (q ^ (2 * m + 1))⁻¹) (1 / (q - q⁻¹)) := by
  have hq0 : 0 < q := by linarith
  have hr0 : 0 ≤ (q ^ 2)⁻¹ := by positivity
  have hr1 : (q ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ (one_lt_pow₀ hq (by norm_num))
  have hg := (hasSum_geometric_of_lt_one hr0 hr1).mul_left q⁻¹
  have hfun : (fun m : ℕ => q⁻¹ * ((q ^ 2)⁻¹) ^ m) = fun m : ℕ => (q ^ (2 * m + 1))⁻¹ := by
    funext m; rw [inv_pow, ← pow_mul, pow_succ, mul_inv, mul_comm]
  rw [hfun] at hg
  convert hg using 1
  have hq2 : q ^ 2 - 1 ≠ 0 := by nlinarith
  field_simp

end QOU.MTower.ColourFidelity
