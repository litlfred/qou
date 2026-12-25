/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningWindow.FamMxMem

set_option autoImplicit false

/-!
# Passage from the far range to the Airy window: `Fam.mx_lim`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T K : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ} {S S' : ℝ → ℂ} {ω : ℂ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.mx_lim {Z : ℝ} (hZ : 0 < Z) : Tendsto (mx e t a₁ Z) l (𝓝 Z) := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' (tendsto_const_nhds (x := Z)) (by simpa using H.un_lim.const_add Z) ?_ ?_
  · filter_upwards [H.mx_mem hZ] with i h using h.2.2.1
  · filter_upwards [H.mx_mem hZ] with i h using h.2.2.2.1

end

end QOU.TaylorWoodward.TurningPoint
