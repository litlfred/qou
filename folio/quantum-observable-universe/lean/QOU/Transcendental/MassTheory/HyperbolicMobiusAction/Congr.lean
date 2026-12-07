import QOU.Transcendental.MassTheory.HyperbolicMobiusAction.Comp

/-!
# `HyperbolicMobiusAction`, step 4 of 8: `IsVolumeIsometry.congr`

Split from `QOU.Transcendental.MassTheory.HyperbolicMobiusAction` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The algebra is in
`QOU.Core.QuaternionPoincareExtension`; the file's overview is in `HyperbolicMobiusAction.lean`.

Archimedean step: T3 IsVolumeIsometry.congr
-/

namespace QOU.Archimedean.HyperbolicMobius

open MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume

theorem IsVolumeIsometry.congr {f g : (Fin 3 → ℝ) → (Fin 3 → ℝ)} (hf : IsVolumeIsometry f)
    (h : EqOn f g upperHalfSpace) : IsVolumeIsometry g where
  mapsTo := fun _ hp => h hp ▸ hf.mapsTo hp
  continuousOn := hf.continuousOn.congr h.symm
  injOn := hf.injOn.congr h
  hypVolume_image A hA hAH := by
    rw [← (h.mono hAH).image_eq]; exact hf.hypVolume_image A hA hAH

end QOU.Archimedean.HyperbolicMobius
