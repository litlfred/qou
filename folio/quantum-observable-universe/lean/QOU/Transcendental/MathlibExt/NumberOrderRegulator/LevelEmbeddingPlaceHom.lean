import QOU.Transcendental.MathlibExt.NumberOrderRegulator.FinitePlaceHomLe

/-!
# Borel's regulator, step 2 of 5: `levelEmbedding_placeHom`

The overview is in `QOU.Transcendental.MathlibExt.NumberOrderRegulator`.

Archimedean step: T3 `IsNumberOrder.levelEmbedding_placeHom`
-/

namespace IsNumberOrder

open MathlibExt MathlibExt.GeneralLinear MathlibExt.BorelRegulator MathlibExt.HermitianSquares
  NumberField KTheory TensorProduct Module

variable (R K : Type) [CommRing R] [IsNumberOrder R] [Field K] [NumberField K] [Algebra R K]
  [IsFractionRing R K]

omit [IsNumberOrder R] [NumberField K] in
theorem levelEmbedding_placeHom {N : ℕ} (γ : (IntegralEnd.integral R K (Fin N)).units) :
    levelEmbedding (placeHom R K) N ((levelGLEquiv R N).symm
      (IntegralEnd.unitsEquiv (IsFractionRing.injective R K) γ)) = realEmbedding K N γ := by
  refine Units.ext (realPoints_ext fun i => ?_)
  refine (matrixAt_toRealPoints _ _ i).trans (Eq.trans ?_ (matrixAt_toRealPoints _ _ i).symm)
  ext k j
  rw [Matrix.map_apply, Matrix.map_apply, LinearMap.toMatrix'_apply, LinearMap.toMatrix'_apply]
  refine congrArg (placeEmbedding K i) ?_
  have h := congrFun (IntegralEnd.incl_restrict (IsFractionRing.injective R K)
    ((IntegralEnd.integral R K (Fin N)).unitsEquivUnitsType γ).1 (Pi.single j 1)) k
  have h₁ : IntegralEnd.incl R K (Fin N) (Pi.single j 1) = Pi.single j 1 := by
    rw [← Pi.basisFun_apply, IntegralEnd.incl_basis, Pi.basisFun_apply]
  rw [h₁] at h
  have h₂ (S : Type) [CommRing S] : (fun l => if l = j then (1 : S) else 0) = Pi.single j 1 :=
    funext fun l => (Pi.single_apply j 1 l).symm
  rw [h₂, h₂]
  refine (congrArg (fun u : LinearMap.GeneralLinearGroup R (Fin N → R) =>
    algebraMap R K ((u : (Fin N → R) →ₗ[R] Fin N → R) (Pi.single j 1) k))
    ((levelGLEquiv R N).apply_symm_apply _)).trans h

end IsNumberOrder
