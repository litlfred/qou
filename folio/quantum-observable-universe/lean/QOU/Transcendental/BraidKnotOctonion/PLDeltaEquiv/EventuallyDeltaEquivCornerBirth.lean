import QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv.RealizesInsertCornerConfig
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected
import BraidKnotOctonion.PLSubdivide

/-!
# `PLDeltaEquiv`, step 6 of 10: `eventually_deltaEquiv_cornerBirth`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaEquiv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eventually_deltaEquiv_cornerBirth
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Filter Topology

section Normed

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace PolygonalLink


/-- **General-position single-corner birth perturbation (`#9114`).**
Let `V_lo` (`N` vertices) and `V_hi` (`N_m + 1` vertices) vary continuously with `x : X`, such that
at `x₀`, `V_lo x₀` realizes `L₀`, `c₀` lies in the open closing edge of component `m`, and `V_hi x₀`
is `insertCornerConfig (V_lo x₀) m c₀`. Then for all `x` near `x₀` (including `x` where the new
corner moves off the edge into general position), any realizations `L_lo` of `V_lo x` and `L_hi` of
`V_hi x` satisfy `DeltaEquiv L_lo L_hi`. -/
theorem eventually_deltaEquiv_cornerBirth {X : Type*} [TopologicalSpace X] {x₀ : X}
    {k : ℕ} {N : Fin k → ℕ}
    (V_lo : X → (i : Fin k) → Fin (N i + 3) → E)
    (hV_lo : ∀ i, Continuous fun x => V_lo x i)
    {L₀ : PolygonalLink ℝ E} (h₀ : Realizes (V_lo x₀) L₀)
    (m : Fin k) {c₀ : E}
    (hc₀ : c₀ ∈ openSegment ℝ (V_lo x₀ m (Fin.last (N m + 2))) (V_lo x₀ m 0))
    (V_hi : X → (i : Fin k) → Fin (bumpCount N m i + 3) → E)
    (hV_hi : ∀ i, Continuous fun x => V_hi x i)
    (h₀_hi : V_hi x₀ = insertCornerConfig (V_lo x₀) m c₀) :
    ∀ᶠ x in 𝓝 x₀, ∀ L_lo L_hi : PolygonalLink ℝ E,
      Realizes (V_lo x) L_lo → Realizes (V_hi x) L_hi → DeltaEquiv L_lo L_hi := by
  obtain ⟨L₀_hi, hmove, hreal_hi⟩ := realizes_insertCornerConfig h₀ m hc₀
  have hreal_hi' : Realizes (V_hi x₀) L₀_hi := h₀_hi.symm ▸ hreal_hi
  have ev_lo := eventually_deltaEquiv_realizes V_lo hV_lo h₀
  have ev_hi := eventually_deltaEquiv_realizes V_hi hV_hi hreal_hi'
  filter_upwards [ev_lo, ev_hi] with x hx_lo hx_hi L_lo L_hi hL_lo hL_hi
  exact Relation.EqvGen.trans _ _ _
    (Relation.EqvGen.symm _ _ (hx_lo L_lo hL_lo))
    (Relation.EqvGen.trans _ _ _ (Relation.EqvGen.rel _ _ hmove) (hx_hi L_hi hL_hi))


end PolygonalLink
end Normed
end QOU.MathlibExt.PL
