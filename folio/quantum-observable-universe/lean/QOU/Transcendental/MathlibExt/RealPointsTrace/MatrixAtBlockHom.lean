import QOU.Transcendental.MathlibExt.RealPointsTrace.MatrixAtOfMatrices

/-!
# Traces on products of matrix algebras, step 5 of 12: `matrixAt_blockHom`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.matrixAt_blockHom`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup Matrix

section Blocks

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  {κ κ₁ κ₂ : Type} [Fintype κ] [DecidableEq κ] [Fintype κ₁] [DecidableEq κ₁]
  [Fintype κ₂] [DecidableEq κ₂]

/-- The block sum of the matrices at all places. -/
noncomputable def blockHom (e : κ₁ ⊕ κ₂ ≃ κ) :
    RealPoints 𝕜 κ₁ × RealPoints 𝕜 κ₂ →⋆ₐ[ℝ] RealPoints 𝕜 κ :=
  let B (x : RealPoints 𝕜 κ₁ × RealPoints 𝕜 κ₂) (i : ι) : Matrix κ κ (𝕜 i) :=
    (fromBlocks (matrixAt i x.1) 0 0 (matrixAt i x.2)).submatrix e.symm e.symm
  { toFun := fun x => ofMatrices (B x)
    map_one' := realPoints_ext fun i => by
      rw [matrixAt_ofMatrices, map_one]
      simp [B]
    map_mul' := fun x y => realPoints_ext fun i => by
      rw [map_mul, matrixAt_ofMatrices, matrixAt_ofMatrices, matrixAt_ofMatrices]
      simp [B, submatrix_mul_equiv, fromBlocks_multiply]
    map_zero' := realPoints_ext fun i => by
      rw [matrixAt_ofMatrices, map_zero]
      simp [B]
    map_add' := fun x y => realPoints_ext fun i => by
      rw [map_add, matrixAt_ofMatrices, matrixAt_ofMatrices, matrixAt_ofMatrices]
      simp only [B, Prod.fst_add, Prod.snd_add, map_add]
      rw [← add_zero (0 : Matrix κ₁ κ₂ (𝕜 i)), ← add_zero (0 : Matrix κ₂ κ₁ (𝕜 i)), ← fromBlocks_add]
      simp only [add_zero]
      rfl
    commutes' := fun r => realPoints_ext fun i => by
      rw [matrixAt_ofMatrices, AlgHomClass.commutes]
      simp only [B, Prod.algebraMap_apply, AlgHomClass.commutes]
      rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one,
        Algebra.algebraMap_eq_smul_one]
      have h : fromBlocks (r • (1 : Matrix κ₁ κ₁ (𝕜 i))) 0 0 (r • (1 : Matrix κ₂ κ₂ (𝕜 i))) =
          r • (1 : Matrix (κ₁ ⊕ κ₂) (κ₁ ⊕ κ₂) (𝕜 i)) := by
        rw [← fromBlocks_one, fromBlocks_smul, smul_zero, smul_zero]
      rw [h]
      exact congrArg (r • ·) (submatrix_one_equiv (α := 𝕜 i) e.symm)
    map_star' := fun x => realPoints_ext fun i => by
      rw [map_star, matrixAt_ofMatrices, matrixAt_ofMatrices]
      simp only [B, Prod.fst_star, Prod.snd_star, map_star, star_eq_conjTranspose,
        conjTranspose_submatrix, fromBlocks_conjTranspose, conjTranspose_zero] }

omit [Fintype ι] in
theorem matrixAt_blockHom (e : κ₁ ⊕ κ₂ ≃ κ) (a : RealPoints 𝕜 κ₁) (b : RealPoints 𝕜 κ₂) (i : ι) :
    matrixAt i (blockHom e (a, b)) =
      (fromBlocks (matrixAt i a) 0 0 (matrixAt i b)).submatrix e.symm e.symm :=
  matrixAt_ofMatrices _ i

end Blocks

end MathlibExt.GeneralLinear
