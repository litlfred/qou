/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Circles.SphereSubsetCircImage

/-!
# Chart circles on a Riemann surface meet finitely often, for generic radii: `analyticAt_circ`

One step of `QOU.Transcendental.MathlibExt.Rado.Circles`.

Archimedean step: T3 `analyticAt_circ`
-/

namespace MathlibExt.Rado

open Set Filter Topology Complex Manifold

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

theorem analyticAt_circ (c : ℂ) (ρ : ℝ) (θ : ℝ) : AnalyticAt ℝ (circ c ρ) θ := by
  have h1 : AnalyticAt ℝ (fun t : ℝ => (t : ℂ) * I) θ :=
    (ofRealCLM.analyticAt θ).mul analyticAt_const
  have h2 : AnalyticAt ℝ (fun t : ℝ => exp ((t : ℂ) * I)) θ :=
    (analyticAt_cexp.restrictScalars (𝕜 := ℝ)).comp h1
  exact analyticAt_const.add (analyticAt_const.mul h2)

end MathlibExt.Rado
