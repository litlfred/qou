/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.IntegrandDecay.EventuallyOffPoles

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `norm_prod_le`

Exponential decay of the integrand along a line.

Archimedean step: T3 `norm_prod_le`
-/

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] {P : Type*} [TopologicalSpace P]

theorem norm_prod_le {f g : ι → ℂ} (h : ∀ i, ‖f i‖ ≤ 2 ∧ ‖g i‖ ≤ 2) : ‖∏ i, f i * g i‖ ≤ 4 ^ Fintype.card ι := by
  rw [norm_prod]
  refine (Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) (g := fun _ => (4:ℝ)) fun i _ => ?_).trans (by simp)
  rw [norm_mul]
  calc ‖f i‖ * ‖g i‖ ≤ 2 * 2 := mul_le_mul (h i).1 (h i).2 (norm_nonneg _) (by norm_num)
    _ = 4 := by norm_num

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
