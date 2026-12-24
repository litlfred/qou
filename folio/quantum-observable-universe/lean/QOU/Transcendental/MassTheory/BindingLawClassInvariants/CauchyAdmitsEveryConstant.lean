import QOU.Transcendental.MassTheory.BindingLawClassInvariants.EqMulLogOfLogAdditiveOfContinuousOn

/-!
# `BindingLawClassInvariants`, step 2 of 4: `cauchy_admits_every_constant`

Split from `QOU.Transcendental.MassTheory.BindingLawClassInvariants` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BindingLawClassInvariants.lean`.

Archimedean step: T1 cauchy_admits_every_constant
-/

namespace QOU.Mass.BindingLawClassInvariants

open Real Set

/-- **Additivity does not fix the constant.** Every `c · log`, for every real `c`, satisfies
both hypotheses — so the sign (trace→energy direction) and the scale stay free. -/
theorem cauchy_admits_every_constant (c : ℝ) :
    IsLogAdditiveOnPos (fun x => c * log x) ∧ ContinuousOn (fun x => c * log x) (Ioi 0) := by
  refine ⟨?_, ?_⟩
  · intro x y hx hy
    simp only
    rw [log_mul hx.ne' hy.ne']
    ring
  · exact continuousOn_const.mul (continuousOn_log.mono (fun x hx => (ne_of_gt hx)))

/-! ## §2 The log law is in the class `B = F(μ)`

The class invariants themselves are in `QOU.Core.BindingLawClassInvariants`. -/

end QOU.Mass.BindingLawClassInvariants
