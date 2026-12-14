import QOU.Transcendental.MassTheory.MTower.SuqHaarReal.JacksonMomentHasSum

/-!
# `SuqHaarReal`, step 3 of 7: `summable_log_geom`

Split from `QOU.Transcendental.MassTheory.MTower.SuqHaarReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SuqHaarReal.lean`.

Archimedean step: T2 summable_log_geom
-/

set_option autoImplicit false
namespace QOU.MTowerF10

theorem summable_log_geom {q x : ℝ} (hq : 1 < q) (hx : 0 ≤ x) (j : ℕ) :
    Summable (fun m : ℕ => Real.log (1 + x * q⁻¹ ^ (2 * m + j))) := by
  have hu0 : 0 ≤ q⁻¹ := by positivity
  have hu1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hg : Summable (fun m : ℕ => x * q⁻¹ ^ j * (q⁻¹ ^ 2) ^ m) :=
    (summable_geometric_of_lt_one (by positivity) (by nlinarith)).mul_left _
  refine Summable.of_nonneg_of_le (fun m => Real.log_nonneg (by
      have : 0 ≤ x * q⁻¹ ^ (2 * m + j) := by positivity
      linarith)) (fun m => ?_) hg
  have hpos : 0 < 1 + x * q⁻¹ ^ (2 * m + j) := by
    have : 0 ≤ x * q⁻¹ ^ (2 * m + j) := by positivity
    linarith
  calc Real.log (1 + x * q⁻¹ ^ (2 * m + j)) ≤ 1 + x * q⁻¹ ^ (2 * m + j) - 1 :=
        Real.log_le_sub_one_of_pos hpos
    _ = x * q⁻¹ ^ j * (q⁻¹ ^ 2) ^ m := by ring

end QOU.MTowerF10
