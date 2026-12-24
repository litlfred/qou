import QOU.Transcendental.MassTheory.EnergyScaleBridge.RatioFlowEq

/-!
# `EnergyScaleBridge`, step 3 of 6: `chart_gap_real`

Split from `QOU.Transcendental.MassTheory.EnergyScaleBridge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EnergyScaleBridge.lean`.

Archimedean step: T3 chart_gap_real
-/

namespace QOU.Transcendental.MassTheory.EnergyScaleBridge

open QOU.Observations.EnergyScaleBridge QOU.Observations.ElectronWeightAdditivity

/-- **Chart gap, real form.** With `w_X = q L_X'`, `w_e = q L_e'`:
`m·w_X/w_e − m·L_X/L_e = m·(L_e/w_e)·(q · d/dq (L_X/L_e))`. -/
theorem chart_gap_real (m : ℝ) (LX Le : ℝ → ℝ) (lX le q : ℝ) (hX : HasDerivAt LX lX q)
    (he : HasDerivAt Le le q) (hne : Le q ≠ 0) (hwe : q * le ≠ 0) :
    m * (q * lX) / (q * le) - m * LX q / Le q =
      m * (Le q / (q * le)) * (q * ((lX * Le q - LX q * le) / Le q ^ 2)) := by
  rw [(ratio_flow_eq LX Le lX le q hX he hne).2]
  have h := chart_gap m (LX q) (Units.mk0 (Le q) hne) (q * lX) (Units.mk0 (q * le) hwe)
  simpa [div_eq_mul_inv] using h

end QOU.Transcendental.MassTheory.EnergyScaleBridge
