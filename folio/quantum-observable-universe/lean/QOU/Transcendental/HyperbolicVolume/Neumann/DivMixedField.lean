import QOU.Transcendental.HyperbolicVolume.Neumann.DensityMulInv
import QOU.Transcendental.HyperbolicVolume.Neumann.DivergenceQuotient

/-!
# The divergence of the mixed field

Archimedean step: T3 div_mixedField
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

/-- The vector field of the 2-form `tr(β⁻¹dβ ∧ u⁻¹du)`. -/
noncomputable def mixedField (β u : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) : Fin 3 → ℂ :=
  ![mixed β u 1 2 p, mixed β u 2 0 p, mixed β u 0 1 p]

theorem div_mixedField (β u : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) : div (mixedField β u) p = fderiv ℝ (mixed β u 1 2) p (Pi.single 0 1) +
    fderiv ℝ (mixed β u 2 0) p (Pi.single 1 1) + fderiv ℝ (mixed β u 0 1) p (Pi.single 2 1) :=
  Fin.sum_univ_three _

end QOU.HyperbolicVolume.Neumann
