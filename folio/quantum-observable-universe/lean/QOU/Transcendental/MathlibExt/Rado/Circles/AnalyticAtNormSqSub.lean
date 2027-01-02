/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Circles.AnalyticAtCirc

/-!
# Chart circles on a Riemann surface meet finitely often, for generic radii: `analyticAt_normSq_sub`

One step of `QOU.Transcendental.MathlibExt.Rado.Circles`.

Archimedean step: T3 `analyticAt_normSq_sub`
-/

namespace MathlibExt.Rado

open Set Filter Topology Complex Manifold

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- `z ↦ ‖z - c‖ ^ 2` is real-analytic on `ℂ`. -/
theorem analyticAt_normSq_sub (c z : ℂ) : AnalyticAt ℝ (fun w : ℂ => ‖w - c‖ ^ 2) z := by
  have h : (fun w : ℂ => ‖w - c‖ ^ 2) =
      fun w => reCLM (w - c) * reCLM (w - c) + imCLM (w - c) * imCLM (w - c) := by
    funext w
    rw [← normSq_eq_norm_sq, normSq_apply]
    rfl
  rw [h]
  have hre : AnalyticAt ℝ (fun w : ℂ => reCLM (w - c)) z :=
    (reCLM.analyticAt _).comp (analyticAt_id.sub analyticAt_const)
  have him : AnalyticAt ℝ (fun w : ℂ => imCLM (w - c)) z :=
    (imCLM.analyticAt _).comp (analyticAt_id.sub analyticAt_const)
  exact (hre.mul hre).add (him.mul him)

end MathlibExt.Rado
