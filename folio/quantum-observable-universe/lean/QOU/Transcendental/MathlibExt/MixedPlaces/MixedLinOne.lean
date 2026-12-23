import QOU.Transcendental.MathlibExt.MixedPlaces.MixedLinMul

/-!
# Frames over the mixed space and their components at the archimedean places, step 4 of 8: `mixedLin_one`

The overview is in `QOU.Transcendental.MathlibExt.MixedPlaces`.

Archimedean step: T3 `GeneralLinear.mixedLin_one`
-/

namespace MathlibExt.GeneralLinear

open NumberField NumberField.InfinitePlace NumberField.mixedEmbedding StarDot FrameIntegral
  GramCoordinates Module

variable {K : Type} [Field K]

variable {N : ℕ}

variable [NumberField K]

omit [NumberField K] in
theorem mixedLin_one (v : Fin N → mixedSpace K) :
    mixedLin (1 : PlacePoints K (Fin N)) v = v := funext fun i => component_ext fun w => by
  rw [component_mixedLin]
  rfl

end MathlibExt.GeneralLinear
