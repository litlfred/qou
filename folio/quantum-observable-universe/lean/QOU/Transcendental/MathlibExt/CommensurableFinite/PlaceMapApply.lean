import QOU.Transcendental.MathlibExt.NumberFieldComparison

/-!
# Bounded sets in an arithmetic group are finite, step 1 of 3: `placeMap_apply`

The overview is in `QOU.Transcendental.MathlibExt.CommensurableFinite`.

Archimedean step: T3 `GeneralLinear.placeMap_apply`
-/

namespace MathlibExt.GeneralLinear

open NumberField DiscreteLinearGroup

variable (K : Type) [Field K] [NumberField K] {κ : Type} [Fintype κ] [DecidableEq κ]

omit [NumberField K] in
theorem placeMap_apply (w : Places K) (x : 𝓞 K) : placeMap K w x = placeEmbedding K w (x : K) := by
  cases w <;> rfl

end MathlibExt.GeneralLinear
