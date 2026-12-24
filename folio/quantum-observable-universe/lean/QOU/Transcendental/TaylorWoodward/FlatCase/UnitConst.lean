/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatCase.GammaConst

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6 (b): `unit_const`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron MathlibExt.QuantumSixJ

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {p q r : ℝ} {y : EdgeSpace}

theorem unit_const (F : Faces4 y) : √((4 * flatSlope y) ^ (1 / 3 : ℝ)) * √(gg y) = 2 ^ (1 / 3 : ℝ) *
    (triDet y.1 y.2.2.1 y.2.2.2.1 * triDet y.1 y.2.2.2.2.1 y.2.2.2.2.2 * triDet y.2.1 y.2.2.1 y.2.2.2.2.1 * triDet y.2.1 y.2.2.2.1 y.2.2.2.2.2) ^ (1 / 12 : ℝ) := by
  have fs := flatSlope_pos F
  have g := gg_posF F.dom
  have d := faceProd_posF F.dom
  have t := mul_pos F.t1 F.t0
  have s := Real.sinh_pos_iff.2 F.x0
  have e : 4 * flatSlope y * gg y ^ 3 = 2 ^ 2 * √(faceProd y * (triDet y.2.1 y.2.2.1 y.2.2.2.2.1 * triDet y.2.1 y.2.2.2.1 y.2.2.2.2.2)) := by
    have sd := Real.mul_self_sqrt d.le
    have sd0 := Real.sqrt_pos.2 d
    rw [flatSlope, gg, Real.sqrt_mul d.le, div_pow, show √(faceProd y) ^ 3 = faceProd y * √(faceProd y) by rw [pow_succ, sq, sd]]
    field_simp
    ring
  have e1 : √((4 * flatSlope y) ^ (1 / 3 : ℝ)) = (4 * flatSlope y) ^ (1 / 6 : ℝ) := by
    rw [Real.sqrt_eq_rpow, ← Real.rpow_mul (by linarith)]; norm_num
  have e2 : √(gg y) = (gg y ^ 3) ^ (1 / 6 : ℝ) := by
    rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_mul g.le]; norm_num
  have dt := mul_pos d t
  rw [e1, e2, ← Real.mul_rpow (by linarith) (by positivity), e, Real.mul_rpow (by norm_num) (Real.sqrt_nonneg _), Real.sqrt_eq_rpow, ← Real.rpow_mul dt.le,
    ← Real.rpow_natCast, ← Real.rpow_mul two_pos.le]
  congr 1
  · norm_num
  · rw [show (1 / 2 * (1 / 6) : ℝ) = 1 / 12 by norm_num]; congr 1; unfold faceProd; ring

end

end QOU.TaylorWoodward
