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
  refine Units.ext (funext fun i => ContinuousLinearMap.coe_injective
    ((EuclideanSpace.basisFun (Fin N) (PlaceField i)).toBasis.ext fun j => ?_))
  have h₁ := DiscreteLinearGroup.extend_vec (placeHom R K) i ((levelGLEquiv R N ((levelGLEquiv R N).symm
    (IntegralEnd.unitsEquiv (IsFractionRing.injective R K) γ))).val) (Pi.single j 1)
  have h₂ := DiscreteLinearGroup.extend_vec (placeEmbedding K) i (γ : GLK K (Fin N)).val (Pi.single j 1)
  rw [DiscreteLinearGroup.vec_single] at h₁ h₂
  refine h₁.trans (Eq.trans (PiLp.ext fun k => congrArg (placeEmbedding K i) ?_) h₂.symm)
  have h := congrFun (IntegralEnd.incl_restrict (IsFractionRing.injective R K)
    ((IntegralEnd.integral R K (Fin N)).unitsEquivUnitsType γ).1 (Pi.single j 1)) k
  have h₃ : IntegralEnd.incl R K (Fin N) (Pi.single j 1) = Pi.single j 1 := by
    rw [← Pi.basisFun_apply, IntegralEnd.incl_basis, Pi.basisFun_apply]
  rw [h₃] at h
  refine (congrArg (fun u : LinearMap.GeneralLinearGroup R (Fin N → R) =>
    algebraMap R K ((u : (Fin N → R) →ₗ[R] Fin N → R) (Pi.single j 1) k))
    ((levelGLEquiv R N).apply_symm_apply _)).trans h

end IsNumberOrder
