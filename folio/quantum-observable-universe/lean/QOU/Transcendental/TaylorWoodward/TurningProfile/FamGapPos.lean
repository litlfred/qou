/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningProfile.ScaleRpow

set_option autoImplicit false

/-!
# The profile of the oscillating solution: `Fam.gap_pos`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.gap_pos {Z : ℝ} (hZ : 0 < Z) : ∀ᶠ p : ι × ℝ in l ×ˢ 𝓝 Z, 0 < un e t a₁ p.1 ∧ 0 < gap (a p.1) (pn e t a₁ p.1 p.2) := by
  filter_upwards [(H.gap_lim hZ).eventually (lt_mem_nhds hZ), tendsto_fst.eventually H.un_pos] with p h1 h2
  exact ⟨h2, by have := (div_pos_iff_of_pos_right (by positivity)).1 h1; exact this⟩

end

end QOU.TaylorWoodward.TurningPoint
