import QOU.Transcendental.MassTheory.BindingLawClassInvariants.CauchyAdmitsEveryConstant

/-!
# `BindingLawClassInvariants`, step 3 of 4: `negLog_strictAntiOn`

Split from `QOU.Transcendental.MassTheory.BindingLawClassInvariants` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BindingLawClassInvariants.lean`.

Archimedean step: T3 negLog_strictAntiOn
-/

namespace QOU.Mass.BindingLawClassInvariants

open Real Set

/-- The log law `B = −c · ln μ`, `c > 0`, is in the class. -/
theorem negLog_strictAntiOn {c : ℝ} (hc : 0 < c) :
    StrictAntiOn (fun μ => -c * log μ) (Ioi 0) := by
  intro a ha b hb hab
  have := strictMonoOn_log ha hb hab
  simp only
  nlinarith

end QOU.Mass.BindingLawClassInvariants
