import QOU.Transcendental.MassTheory.HyperbolicMobiusAction.Congr

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `HyperbolicMobiusAction`, step 5 of 8: `isVolumeIsometry_translation`

Split from `QOU.Transcendental.MassTheory.HyperbolicMobiusAction` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The algebra is in
`QOU.Core.QuaternionPoincareExtension`; the file's overview is in `HyperbolicMobiusAction.lean`.

Archimedean step: T3 isVolumeIsometry_translation
-/

namespace QOU.Archimedean.HyperbolicMobius

open MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume

/-- A horizontal translation preserves `hypVolume` (`hypVolume_add_left`). -/
theorem isVolumeIsometry_translation (s : ℂ) :
    IsVolumeIsometry (fun p => horiz s + p) where
  mapsTo := fun p hp => by
    show 0 < (horiz s + p) 2
    have hp2 : 0 < p 2 := hp
    simpa [QOU.Core.QuaternionPoincare.HorizontalEmbedding.horiz] using hp2
  continuousOn := (continuous_const.add continuous_id).continuousOn
  injOn := fun _ _ _ _ h => add_left_cancel h
  hypVolume_image A hA _ := by
    rw [Set.image_add_left]
    exact hypVolume_add_left (by simp [QOU.Core.QuaternionPoincare.HorizontalEmbedding.horiz]) hA

end QOU.Archimedean.HyperbolicMobius
