/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningLocal.LocalUnitCube

set_option autoImplicit false

/-!
# The Airy scale: `Local.ratio`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {C c ρ T e t : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

theorem Local.ratio (H : Local C c ρ T e t a a₁ a₂ a₃ Ψ) (h : t ≤ ρ) : e / unit e t a₁ = unit e t a₁ ^ 2 / slp t a₁ := by
  have u := H.unit_pos h
  have s : 0 < slp t a₁ := by linarith [H.slp_mem h, H.turn.hc]
  rw [div_eq_div_iff u.ne' s.ne']
  linear_combination -H.unit_cube h

end

end QOU.TaylorWoodward.TurningPoint
