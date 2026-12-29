/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Circles.ContinuousCirc

/-!
# Chart circles on a Riemann surface meet finitely often, for generic radii: `circ_mem_sphere`

One step of `QOU.Transcendental.MathlibExt.Rado.Circles`.

Archimedean step: T3 `circ_mem_sphere`
-/

namespace MathlibExt.Rado

open Set Filter Topology Complex Manifold

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem circ_mem_sphere (c : ℂ) {ρ : ℝ} (hρ : 0 ≤ ρ) (θ : ℝ) : circ c ρ θ ∈ Metric.sphere c ρ := by
  simp [circ, mem_sphere_iff_norm, norm_exp_ofReal_mul_I, abs_of_nonneg hρ]

end MathlibExt.Rado
