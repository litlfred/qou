import QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv.EventuallyDeltaEquivCornerBirth
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected
import BraidKnotOctonion.PLSubdivide

/-!
# `PLDeltaEquiv`, step 7 of 10: `eventually_deltaEquiv_cornerDeath`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eventually_deltaEquiv_cornerDeath
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Filter Topology

section Normed

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace PolygonalLink


/-- **General-position single-corner death perturbation (`#9114`).** Symmetric form of
`eventually_deltaEquiv_cornerBirth` when an `(N_m + 1)`-vertex link collapses one corner onto an
open edge at `x₀`. -/
theorem eventually_deltaEquiv_cornerDeath {X : Type*} [TopologicalSpace X] {x₀ : X}
    {k : ℕ} {N : Fin k → ℕ}
    (V_lo : X → (i : Fin k) → Fin (N i + 3) → E)
    (hV_lo : ∀ i, Continuous fun x => V_lo x i)
    {L₀ : PolygonalLink ℝ E} (h₀ : Realizes (V_lo x₀) L₀)
    (m : Fin k) {c₀ : E}
    (hc₀ : c₀ ∈ openSegment ℝ (V_lo x₀ m (Fin.last (N m + 2))) (V_lo x₀ m 0))
    (V_hi : X → (i : Fin k) → Fin (bumpCount N m i + 3) → E)
    (hV_hi : ∀ i, Continuous fun x => V_hi x i)
    (h₀_hi : V_hi x₀ = insertCornerConfig (V_lo x₀) m c₀) :
    ∀ᶠ x in 𝓝 x₀, ∀ L_hi L_lo : PolygonalLink ℝ E,
      Realizes (V_hi x) L_hi → Realizes (V_lo x) L_lo → DeltaEquiv L_hi L_lo := by
  filter_upwards [eventually_deltaEquiv_cornerBirth V_lo hV_lo h₀ m hc₀ V_hi hV_hi h₀_hi]
    with x hx L_hi L_lo hL_hi hL_lo
  exact Relation.EqvGen.symm _ _ (hx L_lo L_hi hL_lo hL_hi)


end PolygonalLink
end Normed
end QOU.MathlibExt.PL
