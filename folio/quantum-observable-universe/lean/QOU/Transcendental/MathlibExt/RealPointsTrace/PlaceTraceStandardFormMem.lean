import QOU.Transcendental.MathlibExt.RealPointsTrace.PlaceTraceStandardForm

/-!
# Traces on products of algebras of operators, step 23 of 24: `placeTrace_standardForm_mem`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.placeTrace_standardForm_mem`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Values

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {κ : Type} [Fintype κ]

/-- The values of the trace form of degree `2 m + 1`. -/
theorem placeTrace_standardForm_mem (m : ℕ) (v : Fin (2 * m + 1) → Herm (RealPoints 𝕜 κ)) :
    placeTrace (standardForm ℝ (RealPoints 𝕜 κ) (2 * m + 1) fun j => (v j : RealPoints 𝕜 κ)) ∈
      signedPart 𝕜 m := by
  refine funext fun i => ?_
  let x : ∀ i, 𝕜 i := placeTrace
    (standardForm ℝ (RealPoints 𝕜 κ) (2 * m + 1) fun j => (v j : RealPoints 𝕜 κ))
  change star (x i) = (-1 : ℤˣ) ^ m • x i
  dsimp only [x]
  rw [placeTrace_standardForm, ← opTrace_star,
    star_standardForm ℝ _ fun j => congrFun (v j).2 i, sign_revPerm_odd]
  exact map_zsmul opTrace _ _

end Values

end MathlibExt.GeneralLinear
