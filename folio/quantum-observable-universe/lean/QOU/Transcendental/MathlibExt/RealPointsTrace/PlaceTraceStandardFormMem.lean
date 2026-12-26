import QOU.Transcendental.MathlibExt.RealPointsTrace.PlaceTraceStandardForm

/-!
# Traces on products of matrix algebras, step 11 of 12: `placeTrace_standardForm_mem`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.placeTrace_standardForm_mem`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup Matrix

section Values

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  {κ : Type} [Fintype κ] [DecidableEq κ]

/-- The values of the trace form of degree `2 m + 1`. -/
theorem placeTrace_standardForm_mem (m : ℕ) (v : Fin (2 * m + 1) → Herm (RealPoints 𝕜 κ)) :
    placeTrace (standardForm ℝ (RealPoints 𝕜 κ) (2 * m + 1) fun j => (v j : RealPoints 𝕜 κ)) ∈
      signedPart 𝕜 m := by
  refine funext fun i => ?_
  let x : ∀ i, 𝕜 i := placeTrace
    (standardForm ℝ (RealPoints 𝕜 κ) (2 * m + 1) fun j => (v j : RealPoints 𝕜 κ))
  change star (x i) = (-1 : ℤˣ) ^ m • x i
  dsimp only [x]
  rw [placeTrace_standardForm, ← Matrix.trace_conjTranspose, ← star_eq_conjTranspose,
    star_standardForm ℝ _ fun j => (map_star (matrixAt i) _).symm.trans
      (congrArg (matrixAt i) (v j).2), sign_revPerm_odd]
  exact map_zsmul (Matrix.traceAddMonoidHom κ (𝕜 i)) _ _

end Values

end MathlibExt.GeneralLinear
