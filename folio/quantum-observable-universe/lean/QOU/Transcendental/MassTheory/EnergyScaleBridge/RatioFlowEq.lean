import QOU.Transcendental.MassTheory.EnergyScaleBridge.EulerReadingOfLog

/-!
# `EnergyScaleBridge`, step 2 of 6: `ratio_flow_eq`

Split from `QOU.Transcendental.MassTheory.EnergyScaleBridge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EnergyScaleBridge.lean`.

Archimedean step: T3 ratio_flow_eq
-/

namespace QOU.Transcendental.MassTheory.EnergyScaleBridge

open QOU.Observations.EnergyScaleBridge QOU.Observations.ElectronWeightAdditivity

/-- The Euler derivative of the ratio of two log readings is `ratioFlow`. -/
theorem ratio_flow_eq (LX Le : ℝ → ℝ) (lX le q : ℝ) (hX : HasDerivAt LX lX q)
    (he : HasDerivAt Le le q) (hne : Le q ≠ 0) :
    HasDerivAt (fun x => LX x / Le x) ((lX * Le q - LX q * le) / Le q ^ 2) q ∧
      q * ((lX * Le q - LX q * le) / Le q ^ 2) =
        ratioFlow (LX q) (Units.mk0 (Le q) hne) (q * lX) (q * le) := by
  refine ⟨hX.div he hne, ?_⟩
  unfold ratioFlow
  simp [div_eq_mul_inv]
  ring

end QOU.Transcendental.MassTheory.EnergyScaleBridge
