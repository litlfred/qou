/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Circles.AnalyticAtNormSqSub

/-!
# Chart circles on a Riemann surface meet finitely often, for generic radii: `analyticOnNhd_chart_trans`

One step of `QOU.Transcendental.MathlibExt.Rado.Circles`.

Archimedean step: T3 `analyticOnNhd_chart_trans`
-/

namespace MathlibExt.Rado

open Set Filter Topology Complex Manifold

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- **Chart changes of a complex manifold are holomorphic, hence analytic.** -/
theorem analyticOnNhd_chart_trans [IsManifold 𝓘(ℂ) 1 X] (x x' : X) :
    AnalyticOnNhd ℂ (chartAt ℂ x ∘ (chartAt ℂ x').symm)
      ((chartAt ℂ x').symm ≫ₕ chartAt ℂ x).source := by
  have h := contDiffOn_ext_coord_change (I := 𝓘(ℂ)) (n := 1) x x'
  have hs : ((extChartAt 𝓘(ℂ) x').symm ≫ extChartAt 𝓘(ℂ) x).source =
      ((chartAt ℂ x').symm ≫ₕ chartAt ℂ x).source := by
    rw [ext_coord_change_source]; simp
  rw [hs] at h
  simp only [extChartAt_coe, extChartAt_coe_symm, modelWithCornersSelf_coe,
    modelWithCornersSelf_coe_symm, Function.id_comp, Function.comp_id] at h
  exact (h.differentiableOn one_ne_zero).analyticOnNhd
    ((chartAt ℂ x').symm ≫ₕ chartAt ℂ x).open_source

end MathlibExt.Rado
