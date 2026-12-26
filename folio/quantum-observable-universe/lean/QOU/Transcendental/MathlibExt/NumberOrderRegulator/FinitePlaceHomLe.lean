import MathlibExt.LiftBaseChange
import QOU.MathlibExt.BorelRankTheorem
import QOU.Transcendental.MathlibExt.BorelRegulator

/-!
# Borel's regulator, step 1 of 5: `finite_placeHom_le`

The overview is in `QOU.Transcendental.MathlibExt.NumberOrderRegulator`.

Archimedean step: T3 `IsNumberOrder.finite_placeHom_le`
-/

namespace IsNumberOrder

open MathlibExt MathlibExt.GeneralLinear MathlibExt.BorelRegulator MathlibExt.HermitianSquares
  NumberField KTheory TensorProduct Module

variable (R K : Type) [CommRing R] [IsNumberOrder R] [Field K] [NumberField K] [Algebra R K]
  [IsFractionRing R K]

/-- The homomorphism from `R` to the field `ℝ` or `ℂ` at a place of `K`. -/
noncomputable def placeHom (w : Places K) : R →+* PlaceField w :=
  (placeEmbedding K w).comp (algebraMap R K)

theorem finite_placeHom_le (B : ℝ) : {x : R | ∀ w, ‖placeHom R K w x‖ ≤ B}.Finite := by
  let j : R → 𝓞 K := fun r =>
    ⟨algebraMap R K r, (Algebra.IsIntegral.isIntegral (R := ℤ) r).algebraMap⟩
  have hj : Function.Injective j := fun x y h =>
    IsFractionRing.injective R K (congrArg Subtype.val h)
  refine ((finite_placeMap_le K B).preimage hj.injOn).subset fun x hx w => ?_
  rw [placeMap_apply]
  exact hx w

end IsNumberOrder
