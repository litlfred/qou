/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningFamily.FamOfClose

set_option autoImplicit false

/-!
# Families of recurrences with a turning point: `Fam.gap_lim`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.gap_lim {Z : ℝ} (hZ : 0 < Z) :
    Tendsto (fun p : ι × ℝ => gap (a p.1) (pn e t a₁ p.1 p.2) / un e t a₁ p.1 ^ 2) (l ×ˢ 𝓝 Z) (𝓝 Z) := by
  refine H.of_close (F := fun i y => gap (a i) (pn e t a₁ i y) / un e t a₁ i ^ 2) (f := fun y => y) hZ
    (B := fun R => 2 * (C / c ^ 2 * R ^ 2) + (R + C / c ^ 2 * R ^ 2) ^ 2) (k := 2) two_ne_zero continuousAt_id fun R hR => ?_
  filter_upwards [H.range hR] with i ⟨h1, h2, _, h4, _, h6⟩ y y0 yR using (h1.gap_close h2 y0 yR (h6 y y0 yR).2 h4).2

end

end QOU.TaylorWoodward.TurningPoint
