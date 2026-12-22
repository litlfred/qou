/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.OsgoodLemma.Defs
import QOU.Transcendental.MathlibExt.OsgoodLemma.CircleKernelInverse

/-!
# The Cauchy kernel, as an element of the Banach algebra of continuous functions, is analytic in `z`

Archimedean step: T3 `analyticAt_circleKernel_inverse`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex

/-- The Cauchy kernel, as an element of the Banach algebra of continuous functions, is analytic in `z`. -/
theorem analyticAt_circleKernel_inverse {c z : ℂ} {r : ℝ} (hz : z ∈ ball c r) :
    AnalyticAt ℂ (fun z => Ring.inverse (circleKernel c r - algebraMap ℂ C(CircleParam, ℂ) z)) z := by
  obtain ⟨u, hu⟩ := (circleKernel_inverse hz).1
  have h1 : AnalyticAt ℂ Ring.inverse (circleKernel c r - algebraMap ℂ C(CircleParam, ℂ) z) := by
    rw [← hu]; exact analyticAt_inverse u
  refine h1.comp (f := fun z => circleKernel c r - algebraMap ℂ C(CircleParam, ℂ) z) (analyticAt_const.sub ?_)
  exact (Algebra.linearMap ℂ C(CircleParam, ℂ)).toContinuousLinearMap.analyticAt z

end Complex
