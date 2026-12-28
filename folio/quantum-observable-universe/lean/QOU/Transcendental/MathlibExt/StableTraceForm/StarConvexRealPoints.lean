import QOU.Transcendental.MathlibExt.StableTraceForm.FiniteLevelEmbedding

/-!
# The trace forms on the homology of `GL(R)`, step 3 of 10: `starConvex_realPoints`

The overview is in `QOU.Transcendental.MathlibExt.StableTraceForm`.

Archimedean step: T3 `BorelRegulator.starConvex_realPoints`
-/

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

variable (hφ : ∀ B : ℝ, {x : R | ∀ i, ‖φ i x‖ ≤ B}.Finite)

theorem starConvex_realPoints (κ : Type) [Fintype κ] : StarConvex ℝ 1 (squares (RealPoints 𝕜 κ)) :=
  starConvex_squares_pi fun i => starConvex_squares (𝕜 i) κ

end MathlibExt.BorelRegulator
