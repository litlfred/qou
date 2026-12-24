import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Pointwise

/-!
# The ideal points of the edges are finite: definitions

Definitions for `FrameFuture.lean`.
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

/-- The signs on which the construction rests. -/
structure Signs (x : Fin 6 → ℝ) : Prop where
  diag : ∀ i, gcof x i i < 0
  off : ∀ i j, i ≠ j → 0 < gcof x i j
  det : gdet x < 0
  pos : 0 < x 2 + x 3 * x 4
  sq : ∀ e, x e ^ 2 ≤ 1

/-- `cosh l - sinh l`, for the edge length `l`. -/
noncomputable def expNeg (x : Fin 6 → ℝ) (i j : Fin 4) : ℝ := coshL x i j - √(coshL x i j ^ 2 - 1)

/-- The sum of the four vertices. -/
noncomputable def center (x : Fin 6 → ℝ) : ℝ × ℂ × ℝ :=
  vert x 0 + vert x 1 + vert x 2 + vert x 3

end QOU.HyperbolicVolume.TruncatedTetrahedron
