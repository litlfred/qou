import QOU.Transcendental.MathlibExt.NumberOrderRegulator.LevelEmbeddingPlaceHom

/-!
# Borel's regulator, step 3 of 5: `basicInjective`

The overview is in `QOU.Transcendental.MathlibExt.NumberOrderRegulator`.

Archimedean step: T3 `IsNumberOrder.basicInjective`
-/

namespace IsNumberOrder

open MathlibExt MathlibExt.GeneralLinear MathlibExt.BorelRegulator MathlibExt.HermitianSquares
  NumberField KTheory TensorProduct Module

variable (R K : Type) [CommRing R] [IsNumberOrder R] [Field K] [NumberField K] [Algebra R K]
  [IsFractionRing R K]

theorem basicInjective (p : ℕ) : BasicInjective (placeHom R K) (finite_placeHom_le R K) p := by
  refine ⟨16 * (p + 1) + 2, fun N hN β hβ h => ?_⟩
  let Γ := (IntegralEnd.integral R K (Fin N)).units
  have hΓ : Γ.Commensurable (integerGroup K (Fin N)) := commensurable_units R K (Fin N)
  let α : Γ →* levelGL R N :=
    (levelGLEquiv R N).symm.toMonoidHom.comp (IntegralEnd.unitsEquiv (κ := Fin N) (IsFractionRing.injective R K)).toMonoidHom
  exact eq_zero_of_trivialMap _ _ _ (finite_norm_realEmbedding_le hΓ) α
    (levelEmbedding_placeHom R K) (basicClass_bijective_of_le hΓ hN).1 hβ h

end IsNumberOrder
