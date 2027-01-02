import QOU.Transcendental.MathlibExt.SiegelIntegral.LintegralFramesLtTop

/-!
# The integral of the weight over a Siegel set, step 2 of 6: `bijective_columnsMap`

The overview is in `QOU.Transcendental.MathlibExt.SiegelIntegral`.

Archimedean step: T3 `GeneralLinear.bijective_columnsMap`
-/

namespace MathlibExt.GeneralLinear

open Set MeasureTheory Measure HermitianSquares UnitModulus SquareIntegrableForms GramCoordinates
  FrameIntegral TorusIntegral Module EquivariantDecomposition
open scoped ENNReal

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {n : ℕ}

variable (𝕜 n) in
/-- The columns of the operators at all places, as a linear map. -/
noncomputable def columnsMap : RealPoints 𝕜 (Fin (n + 1)) →ₗ[ℝ]
    ∀ i, Fin (n + 1) → EuclideanSpace (𝕜 i) (Fin (n + 1)) where
  toFun a i := columns (a i : Op (𝕜 i) (n + 1))
  map_add' _ _ := rfl
  map_smul' r _ := funext fun i => funext fun _ => algebraMap_smul (𝕜 i) r _

omit [Fintype ι] in
theorem bijective_columnsMap : Function.Bijective (columnsMap 𝕜 n) := by
  constructor
  · intro a a' h
    refine funext fun i => ContinuousLinearMap.ext fun x => ?_
    let α : ∀ i, EuclideanSpace (𝕜 i) (Fin (n + 1)) →L[𝕜 i] EuclideanSpace (𝕜 i) (Fin (n + 1)) := a
    let α' : ∀ i, EuclideanSpace (𝕜 i) (Fin (n + 1)) →L[𝕜 i] EuclideanSpace (𝕜 i) (Fin (n + 1)) := a'
    change α i x = α' i x
    rw [sum_smul_stdVec x]
    refine (_root_.map_sum (α i) _ _).trans (Eq.trans ?_ (_root_.map_sum (α' i) _ _).symm)
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [map_smul, map_smul]
    exact congrArg _ (congrFun (congrFun h i) j)
  · intro v
    refine ⟨(show RealPoints 𝕜 (Fin (n + 1)) from fun i => LinearMap.toContinuousLinearMap
      ((EuclideanSpace.basisFun (Fin (n + 1)) (𝕜 i)).toBasis.constr ℕ (v i))),
      funext fun i => funext fun j => ?_⟩
    have h : stdVec (𝕜 i) (n + 1) j =
        (EuclideanSpace.basisFun (Fin (n + 1)) (𝕜 i)).toBasis j := by
      rw [stdVec, dif_pos j.2, OrthonormalBasis.coe_toBasis, EuclideanSpace.basisFun_apply]
    change ((EuclideanSpace.basisFun (Fin (n + 1)) (𝕜 i)).toBasis.constr ℕ (v i))
      (stdVec (𝕜 i) (n + 1) j) = _
    rw [h, Basis.constr_basis]

end MathlibExt.GeneralLinear
