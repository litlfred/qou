import QOU.Transcendental.MassTheory.MTower.SuqHaarReal.SummableLogGeom

/-!
# `SuqHaarReal`, step 4 of 7: `verma_qdim_hasSum`

Split from `QOU.Transcendental.MassTheory.MTower.SuqHaarReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SuqHaarReal.lean`.

Archimedean step: T2 verma_qdim_hasSum
-/

set_option autoImplicit false
namespace QOU.MTowerF10

theorem verma_qdim_hasSum {q : ℝ} (hq : 1 < q) :
    HasSum (fun m : ℕ => q⁻¹ ^ (2 * m + 1)) (1 / (q - q⁻¹)) := by
  have hu0 : 0 ≤ q⁻¹ ^ 2 := by positivity
  have hu1 : q⁻¹ ^ 2 < 1 := by
    have h1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    have h0 : 0 < q⁻¹ := by positivity
    nlinarith
  have hg := (hasSum_geometric_of_lt_one hu0 hu1).mul_left q⁻¹
  have hq0 : q ≠ 0 := by positivity
  have hd : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < q := lt_trans (inv_lt_one_of_one_lt₀ hq) hq
    linarith
  have hd2 : 1 - q⁻¹ ^ 2 ≠ 0 := by linarith
  convert hg using 1
  · funext m; rw [pow_add, pow_mul]; ring
  · have hqu : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
    rw [eq_comm, ← div_eq_mul_inv, div_eq_div_iff hd2 hd]
    linear_combination hqu

end QOU.MTowerF10
