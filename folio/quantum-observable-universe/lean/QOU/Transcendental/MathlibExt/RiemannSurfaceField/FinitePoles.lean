/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.EventuallyContinuousAt

set_option autoImplicit false

/-!
# Orders of meromorphic functions on a compact Riemann surface: `finite_poles`

Archimedean step: T3 `finite_poles`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The poles of a meromorphic function on a compact Riemann surface are finitely many. -/
theorem finite_poles [CompactSpace X] {f : X → ℂ} (hf : ∀ p, MeroAt f p) : {p | orderAt f p < 0}.Finite := by
  have h1 : ∀ p : X, ∃ U ∈ 𝓝 p, ∀ q ∈ U, q ≠ p → 0 ≤ orderAt f q := fun p => by
    have := eventually_nhdsWithin_iff.1 (eventually_continuousAt (hf p))
    exact ⟨_, this, fun q hq hne => (orderAt_nonneg (hf q)).2 ⟨f q, (hq hne).tendsto.mono_left nhdsWithin_le_nhds⟩⟩
  choose U hU hU' using h1
  obtain ⟨t, -, ht⟩ := isCompact_univ.elim_nhds_subcover U fun p _ => hU p
  refine t.finite_toSet.subset fun q hq => ?_
  obtain ⟨p, hp, hqp⟩ := Set.mem_iUnion₂.1 (ht (Set.mem_univ q))
  by_contra hne
  exact absurd hq (not_lt.2 (hU' p q hqp fun e => hne (e ▸ hp)))

end RiemannSurfaceField
