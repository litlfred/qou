/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningFamily.FamAngleClose

set_option autoImplicit false

/-!
# Families of recurrences with a turning point: `Fam.angle_lim`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.angle_lim {Z : ℝ} (hZ : 0 < Z) :
    Tendsto (fun p : ι × ℝ => angl (a p.1) (pn e t a₁ p.1 p.2) / un e t a₁ p.1) (l ×ˢ 𝓝 Z) (𝓝 √Z) := by
  refine H.of_close (F := fun i y => angl (a i) (pn e t a₁ i y) / un e t a₁ i) (f := fun y => √y) hZ
    (B := fun R => √(2 * (C / c ^ 2 * R ^ 2) + 25 * (R + C / c ^ 2 * R ^ 2) ^ 2)) (k := 1) one_ne_zero Real.continuous_sqrt.continuousAt fun R hR => ?_
  simpa using H.angle_close hR

end

end QOU.TaylorWoodward.TurningPoint
