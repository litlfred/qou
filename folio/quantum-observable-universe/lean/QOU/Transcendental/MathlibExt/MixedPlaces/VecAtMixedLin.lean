import QOU.Transcendental.MathlibExt.MixedPlaces.ComponentMixedLin

/-!
# Frames over the mixed space and their components at the archimedean places, step 2 of 8: `vecAt_mixedLin`

The overview is in `QOU.Transcendental.MathlibExt.MixedPlaces`.

Archimedean step: T3 `GeneralLinear.vecAt_mixedLin`
-/

namespace MathlibExt.GeneralLinear

open NumberField NumberField.InfinitePlace NumberField.mixedEmbedding StarDot FrameIntegral
  GramCoordinates Module

variable {K : Type} [Field K]

variable {N : ℕ}

variable [NumberField K]

omit [NumberField K] in
theorem vecAt_mixedLin (a : PlacePoints K (Fin N)) (v : Fin N → mixedSpace K) (w : Places K) :
    vecAt w (mixedLin a v) = opAt a w (vecAt w v) :=
  congrArg (WithLp.toLp 2) (funext fun i => component_mixedLin a v i w)

end MathlibExt.GeneralLinear
