/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LineDeformation.UnifDecayEventually

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `stateLine_shift`

The state integral does not change when its line is moved through admissible lines.

Archimedean step: T3 `stateLine_shift`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

variable {ι : Type*} [Fintype ι]

theorem stateLine_shift (c d z : ℂ) (A B : ι → ℂ) (τ : ℂ) (t : ℝ) : stateLine (c + t * d) d z A B τ = stateLine c d z A B τ := by
  unfold stateLine
  rw [← integral_add_right_eq_self (fun s : ℝ => integrand z A B τ (c + s * d) * d) t]
  refine integral_congr_ae (Eventually.of_forall fun s => ?_)
  simp only; congr 2; push_cast; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
