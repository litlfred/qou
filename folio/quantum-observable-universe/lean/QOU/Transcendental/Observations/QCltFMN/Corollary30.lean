import QOU.Transcendental.Observations.QCltFMN.NormCharFunSubLeRate
import QOU.Transcendental.Observations.QCltFMN.ConstLe
import QOU.Transcendental.Observations.QCltEsseenSharp.Esseen

/-!
# `QCltFMN`, step 12 of 12: `fmnCorollary30`

Part of the proof of Féray–Méliot–Nikeghbali, Corollary 30; overview in
`QOU.Transcendental.Observations.QCltFMN`.

Archimedean step: T3 `fmnCorollary30`
-/

namespace QOU.Observations.QCltFMN

open MeasureTheory ProbabilityTheory Filter Topology Set
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltEsseenCharFun
open QOU.Observations.QCltEsseenSharp

variable {μ : Measure ℝ} {N D A : ℝ}

/-- **Féray–Méliot–Nikeghbali, Corollary 30**, proved with the constant `76.36` of the source
and only a finite moment generating function near `0`.

Cited result: arxiv-1705.10485v2#corollary:30

-- Ref: [feray-meliot-nikeghbali2019] Corollary 30, §4.1 -/
theorem fmnCorollary30 : FMNCorollary30 := by
  intro μ _ N D A hN hD hA h hcent hvar hcum a
  set V := variance id μ with hV
  set σ := √V with hσ
  have hσpos : 0 < σ := Real.sqrt_pos.2 hvar
  have hBpos : 0 < rate V N D A := by rw [rate_eq hvar hN hD]; positivity
  set B := rate V N D A with hB
  have hmeas : Measurable fun x : ℝ => σ⁻¹ * x := measurable_const.mul measurable_id
  set ν := μ.map (fun x : ℝ => σ⁻¹ * x) with hν
  haveI : IsProbabilityMeasure ν := (Measure.isProbabilityMeasure_map_iff hmeas.aemeasurable).2 inferInstance
  have hid : Integrable id μ := by
    simpa using! integrable_pow_of_mem_interior_integrableExpSet (zero_mem_interior h) 1
  have hνi : Integrable id ν := by
    rw [hν, integrable_map_measure measurable_id.aestronglyMeasurable hmeas.aemeasurable]
    exact hid.const_mul σ⁻¹
  have hψ : ∀ t : ℝ, |t| ≤ 1 / (20 * B) →
      ‖charFun ν t - (Real.exp (-t ^ 2 / 2) : ℂ)‖
        ≤ 22 / 5 * B * |t| ^ 3 * Real.exp (-t ^ 2 / 4) := fun t ht => by
    rw [hν, charFun_map_mul, ← div_eq_inv_mul]
    exact norm_charFun_sub_le_rate h hcent hvar hN hD hA hcum ht
  have hF : ν.real (Iic a) = μ.real (Iic (a * σ)) := by
    rw [hν, map_measureReal_apply hmeas measurableSet_Iic]
    congr 1
    ext x
    simp only [mem_preimage, mem_Iic, inv_mul_le_iff₀ hσpos]
    rw [mul_comm]
  have key := esseen hνi (by positivity) (by positivity) hψ a
  rw [hF] at key
  refine key.trans ?_
  have e : 4 * (22 / 5 * B) / √Real.pi + 24 * (√(2 * Real.pi))⁻¹ / (Real.pi * (1 / (20 * B)))
      = (4 * (22 / 5) / √Real.pi + 480 * (√(2 * Real.pi))⁻¹ / Real.pi) * B := by
    field_simp; ring
  rw [e, show (7636 / 100 : ℝ) * A ^ 3 / (√(V / (N * D))) ^ 3 * √(D / N) = 7636 / 100 * B by
    rw [hB, rate]; ring]
  exact mul_le_mul_of_nonneg_right fmn_const_le hBpos.le

end QOU.Observations.QCltFMN
