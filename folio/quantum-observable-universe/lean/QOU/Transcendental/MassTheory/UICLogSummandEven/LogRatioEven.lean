import Mathlib.Tactic
import QOU.MassTheory.UICFunctionalSelection

/-!
# `UICLogSummandEven`, step 1 of 2: `logRatio_even`

Split from `QOU.Transcendental.MassTheory.UICLogSummandEven` so that each module carries one archimedean step
(issue #12834). The file's overview is in `UICLogSummandEven.lean`.

Archimedean step: T1 logRatio_even
-/

namespace QOU.MassTheory.UICLogSummandEven

open QOU.MassTheory.UICFunctionalSelection

/-- The summand displayed in `prop:unified-iterative-correction`:
`ln|tr M_λ| − ln d_λ`, as a function of the **signed** trace. -/
noncomputable def logRatio (d : ℝ) (τ : ℝ) : ℝ := Real.log |τ| - Real.log d

/-- **The displayed summand is even in the trace.**  `|·|` discards the sign
before `Real.log` ever sees it, so `f_d(−τ) = f_d(τ)` unconditionally — no
positivity hypothesis on `τ`, and none on `d`. -/
theorem logRatio_even (d τ : ℝ) : logRatio d (-τ) = logRatio d τ := by
  unfold logRatio
  rw [abs_neg]

end QOU.MassTheory.UICLogSummandEven
