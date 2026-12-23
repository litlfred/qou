import QOU.Transcendental.MathlibExt.ConeIntegralBound.LintegralCompAffineLe

/-!
# The mean of the cone operators is bounded for the integral norm, step 2 of 3: `lintegral_comp_ray_le`

The overview is in `QOU.Transcendental.MathlibExt.ConeIntegralBound`.

Archimedean step: T3 `Poincare.lintegral_comp_ray_le`
-/

namespace MathlibExt.Poincare

open MeasureTheory Set
open scoped Topology ENNReal

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E] {μ : Measure E} [μ.IsAddHaarMeasure]

/-- The mean over `x`, `p ∈ K` of a function at `p + t (x - p)`, for `0 ≤ t ≤ 1`. -/
theorem lintegral_comp_ray_le {g : E → ℝ≥0∞} (hg : Measurable g) (K : Set E) (t : ℝ)
    (hK : μ K ≠ ∞) :
    ∫⁻ x in K, ∫⁻ p in K, g (ray p (x, t)) ∂μ ∂μ ≤
      μ K * (2 ^ Module.finrank ℝ E * ∫⁻ y, g y ∂μ) := by
  have hm : Measurable fun z : E × E => g (ray z.2 (z.1, t)) :=
    hg.comp (Continuous.measurable (by unfold ray; fun_prop))
  have hb (h : E → ℝ≥0∞) (hh : ∀ x, h x ≤ 2 ^ Module.finrank ℝ E * ∫⁻ y, g y ∂μ) :
      ∫⁻ x in K, h x ∂μ ≤ μ K * (2 ^ Module.finrank ℝ E * ∫⁻ y, g y ∂μ) := by
    refine (lintegral_mono hh).trans_eq ?_
    rw [lintegral_const, Measure.restrict_apply_univ, mul_comm]
  rcases le_total (1 / 2) t with ht | ht
  · have : IsFiniteMeasure (μ.restrict K) := ⟨by simpa using hK.lt_top⟩
    rw [lintegral_lintegral_swap hm.aemeasurable]
    refine hb _ fun p => (setLIntegral_le_lintegral K _).trans ?_
    refine (lintegral_congr fun x => ?_).trans_le (lintegral_comp_affine_le hg (p - t • p) ht)
    congr 1
    simp only [ray, smul_sub]
    abel
  · refine hb _ fun x => (setLIntegral_le_lintegral K _).trans ?_
    refine (lintegral_congr fun p => ?_).trans_le
      (lintegral_comp_affine_le hg (t • x) (show 1 / 2 ≤ 1 - t by linarith))
    congr 1
    simp only [ray, smul_sub, sub_smul, one_smul]
    abel

end MathlibExt.Poincare
