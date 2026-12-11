import Mathlib.Analysis.Complex.PhragmenLindelof
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.Complex.Convex

/-!
# `CarlsonTheorem`, step 1 of 9: `norm_sin_sq`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CarlsonTheorem.lean`.

Archimedean step: T1 norm_sin_sq
-/

open Complex Filter Topology Set Asymptotics Bornology

namespace QOU.Transcendental.Zeta.CarlsonTheorem

theorem norm_sin_sq (z : ℂ) : ‖sin z‖ ^ 2 = Real.sin z.re ^ 2 + Real.sinh z.im ^ 2 := by
  have h : sin z = ((Real.sin z.re * Real.cosh z.im : ℝ) : ℂ) +
      ((Real.cos z.re * Real.sinh z.im : ℝ) : ℂ) * I := by
    conv_lhs => rw [← re_add_im z]
    rw [sin_add_mul_I]
    push_cast
    ring
  rw [h, Complex.sq_norm, normSq_add_mul_I]
  have h1 := Real.cosh_sq z.im
  have h2 := Real.sin_sq_add_cos_sq z.re
  linear_combination (Real.sin z.re ^ 2) * h1 + (Real.sinh z.im ^ 2) * h2

end QOU.Transcendental.Zeta.CarlsonTheorem
