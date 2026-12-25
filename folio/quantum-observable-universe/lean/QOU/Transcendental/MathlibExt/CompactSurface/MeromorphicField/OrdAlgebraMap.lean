import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.OrdAdd

/-!
# The field of meromorphic functions on a Riemann surface: `ord_algebraMap`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 ord_algebraMap
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

variable (X : Type u) [TopologicalSpace X] [ChartedSpace ℂ X]
variable {X}

section connected

variable [T1Space X] [PreconnectedSpace X] [Nonempty X]

theorem ord_algebraMap (x : X) {c : ℂ} (hc : c ≠ 0) : ord x (algebraMap ℂ (Mero X) c) = 0 := by
  have h : ordAt (chartAt ℂ x) ((algebraMap ℂ (merFun X) c : merFun X) : X → ℂ) x = 0 := by
    refine (AnalyticAt.meromorphicOrderAt_eq (analyticAt_const (v := c))).trans ?_
    rw [analyticAt_const.analyticOrderAt_eq_zero.2 hc]; rfl
  change (ordAt (chartAt ℂ x) ((algebraMap ℂ (merFun X) c : merFun X) : X → ℂ) x).untop₀ = 0
  rw [h]; rfl

end connected

end CompactSurface
