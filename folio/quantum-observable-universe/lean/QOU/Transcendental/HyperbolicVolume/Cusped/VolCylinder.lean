import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# Cusps have finite volume

Archimedean step: T3 vol_cylinder_ne_top
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open MeasureTheory Set QOU.FluidDynamics

/-- **The part of `H³` above a bounded part of a horosphere has finite volume**, as `∫ t⁻³ dt` is finite
at infinity. -/
theorem vol_cylinder_ne_top (R : ℝ) {a : ℝ} (ha : 0 < a) :
    H3.vol {y : H3 | ‖y.z‖ ≤ R ∧ a ≤ y.t} ≠ ⊤ := by
  have hi : IntegrableOn (fun t : ℝ => (t ^ 3)⁻¹) (Ici a) := by
    rw [integrableOn_Ici_iff_integrableOn_Ioi]
    refine (integrableOn_Ioi_rpow_of_lt (a := -3) (by norm_num) ha).congr_fun (fun t ht => ?_)
      measurableSet_Ioi
    have ht : 0 < t := ha.trans ht
    show t ^ (-3 : ℝ) = _
    rw [Real.rpow_neg ht.le]
    norm_cast
  have hm : MeasurableSet (Metric.closedBall (0 : ℂ) R ×ˢ Ici a) :=
    Metric.isClosed_closedBall.measurableSet.prod measurableSet_Ici
  refine ne_top_of_le_ne_top (b := H3.coordVol (Metric.closedBall (0 : ℂ) R ×ˢ Ici a)) ?_ ?_
  · rw [H3.coordVol, withDensity_apply _ hm, ← Measure.prod_restrict,
      lintegral_prod_symm _ (by fun_prop)]
    simp only [lintegral_const, Measure.restrict_apply MeasurableSet.univ, univ_inter]
    rw [lintegral_mul_const _ (by fun_prop)]
    exact ENNReal.mul_ne_top hi.lintegral_lt_top.ne measure_closedBall_lt_top.ne
  · rw [H3.vol, H3.isOpenEmbedding_coords.measurableEmbedding.comap_apply]
    refine measure_mono ?_
    rintro _ ⟨y, ⟨h1, h2⟩, rfl⟩
    exact ⟨by rw [mem_closedBall_zero_iff]; exact h1, h2⟩

end QOU.HyperbolicVolume
