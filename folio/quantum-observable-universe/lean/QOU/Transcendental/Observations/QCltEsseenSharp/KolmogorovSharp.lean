import QOU.Transcendental.Observations.QCltEsseenSharp.EsseenConstLe

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `kolmogorov_sharp`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Esseen
open QOU.Observations.QCltEsseenSmoothing QOU.Observations.QCltEsseenCharFun
open QOU.Observations.QCltBerryEsseenCited
variable {ν : Measure ℝ}

/-- **Berry–Esseen at the sharp rate from uniform cumulant bounds, proved.** Let `μ` be a
centred probability law on `ℝ` with `E e^{tX} < ∞` for all `t`, `Var μ > 0`, and FMN uniform
cumulant bounds with parameters `(D, N, A)`. With `C₀ = (N/D)·(2eDA/√Var)³`, for every `a`,
`|ℙ[X ≤ a√Var] − Φ(a)| ≤ 15·C₀`. -/
theorem kolmogorov_sharp {μ : Measure ℝ} [IsProbabilityMeasure μ]
    (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) (hcent : ∫ x, x ∂μ = 0)
    (hvar : 0 < variance id μ) {N D A : ℝ} (hN : 0 < N) (hD : 0 < D) (hA : 0 < A)
    (hcum : UniformCumulantBound μ N D A) (a : ℝ) :
    |μ.real (Iic (a * √(variance id μ))) - (gaussianReal 0 1).real (Iic a)|
      ≤ 15 * C0 μ N D A := by
  set σ := √(variance id μ) with hσ
  have hσpos : 0 < σ := Real.sqrt_pos.2 hvar
  set C := C0 μ N D A with hCdef
  have hCpos : 0 < C := by
    rw [hCdef, C0]; have := Real.exp_pos 1; positivity
  have hmeas : Measurable fun x : ℝ => σ⁻¹ * x := measurable_const.mul measurable_id
  set ν := μ.map (fun x : ℝ => σ⁻¹ * x) with hν
  haveI : IsProbabilityMeasure ν := (Measure.isProbabilityMeasure_map_iff hmeas.aemeasurable).2 inferInstance
  have hνi : Integrable id ν := by
    rw [hν, integrable_map_measure measurable_id.aestronglyMeasurable hmeas.aemeasurable]
    exact (integrable_id_of_exp hexp).const_mul σ⁻¹
  have hT : 0 < 1 / (4 * C) := by positivity
  have hψ : ∀ t : ℝ, |t| ≤ 1 / (4 * C) →
      ‖charFun ν t - (Real.exp (-t ^ 2 / 2) : ℂ)‖ ≤ C * |t| ^ 3 * Real.exp (-t ^ 2 / 4) :=
    fun t ht => by
      rw [hν, charFun_map_mul, ← div_eq_inv_mul]
      exact norm_charFun_sub_le hexp hcent hvar hN hD hA hcum ht
  have hF : ν.real (Iic a) = μ.real (Iic (a * σ)) := by
    rw [hν, map_measureReal_apply hmeas measurableSet_Iic]
    congr 1
    ext x
    simp only [mem_preimage, mem_Iic, inv_mul_le_iff₀ hσpos]
    rw [mul_comm]
  have key := esseen hνi hT hCpos.le hψ a
  rw [hF] at key
  refine key.trans ?_
  have hk := esseen_const_le
  have e : 4 * C / √π + 24 * (√(2 * π))⁻¹ / (π * (1 / (4 * C)))
      = C * (4 / √π + 96 * (√(2 * π))⁻¹ / π) := by
    field_simp; ring
  rw [e]
  nlinarith

end Esseen
end QOU.Observations.QCltEsseenSharp
