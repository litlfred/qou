import QOU.Transcendental.MathlibExt.RealPointsTrace.PlaceTraceApply

/-!
# Traces on products of matrix algebras, step 7 of 12: `placeTrace_blockHom`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.placeTrace_blockHom`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup Matrix

section Blocks

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  {κ κ₁ κ₂ : Type} [Fintype κ] [DecidableEq κ] [Fintype κ₁] [DecidableEq κ₁]
  [Fintype κ₂] [DecidableEq κ₂]

omit [Fintype ι] in
theorem placeTrace_blockHom (e : κ₁ ⊕ κ₂ ≃ κ) (a : RealPoints 𝕜 κ₁) (b : RealPoints 𝕜 κ₂) :
    placeTrace (blockHom e (a, b)) = placeTrace a + placeTrace b := funext fun i => by
  rw [placeTrace_apply, matrixAt_blockHom]
  exact (e.symm.sum_comp fun j => fromBlocks (matrixAt i a) 0 0 (matrixAt i b) j j).trans
    (Fintype.sum_sum_type _)

end Blocks

end MathlibExt.GeneralLinear
