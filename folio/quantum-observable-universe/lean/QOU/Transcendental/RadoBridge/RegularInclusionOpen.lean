import MathlibExt.RegularQuotient
import Mathlib.Topology.Algebra.ConstMulAction

/-!
# The quotient of the regular locus is open in `M / G`

Bean `qou-gu23`, step 3 of the Riemann–Hurwitz bridge over Radó (owner card 2026-12-27).

When `G` acts on `M` by homeomorphisms with closed singular set, the inclusion
`(M \ S) / G → M / G` (`MathlibExt.SingularSet.regularInclusion`) is an open embedding. It is
continuous because it lifts the orbit map, injective (`regularInclusion_injective`), and open
because the image of an open set is the orbit-map image of an open subset of `M`
(`image_regularInclusion`), and the orbit map of an action by homeomorphisms is open.

Archimedean step: T3 MathlibExt.SingularSet.isOpenEmbedding_regularInclusion

No axiom, no `sorry`.
-/

set_option autoImplicit false

namespace MathlibExt.SingularSet

open Topology

variable (G M : Type*) [Group G] [MulAction G M] [TopologicalSpace M]

/-- **The quotient of the regular locus is an open subset of `M / G`.** -/
theorem isOpenEmbedding_regularInclusion [ContinuousConstSMul G M]
    (hS : IsClosed (singularSet G M)) :
    IsOpenEmbedding (regularInclusion G M) := by
  letI := regularAction G M
  have hc : Continuous (regularInclusion G M) :=
    continuous_quot_lift _ (continuous_quot_mk.comp continuous_subtype_val)
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap hc (regularInclusion_injective G M)
    fun U hU => ?_
  rw [image_regularInclusion]
  exact isOpenMap_quotient_mk'_mul _
    (hS.isOpen_compl.isOpenMap_subtype_val _ (hU.preimage continuous_quot_mk))

end MathlibExt.SingularSet
