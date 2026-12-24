/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningFamily.FamUnLim

set_option autoImplicit false

/-!
# Families of recurrences with a turning point: `Fam.un_pos`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.un_pos : ∀ᶠ i in l, 0 < un e t a₁ i := by
  filter_upwards [H.loc, H.t_le] with i h ht using h.unit_pos ht

end

end QOU.TaylorWoodward.TurningPoint
