/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckR3.BiotSavartNorm
import QOU.Transcendental.FluidDynamics.DeTurckGluckR3.KernelBound
import QOU.Transcendental.MathlibExt.SchurTest

/-!
# `DeTurckGluckR3`, step 4: the bound for the square integral

The Biot–Savart operator on a compact `Ω ⊂ ℝ³` has norm at most `R` on `L²(Ω)`, where `R` is the
radius of a ball of the volume of `Ω`. The size of the operator is at most that of the integral
operator with kernel `1 / (4π|y - x|²)` (`enorm_biotSavart_le`), the integral of this kernel over
`Ω` is at most `R` for every pole (`lintegral_kernel_le`), and Schur's test gives the bound.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, §13, Thm 7.

Archimedean step: T3 `lintegral_sq_biotSavart_le`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real

/-- `∫_Ω |BS(V)|² ≤ R² ∫_Ω |V|²`, as an integral with values in `[0, ∞]`. -/
theorem lintegral_sq_biotSavart_le {Ω : Set E3} (hΩ : IsCompact Ω) {R : ℝ} (hR : 0 < R)
    (hvol : volume (Metric.ball (0 : E3) R) = volume Ω) {V : E3 → E3} (hV : ContinuousOn V Ω) :
    ∫⁻ y in Ω, ‖biotSavart Ω V y‖ₑ ^ 2 ≤ ENNReal.ofReal (R ^ 2 * l2sq volume Ω V) := by
  have hm : MeasurableSet Ω := hΩ.measurableSet
  let K : E3 → E3 → ENNReal := fun x y => ENNReal.ofReal ((4 * π)⁻¹ * ‖y - x‖⁻¹ ^ 2)
  have hK : Measurable (Function.uncurry K) :=
    (measurable_const.mul
      ((measurable_snd.sub measurable_fst).norm.inv.pow_const 2)).ennreal_ofReal
  have hVm : AEStronglyMeasurable V (volume.restrict Ω) := hV.aestronglyMeasurable hm
  have h₁ : ∀ y, ∫⁻ x in Ω, K x y ≤ ENNReal.ofReal R := lintegral_kernel_le hm hR hvol
  have h₂ : ∀ x, ∫⁻ y in Ω, K x y ≤ ENNReal.ofReal R := fun x => by
    refine le_trans (le_of_eq (lintegral_congr fun y => ?_)) (lintegral_kernel_le hm hR hvol x)
    simp only [K, norm_sub_rev y x]
  have schur := MathlibExt.lintegral_sq_kernel_le hK hVm.enorm h₁ h₂
  have hV2 : IntegrableOn (fun x => ‖V x‖ ^ 2) Ω := (hV.norm.pow 2).integrableOn_compact hΩ
  have hVe : ∫⁻ x in Ω, ‖V x‖ₑ ^ 2 = ENNReal.ofReal (l2sq volume Ω V) := by
    rw [l2sq, ofReal_integral_eq_lintegral_ofReal hV2
      (Filter.Eventually.of_forall fun x => by positivity)]
    refine lintegral_congr fun x => ?_
    rw [ENNReal.ofReal_pow (norm_nonneg _), ofReal_norm]
  calc _ ≤ ∫⁻ y in Ω, (∫⁻ x in Ω, ‖V x‖ₑ * K x y) ^ 2 :=
        lintegral_mono fun y => pow_le_pow_left' (enorm_biotSavart_le Ω V y) 2
    _ ≤ ENNReal.ofReal R ^ 2 * ∫⁻ x in Ω, ‖V x‖ₑ ^ 2 := schur
    _ = ENNReal.ofReal (R ^ 2 * l2sq volume Ω V) := by
        rw [hVe, ENNReal.ofReal_mul (by positivity), ENNReal.ofReal_pow hR.le]

end QOU.FluidDynamics.DeTurckGluck
