import QOU.Transcendental.HyperbolicVolume.Neumann.DensityComp
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.BraidsAndKnots.NeumannFrames.LogDerivLeft
import QOU.Transcendental.HyperbolicVolume.Neumann.TraceLogDeriv

/-!
# The logarithmic derivative is differentiable

Archimedean step: T3 differentiableAt_logDeriv
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

theorem differentiableAt_logDeriv {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) (i m : Fin 3) :
    DifferentiableAt ℝ (fun q => logDeriv β q i m) p := by
  have h1 : ∀ a b, DifferentiableAt ℝ (fun q => β q a b) p := fun a b => (hβ a b).differentiableAt (by norm_num)
  have h2 : ∀ a b, DifferentiableAt ℝ (fun q => partialDeriv β q i a b) p := fun a b =>
    (((hβ a b).fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)).clm_apply (differentiableAt_const _)
  fin_cases m
  exacts [((h1 1 1).mul (h2 0 0)).sub ((h1 0 1).mul (h2 1 0)), ((h1 1 1).mul (h2 0 1)).sub ((h1 0 1).mul (h2 1 1)),
    ((h1 0 0).mul (h2 1 0)).sub ((h1 1 0).mul (h2 0 0))]

end QOU.HyperbolicVolume.Neumann
