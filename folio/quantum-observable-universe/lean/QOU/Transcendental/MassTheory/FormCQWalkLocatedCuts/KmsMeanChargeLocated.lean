import QOU.Transcendental.MassTheory.FormCQWalkLocatedCuts.DeltaB2ConvergesTo
import QOU.Transcendental.MassTheory.FormCThermalCharge.KmsMeanChargeEq

/-!
# `FormCQWalkLocatedCuts`, step 2 of 4: `kmsMeanCharge_located`

Split from `QOU.Transcendental.MassTheory.FormCQWalkLocatedCuts` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCQWalkLocatedCuts.lean`.

Archimedean step: T2 kmsMeanCharge_located
-/

set_option autoImplicit false
namespace QOU.Transcendental.FormCQWalkLocatedCuts
open QOU.Core.CutLimit
open QOU.Transcendental.GeometricSeriesLocatedCut (convergesTo_tsum_of_abs_le_geometric)
open QOU.Transcendental.InvSquareRateLocatedCut (convergesTo_tsum_of_abs_le_inv_sq)
open scoped Nat

/-! ### The KMS mean charge -/

/-- **The KMS mean charge is a quotient of located cuts** for `q > 1`: numerator and
denominator converge by explicit geometric rates, and the quotient is `1/(q² − 1)`. -/
theorem kmsMeanCharge_located {q : ℝ} (hq : 1 < q) :
    ConvergesTo
        (fun N => ∑ n ∈ Finset.range N, (n : ℝ) * QOU.Archimedean.FormCThermalCharge.thermalEigen q n)
        (∑' n : ℕ, (n : ℝ) * QOU.Archimedean.FormCThermalCharge.thermalEigen q n) ∧
      ConvergesTo
        (fun N => ∑ n ∈ Finset.range N, QOU.Archimedean.FormCThermalCharge.thermalEigen q n)
        (∑' n : ℕ, QOU.Archimedean.FormCThermalCharge.thermalEigen q n) ∧
      QOU.Archimedean.FormCThermalCharge.kmsMeanCharge q =
        (∑' n : ℕ, (n : ℝ) * QOU.Archimedean.FormCThermalCharge.thermalEigen q n) /
          (∑' n : ℕ, QOU.Archimedean.FormCThermalCharge.thermalEigen q n) ∧
      QOU.Archimedean.FormCThermalCharge.kmsMeanCharge q = 1 / (q ^ 2 - 1) := by
  have hq2 : 1 < q ^ 2 := by nlinarith
  have hu0 : 0 ≤ (q ^ 2)⁻¹ := by positivity
  have hu1 : (q ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq2
  have he : ∀ n : ℕ, QOU.Archimedean.FormCThermalCharge.thermalEigen q n = (q ^ 2)⁻¹ ^ n :=
    fun _ => rfl
  set u : ℝ := (q ^ 2)⁻¹ with hu
  have h1u : (0 : ℝ) < 1 + u := by linarith
  set r : ℝ := (1 + u) / 2 with hr
  set ρ : ℝ := 2 * u / (1 + u) with hρ
  have hr0 : 0 ≤ r := by positivity
  have hr1 : r < 1 := by rw [hr]; linarith
  have hρ0 : 0 ≤ ρ := by positivity
  have hρ1 : ρ < 1 := by rw [hρ, div_lt_one h1u]; linarith
  have hρr : ρ * r = u := by
    rw [hρ, hr]; field_simp
  refine ⟨?_, ?_, rfl, QOU.Archimedean.FormCThermalCharge.kmsMeanCharge_eq hq⟩
  · refine convergesTo_tsum_of_abs_le_geometric (C := ρ / (1 - ρ) ^ 2) hr0 hr1 fun n => ?_
    rw [he, abs_of_nonneg (by positivity), ← hρr, mul_pow, ← mul_assoc]
    exact mul_le_mul_of_nonneg_right (nat_mul_pow_le hρ0 hρ1 n) (pow_nonneg hr0 n)
  · refine convergesTo_tsum_of_abs_le_geometric (C := 1) hu0 hu1 fun n => ?_
    rw [he, abs_of_nonneg (by positivity), one_mul]

end QOU.Transcendental.FormCQWalkLocatedCuts
