import QOU.Transcendental.MassTheory.HyperbolicMobiusAction.MeasurableSetImage

/-!
# `HyperbolicMobiusAction`, step 3 of 8: `IsVolumeIsometry.comp`

Split from `QOU.Transcendental.MassTheory.HyperbolicMobiusAction` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The algebra is in
`QOU.Core.QuaternionPoincareExtension`; the file's overview is in `HyperbolicMobiusAction.lean`.

Archimedean step: T3 IsVolumeIsometry.comp
-/

namespace QOU.Archimedean.HyperbolicMobius

open MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume

theorem IsVolumeIsometry.comp {f g : (Fin 3 → ℝ) → (Fin 3 → ℝ)} (hf : IsVolumeIsometry f)
    (hg : IsVolumeIsometry g) : IsVolumeIsometry (f ∘ g) where
  mapsTo := hf.mapsTo.comp hg.mapsTo
  continuousOn := hf.continuousOn.comp hg.continuousOn hg.mapsTo
  injOn := hf.injOn.comp hg.injOn hg.mapsTo
  hypVolume_image A hA hAH := by
    rw [image_comp, hf.hypVolume_image _ (hg.measurableSet_image hA hAH)
      ((image_subset_iff.mpr (hg.mapsTo.mono_left hAH))), hg.hypVolume_image A hA hAH]

end QOU.Archimedean.HyperbolicMobius
