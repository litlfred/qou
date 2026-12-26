import QOU.Transcendental.MathlibExt.RealPointsTrace.PlaceTraceBlockHom

/-!
# Traces on products of matrix algebras, step 8 of 12: `formTrace_blockHom`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.formTrace_blockHom`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup Matrix

section Blocks

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  {κ κ₁ κ₂ : Type} [Fintype κ] [DecidableEq κ] [Fintype κ₁] [DecidableEq κ₁]
  [Fintype κ₂] [DecidableEq κ₂]

variable (𝕜 κ) in
/-- The composition of a linear form with the traces. -/
noncomputable def formTrace : Module.Dual ℝ (∀ i, 𝕜 i) →ₗ[ℝ] traces (RealPoints 𝕜 κ) where
  toFun l := ⟨l ∘ₗ placeTrace, fun a b => congrArg l (funext fun i => by
    rw [placeTrace_apply, placeTrace_apply, map_mul, map_mul, Matrix.trace_mul_comm])⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem formTrace_blockHom (e : κ₁ ⊕ κ₂ ≃ κ) (l : Module.Dual ℝ (∀ i, 𝕜 i))
    (a : RealPoints 𝕜 κ₁) (b : RealPoints 𝕜 κ₂) : (formTrace 𝕜 κ l).1 (blockHom e (a, b)) =
      (formTrace 𝕜 κ₁ l).1 a + (formTrace 𝕜 κ₂ l).1 b :=
  (congrArg l (placeTrace_blockHom e a b)).trans (map_add l _ _)

end Blocks

end MathlibExt.GeneralLinear
