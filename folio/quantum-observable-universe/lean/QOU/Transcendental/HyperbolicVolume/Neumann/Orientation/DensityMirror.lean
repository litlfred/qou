import QOU.BraidsAndKnots.NeumannFrames.Mirror
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityComp

/-!
# The density of the mirror image of a frame field

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Orientation`.

Archimedean step: T3 density_mirror
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- The derivatives of the complex conjugate. -/
theorem density_bar (β : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) : density (fun q => bar (β q)) p = star (density β p) := by
  have h : ∀ k i j, partialDeriv (fun q => bar (β q)) p k i j = star (partialDeriv β p k i j) := fun k i j => by
    show fderiv ℝ (fun q => bar (β q) i j) p _ = _
    simp only [bar_entry]
    exact congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1)) (Complex.conjCLE.comp_fderiv (f := fun q => β q i j) (x := p))
  simp only [density, formH, formE, formF, h, bar_entry, star_add, star_sub, star_mul']

/-- **The density of `h ∧ e ∧ f` for the mirror image of a frame field** is minus the conjugate of the density at the mirror image. -/
theorem density_mirror {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) (mirror p)) :
    density (fun q => bar (β (mirror q))) p = -star (density β (mirror p)) := by
  let L : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ) :=
    ContinuousLinearMap.pi ![ContinuousLinearMap.proj 0, -ContinuousLinearMap.proj 1, ContinuousLinearMap.proj 2]
  have hL : mirror = L := by funext q i; fin_cases i <;> rfl
  have hφ : HasFDerivAt mirror L p := hL ▸ L.hasFDerivAt
  have h1 : ∀ i j, DifferentiableAt ℝ (fun q => bar (β q) i j) (mirror p) := fun i j => by
    simp only [bar_entry]; exact Complex.conjCLE.differentiable.differentiableAt.comp (mirror p) (hβ i j)
  have h2 : ∀ i j, DifferentiableAt ℝ (fun q => bar (β (mirror q)) i j) p := fun i j => (h1 i j).comp p hφ.differentiableAt
  have hd : L.det = -1 := by
    rw [det_fin_three_apply]
    simp [L]
  rw [density_of_comp (β' := fun q => bar (β q)) 1 hφ h1 h2 (.of_forall fun q => (one_mul _).symm), hd, density_bar]
  push_cast; ring

end QOU.HyperbolicVolume.Neumann
