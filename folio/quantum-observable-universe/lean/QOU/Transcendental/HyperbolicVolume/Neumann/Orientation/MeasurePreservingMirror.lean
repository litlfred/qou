import QOU.BraidsAndKnots.NeumannFrames.Mirror

/-!
# The reflection of hyperbolic space preserves the volume

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Orientation`.

Archimedean step: T3 measurePreserving_mirror
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The reflection preserves the hyperbolic volume and the volume of `ℝ³`.** -/
theorem measurePreserving_mirror : MeasurePreserving mirror volume volume ∧ MeasurePreserving mirror hypVolume hypVolume := by
  have h : MeasurePreserving mirror volume volume := by
    have h0 := volume_preserving_pi (α' := fun _ : Fin 3 => ℝ) (β' := fun _ : Fin 3 => ℝ) (f := ![id, fun x => -x, id]) fun i => by
      fin_cases i
      exacts [MeasurePreserving.id _, Measure.measurePreserving_neg _, MeasurePreserving.id _]
    have e : mirror = fun p i => (![id, fun x => -x, id] : Fin 3 → ℝ → ℝ) i (p i) := by
      funext p i; fin_cases i <;> rfl
    exact e ▸ h0
  refine ⟨h, h.measurable, ?_⟩
  ext s hs
  have hd : Measurable hypDensity := measurable_hypDensity
  rw [Measure.map_apply h.measurable hs, hypVolume, withDensity_apply _ hs, withDensity_apply _ (h.measurable hs),
    ← h.setLIntegral_comp_preimage hs hd]
  rfl

end QOU.HyperbolicVolume.Neumann
