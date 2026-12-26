/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesAsymptotics.TendstoOscFixed

set_option autoImplicit false

/-!
# The asymptotics of the symbols of isosceles tetrahedra: `tendsto_gap`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

variable {Φ : IsoSpace → ℝ}

/-- the limits for a fixed first label agree as it grows -/
theorem tendsto_gap (H : IsoSeq l h n A B F f a b) :
    Tendsto (fun j : ℕ => √Real.pi / 2 * (√(2 * j + 1) * legSum (arcAngle ic (0, (f, a, b))) j) -
      waveAmp ic (0, (f, a, b)) * Real.cos ((j + 1 / 2) * arcAngle ic (0, (f, a, b)) - Real.pi / 4)) atTop (𝓝 0) := by
  have dm := H.mem_dom
  have c := ic_sq_lt dm
  have c' := abs_lt_of_sq_lt_sq' (a := ic (0, (f, a, b))) (b := 1) (by linarith) zero_le_one
  have q := (laplace_heine (θ := arcAngle ic (0, (f, a, b))) (Real.arccos_pos.2 c'.2)
    (lt_of_le_of_ne (Real.arccos_le_pi _) fun e => by
      have := cos_ang c
      rw [e, Real.cos_pi] at this; linarith [c'.1])).const_mul (√Real.pi / 2)
  rw [mul_zero] at q
  refine q.congr fun j => ?_
  have sp := sne_pos c
  rw [waveAmp, sin_ang, Real.sqrt_mul Real.pi_pos.le]
  have := (Real.sqrt_pos.2 Real.pi_pos).ne'
  have := (Real.sqrt_pos.2 sp).ne'
  field_simp

end IsoSeq

end

end QOU.TaylorWoodward
