/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningLocal.LocalUnitPos

set_option autoImplicit false

/-!
# The Airy scale: `Local.unit_cube`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {C c ρ T e t : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

theorem Local.unit_cube (H : Local C c ρ T e t a a₁ a₂ a₃ Ψ) (h : t ≤ ρ) : unit e t a₁ ^ 3 = slp t a₁ * e := by
  have : 0 ≤ slp t a₁ * e := (mul_pos (by linarith [H.slp_mem h, H.turn.hc]) H.e0).le
  rw [unit, ← Real.rpow_natCast, ← Real.rpow_mul this]; norm_num

end

end QOU.TaylorWoodward.TurningPoint
