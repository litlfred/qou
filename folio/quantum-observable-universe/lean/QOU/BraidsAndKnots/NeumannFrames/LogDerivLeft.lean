import QOU.Transcendental.HyperbolicVolume.Neumann.DensityComp
import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-!
# The logarithmic derivative in terms of the entries
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

theorem logDeriv_eq_left (β : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) (k : Fin 3) : logDeriv β p k =
    left (β p 0 0) (β p 0 1) (β p 1 0) (β p 1 1) (partialDeriv β p k 0 0) (partialDeriv β p k 0 1) (partialDeriv β p k 1 0)
      (partialDeriv β p k 1 1) := by
  funext m
  fin_cases m <;> rfl

end QOU.HyperbolicVolume.Neumann
