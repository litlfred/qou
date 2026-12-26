import QOU.Transcendental.MathlibExt.InvariantFormsComparison.ConstInjective

/-!
# Group cohomology as the cohomology of invariant forms, step 3 of 8: `d_const`

The overview is in `QOU.Transcendental.MathlibExt.InvariantFormsComparison`.

Archimedean step: T3 `SmoothForms.d_const`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace CategoryTheory CategoryTheory.Limits
open scoped Topology ContDiff

section

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {U : Opens E}

theorem d_const (v : F) : d (const U v) = 0 := by
  refine ext fun x hx => ?_
  rw [d_apply _ hx, show extDeriv (const U v).1 x = _ from
    (ofFun_eventuallyEq contDiffOn_const hx).extDeriv_eq, extDeriv_constOfIsEmpty]
  ext w
  simp

end

end MathlibExt.SmoothForms
