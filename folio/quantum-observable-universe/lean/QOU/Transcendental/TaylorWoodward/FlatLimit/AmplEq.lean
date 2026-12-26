/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatLimit.ExistsRecBounds

set_option autoImplicit false

/-!
# The limit at a flat tetrahedron: `ampl_eq`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt TurningPoint EdgeSpace

noncomputable section

variable {p q r σ : ℝ} {y y₀ : EdgeSpace}

theorem ampl_eq (hp : p = 1 ∨ p = -1) {s : ℝ} (hz : shift y (σ * s) ∈ tetDom) : ampl (c0 p σ y) s = waveAmp (shift y (σ * s)) := by
  have p2 : p ^ 2 = 1 := by rcases hp with rfl | rfl <;> norm_num
  have g : gap (c0 p σ y) s = 1 - edgeCos (shift y (σ * s)) ^ 2 := by rw [gap, c0, co, mul_pow, p2, one_mul]
  have g0 : 0 ≤ 1 - edgeCos (shift y (σ * s)) ^ 2 := by linarith [cs_sq_lt (tetDom_subset hz)]
  rw [ampl, g, waveAmp, sn, Real.sqrt_eq_rpow, Real.sqrt_eq_rpow, ← Real.rpow_mul g0, ← Real.rpow_neg g0]
  norm_num

end

end QOU.TaylorWoodward
