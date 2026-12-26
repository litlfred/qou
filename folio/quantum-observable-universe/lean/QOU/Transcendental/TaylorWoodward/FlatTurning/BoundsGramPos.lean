/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatTurning.PhaseShiftDeriv

set_option autoImplicit false

/-!
# The turning point near a flat tetrahedron: `Bounds.gram_pos`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt TurningPoint

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r σ C c ρ : ℝ}

theorem Bounds.gram_pos (B : Bounds y₀ p σ C c ρ) {z : EdgeSpace} (hz : z ∈ Metric.ball y₀ (2 * ρ)) (hp : p = 1 ∨ p = -1) :
    (0 < 1 - (p * edgeCos z) ^ 2 → 0 < gram z) ∧ (p * edgeCos z = 1 → gram z = 0) := by
  have F := (B.smooth z hz).1
  have p2 : p ^ 2 = 1 := by rcases hp with rfl | rfl <;> norm_num
  have d := faceProd_posF F.dom
  have g := gap_eq d
  have s := pow_pos (Real.sinh_pos_iff.2 F.x0) 2
  have e : 1 - (p * edgeCos z) ^ 2 = Real.sinh z.1 ^ 2 * gram z / faceProd z := by rw [mul_pow, p2, one_mul, g]
  constructor
  · intro h
    rw [e] at h
    exact pos_of_mul_pos_right ((div_pos_iff_of_pos_right d).1 h) s.le
  · intro h
    rw [h] at e
    have : Real.sinh z.1 ^ 2 * gram z / faceProd z = 0 := by rw [← e]; norm_num
    rcases div_eq_zero_iff.1 this with h | h
    · exact (mul_eq_zero.1 h).resolve_left s.ne'
    · exact absurd h d.ne'

end EdgeSpace

end

end QOU.TaylorWoodward
