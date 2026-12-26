import Mathlib.MeasureTheory.Function.AEEqOfIntegral
import Mathlib.MeasureTheory.Function.LpSeminorm.CompareExp
import Mathlib.MeasureTheory.Integral.Prod
import QOU.Transcendental.MathlibExt.HomogeneousRepresentation.ExistsIntegralOrbitLe

/-!
# The representation of a group on `Lᵖ` of a homogeneous space, step 7 of 19: `setIntegralCLM_apply`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousRepresentation`.

Archimedean step: T3 `HomogeneousRepresentation.setIntegralCLM_apply`
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRepresentation

open MeasureTheory Set
open scoped ENNReal

variable {Y E : Type*} [MeasurableSpace Y] {ν : Measure Y} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {p : ℝ≥0∞} [Fact (1 ≤ p)]

variable (E ν p) in
/-- The integral over a set, as a continuous linear map on `Lᵖ` of a finite measure. -/
noncomputable def setIntegralCLM [IsFiniteMeasure ν] (s : Set Y) : Lp E p ν →L[ℝ] E :=
  LinearMap.mkContinuous
    { toFun := fun F => ∫ y in s, F y ∂ν
      map_add' := fun F F' => by
        have hi (F : Lp E p ν) : Integrable F ν := (Lp.memLp F).integrable Fact.out
        rw [← integral_add (hi F).integrableOn (hi F').integrableOn]
        exact integral_congr_ae (ae_restrict_of_ae (Lp.coeFn_add F F'))
      map_smul' := fun c F => by
        rw [RingHom.id_apply, ← integral_smul]
        exact integral_congr_ae (ae_restrict_of_ae (Lp.coeFn_smul c F)) }
    (ν univ ^ (1 / (1 : ℝ≥0∞).toReal - 1 / p.toReal)).toReal fun F => by
      have h₁ := eLpNorm_le_eLpNorm_mul_rpow_measure_univ (μ := ν) (p := 1) (q := p) Fact.out
        (Lp.aestronglyMeasurable F)
      have hexp : 0 ≤ 1 / (1 : ℝ≥0∞).toReal - 1 / p.toReal := by
        rcases eq_or_ne p ∞ with rfl | hp
        · simp
        · have : 1 ≤ p.toReal := by
            simpa using ENNReal.toReal_mono hp (Fact.out : 1 ≤ p)
          rw [ENNReal.toReal_one, div_one, sub_nonneg]
          exact div_le_one_of_le₀ this (zero_le_one.trans this)
      have hC : ν univ ^ (1 / (1 : ℝ≥0∞).toReal - 1 / p.toReal) ≠ ∞ :=
        ENNReal.rpow_ne_top_of_nonneg hexp (measure_ne_top _ _)
      have h₂ : ‖∫ y in s, F y ∂ν‖ ≤ (eLpNorm F 1 ν).toReal := by
        rw [← toReal_enorm]
        refine ENNReal.toReal_mono (((Lp.memLp F).mono_exponent Fact.out).eLpNorm_lt_top.ne) ?_
        refine (enorm_integral_le_lintegral_enorm _).trans ?_
        rw [eLpNorm_one_eq_lintegral_enorm (Lp.aestronglyMeasurable F)]
        exact setLIntegral_le_lintegral _ _
      refine h₂.trans ?_
      rw [Lp.norm_def, ← ENNReal.toReal_mul, mul_comm]
      exact ENNReal.toReal_mono (ENNReal.mul_ne_top (Lp.memLp F).eLpNorm_lt_top.ne hC) h₁

theorem setIntegralCLM_apply [IsFiniteMeasure ν] (s : Set Y) (F : Lp E p ν) :
    setIntegralCLM E ν p s F = ∫ y in s, F y ∂ν := rfl

end MathlibExt.HomogeneousRepresentation
