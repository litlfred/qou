import QOU.BraidsAndKnots.NeumannFrames.Mirror

/-!
# The density of the complex conjugate of a frame field
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- The derivatives of the complex conjugate. -/
theorem density_bar (β : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) : density (fun q => bar (β q)) p = star (density β p) := by
  have h : ∀ k i j, partialDeriv (fun q => bar (β q)) p k i j = star (partialDeriv β p k i j) := fun k i j => by
    show fderiv ℝ (fun q => bar (β q) i j) p _ = _
    simp only [bar_entry]
    exact congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1)) (Complex.conjCLE.comp_fderiv (f := fun q => β q i j) (x := p))
  simp only [density, formH, formE, formF, h, bar_entry, star_add, star_sub, star_mul']

end QOU.HyperbolicVolume.Neumann
