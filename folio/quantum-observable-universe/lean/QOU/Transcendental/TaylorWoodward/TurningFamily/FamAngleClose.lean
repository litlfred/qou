/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningFamily.FamGapLim

set_option autoImplicit false

/-!
# Families of recurrences with a turning point: `Fam.angle_close`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.angle_close {R : ℝ} (hR : 0 < R) : ∀ᶠ i in l, ∀ y, 0 < y → y ≤ R →
    |angl (a i) (pn e t a₁ i y) / un e t a₁ i - √y| ≤ √(2 * (C / c ^ 2 * R ^ 2) + 25 * (R + C / c ^ 2 * R ^ 2) ^ 2) * un e t a₁ i := by
  filter_upwards [H.range hR] with i ⟨h1, h2, _, h4, h5, h6⟩ y y0 yR using h1.angle_close h2 y0 yR (h6 y y0 yR).2 h4 h5

end

end QOU.TaylorWoodward.TurningPoint
