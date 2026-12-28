import QOU.Transcendental.MathlibExt.RealPointsTrace.OpTraceBlockEnd

/-!
# Traces on products of algebras of operators, step 20 of 24: `formTrace_blockHom`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.formTrace_blockHom`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Blocks

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

/-- The block sum at all places. -/
noncomputable def blockHom (e : κ₁ ⊕ κ₂ ≃ κ) :
    RealPoints 𝕜 κ₁ × RealPoints 𝕜 κ₂ →⋆ₐ[ℝ] RealPoints 𝕜 κ where
  toFun x i := blockEnd e (x.1 i, x.2 i)
  map_one' := funext fun _ => map_one (blockEnd e)
  map_mul' x y := funext fun i => map_mul (blockEnd e) (x.1 i, x.2 i) (y.1 i, y.2 i)
  map_zero' := funext fun _ => map_zero (blockEnd e)
  map_add' x y := funext fun i => map_add (blockEnd e) (x.1 i, x.2 i) (y.1 i, y.2 i)
  commutes' r := funext fun i => (blockEnd (𝕜 := 𝕜 i) e).commutes (algebraMap ℝ (𝕜 i) r)
  map_star' x := funext fun i => map_star (blockEnd e) (x.1 i, x.2 i)

/-- The traces at all places. -/
noncomputable def placeTrace : RealPoints 𝕜 κ →ₗ[ℝ] ∀ i, 𝕜 i where
  toFun a i := opTrace (a i)
  map_add' a b := funext fun i => map_add opTrace (a i) (b i)
  map_smul' c a := funext fun i => (LinearMap.map_smul_of_tower opTrace c (a i))

variable (𝕜 κ) in
/-- The composition of a linear form with the traces. -/
noncomputable def formTrace : Module.Dual ℝ (∀ i, 𝕜 i) →ₗ[ℝ] traces (RealPoints 𝕜 κ) where
  toFun l := ⟨l ∘ₗ placeTrace, fun a b => congrArg l (funext fun i => opTrace_mul_comm (a i) (b i))⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem formTrace_blockHom (e : κ₁ ⊕ κ₂ ≃ κ) (l : Module.Dual ℝ (∀ i, 𝕜 i))
    (a : RealPoints 𝕜 κ₁) (b : RealPoints 𝕜 κ₂) : (formTrace 𝕜 κ l).1 (blockHom e (a, b)) =
      (formTrace 𝕜 κ₁ l).1 a + (formTrace 𝕜 κ₂ l).1 b :=
  (congrArg l (funext fun i => opTrace_blockEnd e (a i) (b i))).trans (map_add l _ _)

end Blocks

end MathlibExt.GeneralLinear
