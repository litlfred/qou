/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LineDeformation.StateLineShift

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `stateLine_scale`

The state integral does not change when its line is moved through admissible lines.

Archimedean step: T3 `stateLine_scale`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

variable {ι : Type*} [Fintype ι]

theorem stateLine_scale (c d z : ℂ) (A B : ι → ℂ) (τ : ℂ) {t : ℝ} (ht : 0 < t) : stateLine c (t * d) z A B τ = stateLine c d z A B τ := by
  unfold stateLine
  have := Measure.integral_comp_mul_right (fun s : ℝ => integrand z A B τ (c + s * d) * d) t
  rw [abs_of_pos (inv_pos.2 ht), eq_inv_smul_iff₀ ht.ne', ← integral_smul] at this
  rw [← this]
  refine integral_congr_ae (Eventually.of_forall fun s => ?_)
  simp only [real_smul]; rw [show c + ((s * t : ℝ) : ℂ) * d = c + s * (t * d) by push_cast; ring]; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
