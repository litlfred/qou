import QOU.Transcendental.MathlibExt.ConeCohomology
import QOU.Transcendental.MathlibExt.DiscreteLinearGroup
import QOU.Transcendental.MathlibExt.UnitaryInvariantForms

/-!
# The cohomology of `GL_n(𝒪)` through invariant forms, step 1 of 2: `starConvex_squares`

The overview is in `QOU.Transcendental.MathlibExt.GeneralLinearCohomology`.

Archimedean step: T3 `GeneralLinear.starConvex_squares`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares SmoothForms DiscreteLinearGroup

variable {ι : Type} [Fintype ι] (𝕜 : ι → Type) [∀ i, RCLike (𝕜 i)] (κ : Type) [Fintype κ]

/-- The algebra `End(𝕜ⁿ)` as an algebra over `ℝ`. -/
def EndAlgebra (𝕜 : Type) [RCLike 𝕜] (κ : Type) [Fintype κ] : Type :=
  EuclideanSpace 𝕜 κ →L[𝕜] EuclideanSpace 𝕜 κ

section Instances

variable (𝕜 : Type) [RCLike 𝕜] (κ : Type) [Fintype κ]

noncomputable instance : NormedRing (EndAlgebra 𝕜 κ) :=
  inferInstanceAs (NormedRing (EuclideanSpace 𝕜 κ →L[𝕜] EuclideanSpace 𝕜 κ))

noncomputable instance : NormedAlgebra 𝕜 (EndAlgebra 𝕜 κ) :=
  inferInstanceAs (NormedAlgebra 𝕜 (EuclideanSpace 𝕜 κ →L[𝕜] EuclideanSpace 𝕜 κ))

noncomputable instance : StarRing (EndAlgebra 𝕜 κ) :=
  inferInstanceAs (StarRing (EuclideanSpace 𝕜 κ →L[𝕜] EuclideanSpace 𝕜 κ))

instance : CStarRing (EndAlgebra 𝕜 κ) :=
  inferInstanceAs (CStarRing (EuclideanSpace 𝕜 κ →L[𝕜] EuclideanSpace 𝕜 κ))

instance : StarModule 𝕜 (EndAlgebra 𝕜 κ) :=
  inferInstanceAs (StarModule 𝕜 (EuclideanSpace 𝕜 κ →L[𝕜] EuclideanSpace 𝕜 κ))

instance : FiniteDimensional 𝕜 (EndAlgebra 𝕜 κ) :=
  Module.Finite.equiv (LinearMap.toContinuousLinearMap (𝕜 := 𝕜) (E := EuclideanSpace 𝕜 κ)
    (F' := EuclideanSpace 𝕜 κ))

/-- The real structure, by restriction of scalars. -/
noncomputable instance realAlgebra : NormedAlgebra ℝ (EndAlgebra 𝕜 κ) :=
  NormedAlgebra.restrictScalars ℝ 𝕜 _

instance : IsScalarTower ℝ 𝕜 (EndAlgebra 𝕜 κ) := ⟨fun a b x => by
  change (a • b) • x = algebraMap ℝ 𝕜 a • b • x
  rw [← mul_smul]
  exact congrArg (· • x) (Algebra.smul_def a b)⟩

instance : StarModule ℝ (EndAlgebra 𝕜 κ) := ⟨fun a x => by
  change star (algebraMap ℝ 𝕜 a • x) = algebraMap ℝ 𝕜 a • star x
  rw [star_smul]
  exact congrArg (· • star x) (RCLike.conj_ofReal a)⟩

instance : FiniteDimensional ℝ (EndAlgebra 𝕜 κ) := FiniteDimensional.trans ℝ 𝕜 _

/-- The cone of positive definite operators on `𝕜ⁿ` is star-shaped. -/
theorem starConvex_squares : StarConvex ℝ 1 (squares (EndAlgebra 𝕜 κ)) :=
  @starConvex_squares_end 𝕜 (EuclideanSpace 𝕜 κ) _ _ _ _ _ (realAlgebra 𝕜 κ)
    (inferInstanceAs (IsScalarTower ℝ 𝕜 (EndAlgebra 𝕜 κ)))
    (inferInstanceAs (StarModule ℝ (EndAlgebra 𝕜 κ)))

end Instances

end MathlibExt.GeneralLinear
