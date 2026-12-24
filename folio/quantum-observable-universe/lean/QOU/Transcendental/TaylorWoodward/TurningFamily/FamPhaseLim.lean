/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningFamily.FamPhaseClose

set_option autoImplicit false

/-!
# Families of recurrences with a turning point: `Fam.phase_lim`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

theorem Fam.phase_lim {Z : ℝ} (hZ : 0 < Z) :
    Tendsto (fun p : ι × ℝ => Ψ p.1 (pn e t a₁ p.1 p.2)) (l ×ˢ 𝓝 Z) (𝓝 (2 / 3 * Z ^ (3 / 2 : ℝ))) :=
  H.of_close (F := fun i y => Ψ i (pn e t a₁ i y)) (f := fun y => 2 / 3 * y ^ (3 / 2 : ℝ)) hZ
    (B := fun R => √(2 * (C / c ^ 2 * R ^ 2) + 25 * (R + C / c ^ 2 * R ^ 2) ^ 2) * R) (k := 1) one_ne_zero
    ((Real.continuousAt_rpow_const _ _ (Or.inr (by norm_num))).const_mul _) fun R hR => H.phase_close hR

end

end QOU.TaylorWoodward.TurningPoint
