import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture.OneLeCoshL

/-!
# The ideal points of the edges are finite: `expNeg_eq`

A step of `FrameFuture.lean`.

Archimedean step: T3 expNeg_eq
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem expNeg_eq (h : Signs x) {i j : Fin 4} (hij : i ≠ j) :
    0 < expNeg x i j ∧ expNeg x i j ≤ 1 ∧ expNeg x i j ^ 2 + 1 = 2 * expNeg x i j * coshL x i j := by
  have h1 := one_le_coshL h hij
  have h2 : √(coshL x i j ^ 2 - 1) ^ 2 = coshL x i j ^ 2 - 1 := Real.sq_sqrt (by nlinarith)
  have h3 := Real.sqrt_nonneg (coshL x i j ^ 2 - 1)
  have h4 : expNeg x i j ^ 2 + 1 = 2 * expNeg x i j * coshL x i j := by
    unfold expNeg; linear_combination h2
  have h5 : 0 < expNeg x i j := by unfold expNeg; nlinarith
  refine ⟨h5, ?_, h4⟩
  unfold expNeg
  nlinarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
