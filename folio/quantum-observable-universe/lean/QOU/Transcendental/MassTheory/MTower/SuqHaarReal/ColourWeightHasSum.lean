import QOU.Transcendental.MassTheory.MTower.SuqHaarReal.HaarVsDilationSummand

/-!
# `SuqHaarReal`, step 6 of 7: `colour_weight_hasSum`

Split from `QOU.Transcendental.MassTheory.MTower.SuqHaarReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SuqHaarReal.lean`.

Archimedean step: T2 colour_weight_hasSum
-/

set_option autoImplicit false
namespace QOU.MTowerF10

theorem colour_weight_hasSum {q : ℝ} (hq : 1 < q) :
    HasSum (fun k : ℕ => (q ^ (k + 1) - q⁻¹ ^ (k + 1)) / (q - q⁻¹) / (q + q⁻¹) ^ k)
      ((q + q⁻¹) ^ 2) := by
  have hq0 : 0 < q := by linarith
  have hqi : 0 < q⁻¹ := inv_pos.mpr hq0
  have hs : 0 < q + q⁻¹ := by positivity
  have hd : q - q⁻¹ ≠ 0 := by
    have : q⁻¹ < q := lt_trans (inv_lt_one_of_one_lt₀ hq) hq
    linarith
  set a := q / (q + q⁻¹) with ha
  set b := q⁻¹ / (q + q⁻¹) with hb
  have ha0 : 0 ≤ a := by positivity
  have hb0 : 0 ≤ b := by positivity
  have ha1 : a < 1 := by rw [ha, div_lt_one hs]; linarith
  have hb1 : b < 1 := by rw [hb, div_lt_one hs]; linarith
  have hA := (hasSum_geometric_of_lt_one ha0 ha1).mul_left (q / (q - q⁻¹))
  have hB := (hasSum_geometric_of_lt_one hb0 hb1).mul_left (q⁻¹ / (q - q⁻¹))
  have hAB := hA.sub hB
  have hqq0 : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0.ne'
  have hq2 : -1 + q ^ 2 ≠ 0 := by nlinarith
  convert hAB using 1
  · funext k
    rw [ha, hb, div_pow, div_pow]
    have hsk : (q + q⁻¹) ^ k ≠ 0 := pow_ne_zero _ hs.ne'
    field_simp
    ring_nf
    linear_combination (-(q⁻¹ ^ k * (-1 + q ^ 2)⁻¹)) * hqq0
  · have h1 : 1 - a ≠ 0 := by linarith
    have h2 : 1 - b ≠ 0 := by linarith
    have e1 : 1 - a = q⁻¹ / (q + q⁻¹) := by
      rw [ha]; field_simp; ring
    have e2 : 1 - b = q / (q + q⁻¹) := by
      rw [hb]; field_simp; ring
    rw [e1, e2]
    field_simp
    ring_nf
    field_simp
    ring

end QOU.MTowerF10
