import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.RegularEq

/-!
# The field of meromorphic functions on a Riemann surface: `analyticAt_ext`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 analyticAt_ext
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

theorem analyticAt_ext {g h : ℂ → ℂ} {z : ℂ} (hh : AnalyticAt ℂ h z)
    (hgh : ∀ᶠ w in 𝓝 z, g w = h w) :
    AnalyticAt ℂ g z := hh.congr (hgh.mono fun _ h => h.symm)

end connected

end CompactSurface
