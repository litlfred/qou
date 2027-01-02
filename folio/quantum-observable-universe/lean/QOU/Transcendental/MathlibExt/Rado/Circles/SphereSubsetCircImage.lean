/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Circles.CircMemSphere

/-!
# Chart circles on a Riemann surface meet finitely often, for generic radii: `sphere_subset_circ_image`

One step of `QOU.Transcendental.MathlibExt.Rado.Circles`.

Archimedean step: T3 `sphere_subset_circ_image`
-/

namespace MathlibExt.Rado

open Set Filter Topology Complex Manifold

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem sphere_subset_circ_image (c : ℂ) (ρ : ℝ) :
    Metric.sphere c ρ ⊆ circ c ρ '' Icc (-Real.pi) Real.pi := by
  intro z hz
  refine ⟨arg (z - c), Ioc_subset_Icc_self (arg_mem_Ioc _), ?_⟩
  rw [mem_sphere_iff_norm] at hz
  have := norm_mul_exp_arg_mul_I (z - c)
  rw [hz] at this
  simp only [circ, this]
  ring

end MathlibExt.Rado
