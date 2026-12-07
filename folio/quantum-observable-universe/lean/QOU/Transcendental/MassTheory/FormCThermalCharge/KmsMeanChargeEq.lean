import QOU.Transcendental.MassTheory.FormCThermalCharge.DeltaB3EqThermal

/-!
# `FormCThermalCharge`, step 2 of 3: `kmsMeanCharge_eq`

Split from `QOU.Transcendental.MassTheory.FormCThermalCharge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCThermalCharge.lean`.

Archimedean step: T3 kmsMeanCharge_eq
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace FormCThermalCharge
open Real AlphaEmFormCConditionalContent

/-- The KMS mean Reeb charge of one mode per weight `n ≥ 0`, Gibbs weights `σ_q|_{A_n}`. -/
noncomputable def kmsMeanCharge (q : ℝ) : ℝ :=
  (∑' n : ℕ, (n : ℝ) * thermalEigen q n) / (∑' n : ℕ, thermalEigen q n)

/-- **`⟨ξ⟩_{KMS} = 1/(q² − 1)`** for `q > 1`. -/
theorem kmsMeanCharge_eq {q : ℝ} (hq : 1 < q) : kmsMeanCharge q = 1 / (q ^ 2 - 1) := by
  have hq2 : 1 < q ^ 2 := by nlinarith
  set u : ℝ := (q ^ 2)⁻¹ with hu
  have hu0 : 0 ≤ u := by positivity
  have hu1 : u < 1 := inv_lt_one_of_one_lt₀ hq2
  have hnorm : ‖u‖ < 1 := by rw [Real.norm_eq_abs, abs_of_nonneg hu0]; exact hu1
  unfold kmsMeanCharge thermalEigen
  rw [← hu, tsum_coe_mul_geometric_of_norm_lt_one hnorm, tsum_geometric_of_lt_one hu0 hu1]
  have h1u : 1 - u ≠ 0 := by linarith
  have hq2' : q ^ 2 - 1 ≠ 0 := by linarith
  have hqq : q ^ 2 ≠ 0 := by positivity
  rw [hu]
  field_simp

end FormCThermalCharge
end QOU.Archimedean
