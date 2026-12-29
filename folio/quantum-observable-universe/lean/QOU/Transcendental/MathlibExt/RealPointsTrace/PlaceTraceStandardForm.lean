import QOU.Transcendental.MathlibExt.RealPointsTrace.ToRealPointsEqBlockHom

/-!
# Traces on products of algebras of operators, step 22 of 24: `placeTrace_standardForm`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.placeTrace_standardForm`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Values

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {κ : Type} [Fintype κ]

variable (𝕜) in
/-- The vectors `z` with `star z = (-1)^m z`. -/
def signedPart (m : ℕ) : Submodule ℝ (∀ i, 𝕜 i) where
  carrier := {z | star z = (-1 : ℤˣ) ^ m • z}
  zero_mem' := by simp
  add_mem' {x y} hx hy := by
    change star (x + y) = _
    rw [star_add, hx, hy, smul_add]
  smul_mem' c x hx := by
    change star (c • x) = _
    rw [star_smul, hx, star_trivial, smul_comm]

omit [Fintype ι] in
theorem placeTrace_standardForm (p : ℕ) (v : Fin p → RealPoints 𝕜 κ) (i : ι) :
    placeTrace (standardForm ℝ (RealPoints 𝕜 κ) p v) i =
      opTrace (standardForm ℝ (EndAlgebra (𝕜 i) κ) p fun j => v j i) :=
  congrArg opTrace (map_standardForm ℝ (Pi.evalAlgHom ℝ (fun i => EndAlgebra (𝕜 i) κ) i) v)

end Values

end MathlibExt.GeneralLinear
