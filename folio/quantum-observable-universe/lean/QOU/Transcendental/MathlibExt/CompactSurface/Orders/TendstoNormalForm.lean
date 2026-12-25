import Mathlib.Analysis.Meromorphic.NormalForm
import QOU.Transcendental.MathlibExt.CompactSurface.PoleFunctions

/-!
# Orders do not depend on the coordinate: `tendsto_normalForm`

One step towards `ordAt_comp`; see `Orders.lean`.

Archimedean step: T3 tendsto_normalForm
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

section plane

/-- Where the order is not negative, a meromorphic function tends to the value of its
normal form. -/
theorem tendsto_normalForm {g : ℂ → ℂ} {z : ℂ} (hg : MeromorphicAt g z)
    (h0 : 0 ≤ meromorphicOrderAt g z) :
    Tendsto g (𝓝[≠] z) (𝓝 (toMeromorphicNFAt g z z)) := by
  have h1 := hg.eq_nhdsNE_toMeromorphicNFAt
  have h2 := (meromorphicNFAt_toMeromorphicNFAt (f := g) (x := z)
    ).meromorphicOrderAt_nonneg_iff_analyticAt.1 (meromorphicOrderAt_congr h1 ▸ h0)
  exact (h2.continuousAt.tendsto.mono_left nhdsWithin_le_nhds).congr' h1.symm

end plane

end CompactSurface
