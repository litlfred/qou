import QOU.Transcendental.MathlibExt.SquareIntegrableBound.ExistsEnormLe

/-!
# The class of a form bounds its integrals over compact subsets of the cone, step 2 of 3: `exists_lintegral_le_enorm`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableBound`.

Archimedean step: T3 `SquareIntegrableForms.exists_lintegral_le_enorm`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms ManifoldForms HermitianSquares SmoothVectors
  HomogeneousRepresentation
open scoped Topology ContDiff ENNReal NNReal

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {l : Measure Aˣ} [l.IsMulLeftInvariant] [IsFiniteMeasureOnCompacts l]

/-- **The integral of a function on the group over a compact set** is bounded by the norm in `L²` of
the function on the quotient. -/
theorem exists_lintegral_le_enorm [ν.IsOpenPosMeasure] {K : Set Aˣ} (hK : IsCompact K) :
    ∃ M : ℝ≥0, ∀ (F : Lp E 2 ν) (U : A → E), IsRep F U →
      ∫⁻ g in K, ‖U ↑g⁻¹‖ₑ ∂l ≤ M * ‖F‖ₑ := by
  have : ProperSpace A := FiniteDimensional.proper_real A
  have hemb := Units.isOpenEmbedding_val (R := A)
  have : LocallyCompactSpace Aˣ := hemb.locallyCompactSpace
  have : SecondCountableTopology Aˣ := hemb.isEmbedding.secondCountableTopology
  have h₀ (a : Aˣ) : a • ((1 : Aˣ) : Aˣ ⧸ Λ) = a := by
    rw [MulAction.Quotient.smul_coe, smul_eq_mul, mul_one]
  have ho := HomogeneousRegular.isOpenMap_smul_quotient Λ ((1 : Aˣ) : Aˣ ⧸ Λ)
  have hy (U : Set Aˣ) (hU : U ∈ 𝓝 1) :=
    (Measure.measure_pos_of_mem_nhds ν (ho.image_mem_nhds hU)).ne'
  obtain ⟨C, hC, h⟩ := exists_lintegral_orbit_le (l := l) hy hK
  refine ⟨(C * (ν univ) ^ (1 / 2 : ℝ)).toNNReal, fun F U hU => ?_⟩
  let q (y : Aˣ ⧸ Λ) : E := U y.out
  have hq (a : Aˣ) : q a = U a := by
    have h₁ := hU.mul_right a _ (QuotientGroup.eq.1 (QuotientGroup.out_eq' (a : Aˣ ⧸ Λ)).symm)
    rwa [← Units.val_mul, mul_inv_cancel_left] at h₁
  have hqc : Continuous q := by
    refine (QuotientGroup.isOpenQuotientMap_mk (N := Λ)).isQuotientMap.continuous_iff.2 ?_
    exact (hU.contDiffOn.continuousOn.comp_continuous Units.continuous_val fun a => a.isUnit).congr
      fun a => (hq a).symm
  have hqF : F =ᵐ[ν] q := by
    filter_upwards [hU.ae_eq] with y hy
    obtain ⟨a, ha⟩ := QuotientGroup.mk_surjective y
    rw [hy a ha, ← ha, ← hq]
  have h₂ := h (fun y => ‖q y‖ₑ) hqc.enorm.measurable
  simp only [h₀, hq] at h₂
  refine h₂.trans ?_
  rw [ENNReal.coe_toNNReal (ENNReal.mul_ne_top hC (by finiteness)), mul_assoc]
  refine mul_le_mul_right ?_ C
  have h₃ := eLpNorm_le_eLpNorm_mul_rpow_measure_univ (μ := ν) (p := 1) (q := 2) (f := q)
    (by norm_num) hqc.aestronglyMeasurable
  rw [eLpNorm_one_eq_lintegral_enorm hqc.aestronglyMeasurable, ← eLpNorm_congr_ae hqF, ← Lp.enorm_def] at h₃
  refine h₃.trans_eq ?_
  rw [mul_comm]
  norm_num

end MathlibExt.SquareIntegrableForms
