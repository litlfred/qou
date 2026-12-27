import QOU.Transcendental.HyperbolicVolume.Neumann.DensityComp
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.BraidsAndKnots.NeumannFrames.LogDerivLeft

/-!
# The derivative of the determinant

Archimedean step: T3 trace_logDeriv
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

/-- The derivative of `det β = 1`. -/
theorem trace_logDeriv {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (h1 : ∀ a b, DifferentiableAt ℝ (fun q => β q a b) p) (k : Fin 3) :
    β p 0 0 * partialDeriv β p k 1 1 + β p 1 1 * partialDeriv β p k 0 0 - β p 0 1 * partialDeriv β p k 1 0 -
      β p 1 0 * partialDeriv β p k 0 1 = 0 := by
  have hdet : ∀ q, β q 0 0 * β q 1 1 - β q 0 1 * β q 1 0 = 1 := fun q => sl_det (β q)
  have e1 := (((h1 0 0).hasFDerivAt.mul (h1 1 1).hasFDerivAt).sub ((h1 0 1).hasFDerivAt.mul (h1 1 0).hasFDerivAt)).fderiv
  have e2 : ((fun q => β q 0 0) * (fun q => β q 1 1) - (fun q => β q 0 1) * fun q => β q 1 0 : (Fin 3 → ℝ) → ℂ) = fun _ => 1 := funext hdet
  rw [e2, fderiv_const_apply] at e1
  have e3 := congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1)) e1
  simp at e3
  simp only [partialDeriv]
  linear_combination -e3

end QOU.HyperbolicVolume.Neumann
