/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.DirectedEdges
import QOU.Transcendental.BraidKnotOctonion.Braiding.GenPosNear

set_option autoImplicit false

/-!
# A link with a regular projection near any link

* `PolygonalLink.exists_near_isRegularProj` : **every polygonal link in `ℝ³` is Δ-equivalent to a link with a regular projection whose edges
  are as near to its edges as we want.**

Archimedean step: T3 exists_near_isRegularProj

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

/-- **Every polygonal link has a link of the same type with a regular projection as near to it as we want**: each edge of the new link is
near an edge of the old one, and conversely. -/
theorem PolygonalLink.exists_near_isRegularProj (L : PolygonalLink ℝ R3) {δ : ℝ} (hδ : 0 < δ) :
    ∃ L' : PolygonalLink ℝ R3, DeltaEquiv L L' ∧ L'.IsRegularProj ∧
      (∀ e' ∈ L'.dedges, ∃ e ∈ L.dedges, dist e'.1 e.1 < δ ∧ dist e'.2 e.2 < δ) ∧
      ∀ e ∈ L.dedges, ∃ e' ∈ L'.dedges, dist e'.1 e.1 < δ ∧ dist e'.2 e.2 < δ := by
  obtain ⟨W, hW, h, hΔ, hG, -⟩ := Shape.exists_genPos_near L.simple_posOf _ (Metric.ball_mem_nhds _ hδ)
  have hd : ∀ t, dist (W t) (L.posOf t) < δ := (dist_pi_lt_iff hδ).1 hW
  refine ⟨_, (L.link_posOf ▸ hΔ :), hG.isRegularProj h, ?_, ?_⟩
  · rintro _ ⟨i, j, rfl⟩; exact ⟨_, ⟨i, j, rfl⟩, hd ⟨i, j⟩, hd _⟩
  · rintro _ ⟨i, j, rfl⟩; exact ⟨_, ⟨i, j, rfl⟩, hd ⟨i, j⟩, hd _⟩

end QOU.MathlibExt.PL
