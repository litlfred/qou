/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningFamily.FamTLim

set_option autoImplicit false

/-!
# Families of recurrences with a turning point: `Fam.t_le`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.t_le : ∀ᶠ i in l, t i ≤ ρ := (H.t_lim.eventually (gt_mem_nhds H.hρ)).mono fun _ h => h.le

end

end QOU.TaylorWoodward.TurningPoint
