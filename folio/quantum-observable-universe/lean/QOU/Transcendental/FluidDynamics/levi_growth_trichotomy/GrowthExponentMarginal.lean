import QOU.Transcendental.FluidDynamics.levi_growth_trichotomy.GrowthExponentTrichotomy

/-!
# `levi_growth_trichotomy`, step 2 of 3: `growthExponent_marginal`

Split from `QOU.Transcendental.FluidDynamics.levi_growth_trichotomy` so that each module carries one archimedean step
(issue #12834). The file's overview is in `levi_growth_trichotomy.lean`.

Archimedean step: T3 growthExponent_marginal
-/

namespace QOU.FluidDynamics

/-- Structure-level form of `beta_marginal_undetermined`. -/
theorem growthExponent_marginal (T : GrowthExponent)
    (h : 0 < T.beta ∧ T.beta < 1) : T.beta ≠ 0 ∧ T.beta ≠ 1 :=
  beta_marginal_undetermined h

end QOU.FluidDynamics
