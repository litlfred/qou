import QOU.Transcendental.MassTheory.HyperbolicMobiusAction.LinearImageScale

/-!
# `HyperbolicMobiusAction`, step 2 of 8: `IsVolumeIsometry.measurableSet_image`

Split from `QOU.Transcendental.MassTheory.HyperbolicMobiusAction` so that each module carries one archimedean
step (strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e). The algebra is in
`QOU.Core.QuaternionPoincareExtension`; the file's overview is in `HyperbolicMobiusAction.lean`.

Archimedean step: T3 IsVolumeIsometry.measurableSet_image
-/

namespace QOU.Archimedean.HyperbolicMobius

open MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume

/-- A map of `H³` that is a bijection onto its image, continuous, and preserves
`hypVolume` on measurable subsets. -/
structure IsVolumeIsometry (f : (Fin 3 → ℝ) → (Fin 3 → ℝ)) : Prop where
  mapsTo : MapsTo f upperHalfSpace upperHalfSpace
  continuousOn : ContinuousOn f upperHalfSpace
  injOn : InjOn f upperHalfSpace
  hypVolume_image : ∀ A, MeasurableSet A → A ⊆ upperHalfSpace → hypVolume (f '' A) = hypVolume A

/-- Images of measurable subsets of `H³` are measurable (Lusin–Souslin). -/
theorem IsVolumeIsometry.measurableSet_image {f : (Fin 3 → ℝ) → (Fin 3 → ℝ)}
    (hf : IsVolumeIsometry f) {A : Set (Fin 3 → ℝ)}
    (hA : MeasurableSet A) (hAH : A ⊆ upperHalfSpace) : MeasurableSet (f '' A) :=
  hA.image_of_continuousOn_injOn (hf.continuousOn.mono hAH) (hf.injOn.mono hAH)

end QOU.Archimedean.HyperbolicMobius
