/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningFamily.PnDeriv

set_option autoImplicit false

/-!
# Families of recurrences with a turning point: `Fam.phase_deriv`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.phase_deriv {R : ℝ} (hR : 0 < R) : ∀ᶠ i in l, ∀ y, 0 < y → y ≤ R →
    HasDerivAt (fun x => Ψ i (pn e t a₁ i x)) (angl (a i) (pn e t a₁ i y) / un e t a₁ i) y := by
  filter_upwards [H.range hR] with i ⟨h1, h2, h3, h4, h5, h6⟩ y y0 yR
  refine ((h1.phase _ (h6 y y0 yR).1 (h6 y y0 yR).2).comp y (pn_deriv i y)).congr_deriv ?_
  have := h1.e0
  field_simp

end

end QOU.TaylorWoodward.TurningPoint
