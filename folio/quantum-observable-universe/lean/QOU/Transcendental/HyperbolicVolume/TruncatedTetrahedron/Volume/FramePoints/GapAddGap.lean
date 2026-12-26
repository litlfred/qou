import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FramePoints.Defs

/-!
# Distances of the ideal points: `gap_add_gap`

A step of `FramePoints.lean`.

Archimedean step: T3 gap_add_gap
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

variable {x : Fin 6 → ℝ}

theorem gap_add_gap (h : Signs x) {i j : Fin 4} (hij : i ≠ j) :
    gap x i j + gap x j i = Real.log (expNeg x i j) := by
  have s0 := (expNeg_eq h hij).1.ne'
  have r1 : height x (i, j) ≠ 0 := (edgePt_snd_pos h (a := (i, j)) hij).2.ne'
  have r2 : height x (j, i) ≠ 0 := (edgePt_snd_pos h (a := (j, i)) hij.symm).2.ne'
  rw [gap, gap, expNeg_symm j i, Real.log_div (mul_ne_zero s0 r2) r1,
    Real.log_div (mul_ne_zero s0 r1) r2, Real.log_mul s0 r2, Real.log_mul s0 r1]
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
