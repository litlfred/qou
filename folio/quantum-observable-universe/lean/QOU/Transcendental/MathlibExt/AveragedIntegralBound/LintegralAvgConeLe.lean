import QOU.Transcendental.MathlibExt.AveragedIntegralBound.SetLIntegralCompLe

/-!
# The integrals over averaged simplices are continuous for local convergence in mean, step 4 of 8: `lintegral_avgCone_le`

The overview is in `QOU.Transcendental.MathlibExt.AveragedIntegralBound`.

Archimedean step: T3 `SmoothForms.lintegral_avgCone_le`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory Filter
open scoped ContDiff Topology ENNReal NNReal

section

variable {E F P : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {U : Opens E} [MeasurableSpace E] [BorelSpace E]
  [NormedAddCommGroup P] [NormedSpace ℝ P] [MeasurableSpace P] [BorelSpace P]
  {μ : Measure P} {ν : Measure E} {K : Set P} {C : Set E} {v : P →L[ℝ] E}

/-- **The mean of the cone operators is bounded for the integral norm.** -/
theorem lintegral_avgCone_le [FiniteDimensional ℝ E] [ν.IsAddHaarMeasure]
    [IsFiniteMeasureOnCompacts μ] (hU : Convex ℝ (U : Set E)) (hK : IsCompact K)
    (hKU : MapsTo v K U) (hC : IsCompact C) (hCc : Convex ℝ C) (hCU : C ⊆ U) (hKC : MapsTo v K C)
    {c : ℝ≥0} (hc : μ.map v ≤ c • ν) :
    ∃ M : ℝ≥0, ∀ (n : ℕ) (η : smoothForms F U (n + 1)),
      ∫⁻ x in C, ‖(avgCone μ v hU hK hKU η).1 x‖ₑ ∂ν ≤ M * ∫⁻ x in C, ‖η.1 x‖ₑ ∂ν := by
  obtain ⟨R, hR⟩ := hC.isBounded.exists_norm_le
  have hR' : ∀ x ∈ C, ∀ p ∈ C, ‖x - p‖ ≤ R + R := fun x hx p hp =>
    (norm_sub_le x p).trans (add_le_add (hR x hx) (hR p hp))
  refine ⟨c * (Real.toNNReal (R + R) * ((ν C).toNNReal * 2 ^ Module.finrank ℝ E)), fun n η => ?_⟩
  have h₁ : ∫⁻ x in C, ‖(avgCone μ v hU hK hKU η).1 x‖ₑ ∂ν ≤
      ∫⁻ x in C, c * ∫⁻ p in C, ‖cone p η.1 x‖ₑ ∂ν ∂ν := by
    refine setLIntegral_mono' hC.measurableSet fun x hx => ?_
    rw [avgCone_apply μ v hU hK hKU η (hCU hx)]
    refine (enorm_integral_le_lintegral_enorm _).trans
      (setLIntegral_comp_le (f := fun p => ‖cone p η.1 x‖ₑ) hC.measurableSet hKC hc ?_)
    have h₂ : ContinuousOn (fun p => cone p η.1 x) C :=
      (contDiffOn_cone_prod hU η).continuousOn.comp (f := fun p => (x, p)) (by fun_prop)
        fun p hp => ⟨hCU hx, hCU hp⟩
    exact h₂.enorm.aemeasurable hC.measurableSet
  refine h₁.trans ?_
  rw [lintegral_const_mul' _ _ ENNReal.coe_ne_top]
  refine (mul_le_mul_left' (lintegral_cone_le hC hCc (η.2.1.continuousOn.mono hCU) hR') _).trans_eq ?_
  simp only [ENNReal.coe_mul, ENNReal.coe_toNNReal hC.measure_lt_top.ne, ENNReal.coe_pow,
    ENNReal.coe_ofNat, mul_assoc]
  rfl

end

end MathlibExt.SmoothForms
