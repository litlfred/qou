import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs

/-!
# The Möbius energy of a rectifiable loop: `lintegral_inv_eq_top`

Archimedean step: T3 `lintegral_inv_eq_top`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

/-- `1/h` is not integrable at `0`. -/
theorem lintegral_inv_eq_top {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η) :
    ∫⁻ x in Ioc 0 η, ENNReal.ofReal (ε / x) = ∞ := by
  by_contra hne
  have hi : IntervalIntegrable (fun x : ℝ => x⁻¹) volume 0 η := by
    have h1 : IntegrableOn (fun x : ℝ => ε / x) (Ioc 0 η) := by
      refine ⟨(measurable_const.div measurable_id).aestronglyMeasurable, ?_⟩
      refine lt_of_le_of_lt (setLIntegral_mono' measurableSet_Ioc fun x hx => ?_) (lt_top_iff_ne_top.2 hne)
      rw [← ofReal_norm_eq_enorm, Real.norm_of_nonneg (div_nonneg hε.le hx.1.le)]
    rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hη.le]
    exact (h1.const_mul ε⁻¹).congr (.of_forall fun x => by simp only; field_simp)
  rw [intervalIntegrable_inv_iff, uIcc_of_le hη.le] at hi
  exact hi.elim hη.ne fun hc => hc ⟨le_rfl, hη.le⟩

end MobiusEnergy
