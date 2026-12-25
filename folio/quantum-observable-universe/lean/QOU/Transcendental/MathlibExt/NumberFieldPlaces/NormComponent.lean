import Mathlib.NumberTheory.NumberField.CanonicalEmbedding.Basic
import MathlibExt.IntegerGroup
import MathlibExt.PlaceField
import QOU.Transcendental.MathlibExt.NumberFieldPlaces.AbsNormEq

/-!
# The archimedean places of a number field, step 2 of 3: `norm_component`

The overview is in `QOU.Transcendental.MathlibExt.NumberFieldPlaces`.

Archimedean step: T3 `GeneralLinear.norm_component`
-/

namespace MathlibExt.GeneralLinear

open NumberField NumberField.InfinitePlace NumberField.mixedEmbedding

variable (K : Type) [Field K]

/-- The group `GL_n(𝓞)`, in `GL_n(K)`. -/
abbrev integerGroup (κ : Type) : Subgroup (GLK K κ) := (integralEnd (𝓞 K) K κ).units

/-- The archimedean places of `K`: the real ones and the complex ones. -/
abbrev Places : Type := {w : InfinitePlace K // w.IsReal} ⊕ {w : InfinitePlace K // w.IsComplex}

noncomputable instance [NumberField K] : Fintype (Places K) := Fintype.ofFinite _

/-- The embedding of the number field at an archimedean place. -/
noncomputable def placeEmbedding : ∀ w : Places K, K →+* PlaceField w
  | .inl w => w.1.embedding_of_isReal w.2
  | .inr w => w.1.embedding

instance [NumberField K] : Nonempty (Places K) := by
  obtain ⟨w⟩ : Nonempty (InfinitePlace K) := inferInstance
  exact w.isReal_or_isComplex.elim (fun h => ⟨.inl ⟨w, h⟩⟩) fun h => ⟨.inr ⟨w, h⟩⟩

variable {K}

/-- The place that belongs to an index. -/
def placeOf : Places K → InfinitePlace K
  | .inl w => w.1
  | .inr w => w.1

/-- The norm of a component is the absolute value at the place. -/
theorem norm_component (w : Places K) (x : mixedSpace K) :
    ‖component w x‖ = normAtPlace (placeOf w) x := by
  match w with
  | .inl w => exact (normAtPlace_apply_of_isReal w.2 x).symm
  | .inr w => exact (normAtPlace_apply_of_isComplex w.2 x).symm

end MathlibExt.GeneralLinear
