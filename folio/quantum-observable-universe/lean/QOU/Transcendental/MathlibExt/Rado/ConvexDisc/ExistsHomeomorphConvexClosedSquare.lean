/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ConvexDisc.FrontierUnionInsideClosedSquare

/-!
# `MathlibExt.Rado.ConvexDisc` — closed Jordan regions onto convex bodies, boundary prescribed: `exists_homeomorph_convex_closedSquare`

One step of `QOU.Transcendental.MathlibExt.Rado.ConvexDisc`.

Archimedean step: T3 `exists_homeomorph_convex_closedSquare`
-/

namespace MathlibExt.Rado

open Set Schoenflies Metric

/-- A compact convex set with nonempty interior is carried onto the closed unit square, and its
boundary onto the boundary of the square, by a homeomorphism of the plane. -/
theorem exists_homeomorph_convex_closedSquare {P : Set Plane} (hc : Convex ℝ P)
    (hcl : IsClosed P) (hb : Bornology.IsBounded P) (hne : (interior P).Nonempty) :
    ∃ G : Plane ≃ₜ Plane, G '' P = Plane.closedSquare 0 1 ∧
      G '' frontier P = frontier (Plane.closedSquare 0 1) := by
  obtain ⟨h, -, h2, h3⟩ := exists_homeomorph_image_interior_closure_frontier_eq_unitBall hc hne hb
  have hsq : (interior (Plane.closedSquare (0 : Plane) 1)).Nonempty := by
    refine ⟨0, ?_⟩
    rw [Plane.interior_closedSquare]
    show Plane.supDist 0 0 < 1
    simp [Plane.supDist, Plane.supNorm]
  obtain ⟨k, -, k2, k3⟩ := exists_homeomorph_image_interior_closure_frontier_eq_unitBall
    (convex_closedSquare 0 1) hsq (Plane.isBounded_closedSquare 0 1)
  refine ⟨h.trans k.symm, ?_, ?_⟩
  · rw [show ⇑(h.trans k.symm) = k.symm ∘ h from rfl, image_comp, ← hcl.closure_eq, h2, ← k2,
      (Plane.isClosed_closedSquare 0 1).closure_eq]
    exact k.toEquiv.symm_image_image _
  · rw [show ⇑(h.trans k.symm) = k.symm ∘ h from rfl, image_comp, h3, ← k3]
    exact k.toEquiv.symm_image_image _

end MathlibExt.Rado
