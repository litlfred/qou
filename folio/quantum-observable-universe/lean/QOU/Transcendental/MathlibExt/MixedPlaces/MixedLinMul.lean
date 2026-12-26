import QOU.Transcendental.MathlibExt.MixedPlaces.VecAtMixedLin

/-!
# Frames over the mixed space and their components at the archimedean places, step 3 of 8: `mixedLin_mul`

The overview is in `QOU.Transcendental.MathlibExt.MixedPlaces`.

Archimedean step: T3 `GeneralLinear.mixedLin_mul`
-/

namespace MathlibExt.GeneralLinear

open NumberField NumberField.InfinitePlace NumberField.mixedEmbedding StarDot FrameIntegral
  GramCoordinates Module

variable {K : Type} [Field K]

variable {N : ℕ}

variable [NumberField K]

omit [NumberField K] in
theorem mixedLin_mul (a b : PlacePoints K (Fin N)) (v : Fin N → mixedSpace K) :
    mixedLin (a * b) v = mixedLin a (mixedLin b v) := funext fun i => component_ext fun w => by
  rw [component_mixedLin, component_mixedLin, vecAt_mixedLin]
  rfl

end MathlibExt.GeneralLinear
