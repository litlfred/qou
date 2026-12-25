import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FramePoints.BfEdgePt
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FramePoints.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FramePoints.ExpNegLtOne
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FramePoints.GapAddGap
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FramePoints.SqDistZpt
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FramePoints.ZptInjective

/-!
# Distances of the ideal points

The twelve ideal points are different, and the distances in the nearer and in the farther triangle
at a vertex are related through the edge lengths.

The other steps are in the modules of `FramePoints/`, one theorem in each.

Archimedean step: T3 len_zpt
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

variable {x : Fin 6 → ℝ}

/-- **The distances in the nearer and in the farther triangle.** -/
theorem len_zpt (h : Signs x) (hx : ∀ e, x e ^ 2 < 1) {i j k : Fin 4} (hij : i ≠ j) (hik : i ≠ k)
    (hjk : j ≠ k) : logDist (idealPt x (i, j)) (idealPt x (i, k)) =
      logDist (idealPt x (j, i)) (idealPt x (k, i)) + gap x i j + gap x i k := by
  have s0 := (expNeg_eq h hij).1.ne'
  have s0' := (expNeg_eq h hik).1.ne'
  have r1 : height x (i, j) ≠ 0 := (edgePt_snd_pos h (a := (i, j)) hij).2.ne'
  have r2 : height x (j, i) ≠ 0 := (edgePt_snd_pos h (a := (j, i)) hij.symm).2.ne'
  have r3 : height x (i, k) ≠ 0 := (edgePt_snd_pos h (a := (i, k)) hik).2.ne'
  have r4 : height x (k, i) ≠ 0 := (edgePt_snd_pos h (a := (k, i)) hik.symm).2.ne'
  have n1 := norm_ne_zero_iff.2 (sub_ne_zero.2 (zpt_injective h hx (a := (i, j)) (b := (i, k)) hij hik
    fun e => hjk (congrArg Prod.snd e)))
  have n2 := norm_ne_zero_iff.2 (sub_ne_zero.2 (zpt_injective h hx (a := (j, i)) (b := (k, i))
    hij.symm hik.symm fun e => hjk (congrArg Prod.fst e)))
  have e1 := sq_dist_zpt h (a := (i, j)) (b := (i, k)) hij hik
  have e2 := sq_dist_zpt h (a := (j, i)) (b := (k, i)) hij.symm hik.symm
  rw [Bf_edgePt h hij hik] at e1
  have e3 : ‖idealPt x (i, j) - idealPt x (i, k)‖ ^ 2 * (height x (i, j) * height x (i, k)) =
      expNeg x i j * expNeg x i k * (‖idealPt x (j, i) - idealPt x (k, i)‖ ^ 2 *
        (height x (j, i) * height x (k, i))) := by
    rw [e1, e2]; ring
  have e4 := congrArg Real.log e3
  rw [Real.log_mul (pow_ne_zero 2 n1) (mul_ne_zero r1 r3), Real.log_mul r1 r3,
    Real.log_mul (mul_ne_zero s0 s0') (mul_ne_zero (pow_ne_zero 2 n2) (mul_ne_zero r2 r4)),
    Real.log_mul s0 s0', Real.log_mul (pow_ne_zero 2 n2) (mul_ne_zero r2 r4), Real.log_mul r2 r4,
    Real.log_pow, Real.log_pow] at e4
  rw [gap, gap, Real.log_div (mul_ne_zero s0 r2) r1, Real.log_div (mul_ne_zero s0' r4) r3,
    Real.log_mul s0 r2, Real.log_mul s0' r4, logDist, logDist]
  push_cast at e4
  linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
