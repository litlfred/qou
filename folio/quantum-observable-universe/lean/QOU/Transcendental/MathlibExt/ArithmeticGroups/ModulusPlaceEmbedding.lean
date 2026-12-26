import Mathlib.GroupTheory.Commensurable
import Mathlib.NumberTheory.NumberField.Units.Basic
import Mathlib.RingTheory.Complex
import QOU.Transcendental.MathlibExt.PlacesModulus

/-!
# Groups commensurable with `GL_n` of a ring of integers, step 1 of 2: `modulus_placeEmbedding`

The overview is in `QOU.Transcendental.MathlibExt.ArithmeticGroups`.

Archimedean step: T3 `GeneralLinear.modulus_placeEmbedding`
-/

namespace MathlibExt.GeneralLinear

open UnitModulus NumberField NumberField.InfinitePlace

variable (K : Type) [Field K] [NumberField K] (κ : Type) [Fintype κ] [DecidableEq κ]

/-- The real points of `GL_n(K)`. -/
abbrev PlacePoints : Type := RealPoints (fun w : Places K => PlaceField w) κ

variable {K κ}

theorem modulus_placeEmbedding (g : GLK K κ) :
    modulus ℝ (toRealPoints (placeEmbedding K) g) =
      |(Algebra.norm ℚ (LinearMap.det (g : (κ → K) →ₗ[K] κ → K)) : ℝ)| ^ Fintype.card κ := by
  rw [modulus_toRealPoints]
  simp only [abs_norm_eq]
  rw [prod_norm_placeEmbedding]

end MathlibExt.GeneralLinear
