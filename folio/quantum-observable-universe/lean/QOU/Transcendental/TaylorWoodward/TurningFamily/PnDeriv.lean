/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningFamily.FamAngleLim

set_option autoImplicit false

/-!
# Families of recurrences with a turning point: `pn_deriv`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

variable (H : Fam l C c ρ T e t a a₁ a₂ a₃ Ψ)

include H

omit H in
theorem pn_deriv (i : ι) (x : ℝ) : HasDerivAt (pn e t a₁ i) (e i / un e t a₁ i) x := by
  exact (((hasDerivAt_id x).const_mul (e i / un e t a₁ i)).const_add (t i)).congr_deriv (mul_one _)

end

end QOU.TaylorWoodward.TurningPoint
