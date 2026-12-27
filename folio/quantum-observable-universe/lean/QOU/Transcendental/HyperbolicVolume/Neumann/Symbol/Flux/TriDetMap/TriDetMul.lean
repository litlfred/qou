import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.TriDet
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Topology.Algebra.Module.Determinant
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.TriDetMap.TriDetPartialPtEqDet

/-!
# The determinant under a linear map: `triDet_mul`

Archimedean step: T3 triDet_mul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

theorem triDet_mul (M : Fin 3 → Fin 3 → ℝ) (w : Fin 3 → ℂ) (a b : Fin 3 → ℝ) :
    triDet (fun i => M i 0 * w 0 + M i 1 * w 1 + M i 2 * w 2) (fun i => a 0 * M i 0 + a 1 * M i 1 + a 2 * M i 2)
      (fun i => b 0 * M i 0 + b 1 * M i 1 + b 2 * M i 2) = triDet (fun i => (M i 0 : ℂ)) (fun i => M i 1) (fun i => M i 2) * triDet w a b := by
  simp only [triDet]
  push_cast
  ring

end QOU.HyperbolicVolume.Neumann
