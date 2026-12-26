import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FramePoints.Defs

/-!
# Distances of the ideal points: `sq_dist_zpt`

A step of `FramePoints.lean`.

Archimedean step: T3 sq_dist_zpt
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

variable {x : Fin 6 → ℝ}

theorem sq_dist_zpt (h : Signs x) {a b : Fin 4 × Fin 4} (ha : a.1 ≠ a.2) (hb : b.1 ≠ b.2) :
    ‖idealPt x a - idealPt x b‖ ^ 2 * (height x a * height x b) =
      2 * Bf (edgePt (vert x) (expNeg x) a) (edgePt (vert x) (expNeg x) b) := by
  conv_rhs => rw [edgePt_eq h ha, edgePt_eq h hb, Bf_smul]
  have : 2 * Bf (liftB (some (idealPt x a))) (liftB (some (idealPt x b))) = ‖idealPt x a - idealPt x b‖ ^ 2 := by
    rw [Bf_liftB_some]
    simp only [liftB, Complex.sq_norm, Complex.normSq_apply, Complex.sub_re, Complex.sub_im]
    ring
  rw [← this, height, height]
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
