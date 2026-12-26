import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The frame depends smoothly on the cosines of the angles: `differentiable_gcof`

A step of `FrameSmooth.lean`.

Archimedean step: T3 differentiable_gcof
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

theorem differentiable_gcof (i j : Fin 4) : Differentiable ℝ fun x : Fin 6 → ℝ => gcof x i j := by
  fin_cases i <;> fin_cases j
  · show Differentiable ℝ fun x : Fin 6 → ℝ => 1 - x 2 ^ 2 - x 1 ^ 2 - x 0 ^ 2 - 2 * x 2 * x 1 *
    x 0
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 4 + x 0 * x 5) * (x 2 + x 0 * x 1) + (1 - x 0
    ^ 2) * (x 5 * x 1 + x 3)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 3 + x 1 * x 5) * (x 2 + x 1 * x 0) + (1 - x 1
    ^ 2) * (x 5 * x 0 + x 4)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 3 + x 2 * x 4) * (x 1 + x 2 * x 0) + (1 - x 2
    ^ 2) * (x 4 * x 0 + x 5)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 4 + x 0 * x 5) * (x 2 + x 0 * x 1) + (1 - x 0
    ^ 2) * (x 5 * x 1 + x 3)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => 1 - x 4 ^ 2 - x 5 ^ 2 - x 0 ^ 2 - 2 * x 4 * x 5 *
    x 0
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 3 + x 5 * x 1) * (x 4 + x 5 * x 0) + (1 - x 5
    ^ 2) * (x 1 * x 0 + x 2)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 3 + x 4 * x 2) * (x 5 + x 4 * x 0) + (1 - x 4
    ^ 2) * (x 2 * x 0 + x 1)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 3 + x 1 * x 5) * (x 2 + x 1 * x 0) + (1 - x 1
    ^ 2) * (x 5 * x 0 + x 4)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 3 + x 5 * x 1) * (x 4 + x 5 * x 0) + (1 - x 5
    ^ 2) * (x 1 * x 0 + x 2)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => 1 - x 3 ^ 2 - x 5 ^ 2 - x 1 ^ 2 - 2 * x 3 * x 5 *
    x 1
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 4 + x 3 * x 2) * (x 5 + x 3 * x 1) + (1 - x 3
    ^ 2) * (x 2 * x 1 + x 0)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 3 + x 2 * x 4) * (x 1 + x 2 * x 0) + (1 - x 2
    ^ 2) * (x 4 * x 0 + x 5)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 3 + x 4 * x 2) * (x 5 + x 4 * x 0) + (1 - x 4
    ^ 2) * (x 2 * x 0 + x 1)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => (x 4 + x 3 * x 2) * (x 5 + x 3 * x 1) + (1 - x 3
    ^ 2) * (x 2 * x 1 + x 0)
    fun_prop
  · show Differentiable ℝ fun x : Fin 6 → ℝ => 1 - x 3 ^ 2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 *
    x 2
    fun_prop

end QOU.HyperbolicVolume.TruncatedTetrahedron
