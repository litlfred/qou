/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningProfile

set_option autoImplicit false

/-!
# The Wronskian at the end of the range

The Wronskian of an oscillating solution of the recurrence with the comparison solution.
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {ι : Type*} {l : Filter ι} {C c ρ T : ℝ} {e t : ι → ℝ} {a a₁ a₂ a₃ Ψ : ι → ℝ → ℝ}

theorem prof_wr {Z : ℝ} (hZ : 0 < Z) : prof Z * conj (prof' Z) - conj (prof Z) * prof' Z = 2 * I := by
  have k : ∀ y : ℝ, conj (exp (-(I * y))) = exp (I * y) := fun y => by rw [← exp_conj]; simp
  have k2 : ∀ y : ℝ, exp (I * y) * exp (-(I * y)) = 1 := fun y => by rw [← exp_add]; simp
  have k3 : (Z ^ (-(1 / 4) : ℝ)) * (Z ^ (-(1 / 4) : ℝ)) * √Z = 1 := by
    rw [Real.sqrt_eq_rpow, ← Real.rpow_add hZ, ← Real.rpow_add hZ]; norm_num
  have k3' : ((Z ^ (-(1 / 4) : ℝ) : ℝ) : ℂ) * (Z ^ (-(1 / 4) : ℝ) : ℝ) * (√Z : ℝ) = 1 := by exact_mod_cast k3
  simp only [prof, prof', map_mul, map_sub, conj_ofReal, k, conj_I]
  have := k2 (2 / 3 * Z ^ (3 / 2 : ℝ))
  set E := exp (I * (2 / 3 * Z ^ (3 / 2 : ℝ) : ℝ))
  set E' := exp (-(I * (2 / 3 * Z ^ (3 / 2 : ℝ) : ℝ)))
  rw [ofReal_mul (Z ^ (-(1 / 4) : ℝ)) √Z]
  linear_combination 2 * I * k3' + 2 * I * ((Z ^ (-(1 / 4) : ℝ) : ℝ) : ℂ) * (Z ^ (-(1 / 4) : ℝ) : ℝ) * (√Z : ℝ) * this

end

end QOU.TaylorWoodward.TurningPoint
