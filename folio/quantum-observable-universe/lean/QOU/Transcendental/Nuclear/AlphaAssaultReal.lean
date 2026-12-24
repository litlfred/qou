import QOU.Transcendental.Nuclear.AlphaAssaultReal.ExponentMono

/-!
# The assault time of the α and its interior nodes

The half-life is the assault time `2R/v`, `v = ħK/μ`, times the barrier factor. The present model
takes `K = k`, the wave number of the free decay energy: no potential energy inside the nucleus.

* `phase_gt_of_nodes`: with at least `m` interior nodes, `KR > (m + ½)π` in a flat well.
* `exponent_mono`: lowering the barrier anywhere lowers the exponent, raising it raises it.
* `flat_well_fastest`: for a given interior phase `∫₀ᴿ K`, the crossing time `∫₀ᴿ 1/K` is at least
  that of the flat well. So the flat well gives the largest possible reduction, not a typical one.

The node count comes from `QOU.Nuclear.PauliRelativeQuanta`. One statement per module, chained under
`AlphaAssaultReal/`. No measured value appears.

Archimedean step: T3 flat_well_fastest
-/

open Real Set intervalIntegral

namespace QOU.Transcendental.Nuclear.AlphaAssaultReal

/-- **The flat well is the fastest.** `R² ≤ (∫₀ᴿ K)(∫₀ᴿ 1/K)` for a positive continuous `K`, with
equality when `K` is constant. -/
theorem flat_well_fastest {K : ℝ → ℝ} {R : ℝ} (hR : 0 < R) (hK : ContinuousOn K (Icc 0 R))
    (hpos : ∀ r ∈ Icc 0 R, 0 < K r) :
    R ^ 2 ≤ (∫ r in (0 : ℝ)..R, K r) * ∫ r in (0 : ℝ)..R, 1 / K r := by
  have hi1 : IntervalIntegrable K MeasureTheory.volume 0 R := hK.intervalIntegrable_of_Icc hR.le
  have hi2 : IntervalIntegrable (fun r => 1 / K r) MeasureTheory.volume 0 R :=
    (continuousOn_const.div hK fun r hr => (hpos r hr).ne').intervalIntegrable_of_Icc hR.le
  set P := ∫ r in (0 : ℝ)..R, K r with hP
  set T := ∫ r in (0 : ℝ)..R, 1 / K r with hT
  have hP0 : 0 < P := intervalIntegral_pos_of_pos_on hi1
    (fun r hr => hpos r (Ioo_subset_Icc_self hr)) hR
  have hcst : IntervalIntegrable (fun _ : ℝ => 2 * (R / P)) MeasureTheory.volume 0 R :=
    intervalIntegrable_const
  have hc : (∫ r in (0 : ℝ)..R, (2 * (R / P) - (R / P) ^ 2 * K r)) ≤ T := by
    refine integral_mono_on hR.le (hcst.sub (hi1.const_mul _)) hi2 ?_
    intro r hr
    have hk := hpos r hr
    rw [le_div_iff₀ hk]
    nlinarith [sq_nonneg (R / P * K r - 1)]
  rw [integral_sub hcst (hi1.const_mul _), integral_const,
    integral_const_mul, ← hP, smul_eq_mul] at hc
  have h2 : (R - 0) * (2 * (R / P)) - (R / P) ^ 2 * P = R ^ 2 / P := by field_simp; ring
  rw [h2, div_le_iff₀ hP0] at hc
  linarith

end QOU.Transcendental.Nuclear.AlphaAssaultReal
