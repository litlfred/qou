/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningLocal.LocalSlpMem

set_option autoImplicit false

/-!
# The Airy scale: `Local.unit_pos`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {C c ρ T e t : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

theorem Local.unit_pos (H : Local C c ρ T e t a a₁ a₂ a₃ Ψ) (h : t ≤ ρ) : 0 < unit e t a₁ :=
  Real.rpow_pos_of_pos (mul_pos (by linarith [H.slp_mem h, H.turn.hc]) H.e0) _

end

end QOU.TaylorWoodward.TurningPoint
