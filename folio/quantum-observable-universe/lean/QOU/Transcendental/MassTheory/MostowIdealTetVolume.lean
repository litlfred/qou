import QOU.Transcendental.MassTheory.MostowIdealTetVolume.IdealTetVolumeFires

/-
# T2 — the ideal-tetrahedron volume identity.  The ideal tetrahedron is now an
# INDEPENDENT object and `region = chimney` is a PROVED theorem, closed MODULO
# ONE relocated cited fact (the totally-geodesic-plane model).

## Status (read this before citing — honest proven-vs-cited split)

**UPGRADE (region independence, PR #5176 / beans qou-idvt, qou-473l).**  The
former version adopted the chimney AS the ideal-tetrahedron region and proved
`region_eq_chimney` by `rfl`.  That has been replaced: the ideal tetrahedron is
now DEFINED from its four ideal vertices (`idealTetrahedron` in
`IdealTetFromVertices`, the intersection of four geodesic half-spaces built via
`IdealBoundaryGeodesicPlane`), and `region_eq_chimney` is a **proved set-equality**
(`idealTet_eq_chimney`, File A3), sorry-free, axioms
`[propext, Classical.choice, Quot.sound]` only.

**Proved in Lean, sorry-free, no new axiom:**

1. **Conformality** (`hypAngle_eq_angle`): the upper half-space metric is
   conformal, so a dihedral angle read off Euclidean face tangents at any height
   IS the hyperbolic dihedral angle.
2. **The chimney's three ∞-edge dihedral angles are `(α, β, γ)`**
   (`chimney_infedge_dihedral_eq_vertexAngle`) — a genuine computation, with the
   interior orientation of the edge-perpendicular in-face vectors certified
   (`infedge_orientation_*`).  `α + β + γ = π` is what forces the values.
3. **The chimney's genuine hyperbolic volume is `Λ(α)+Λ(β)+Λ(γ)`**
   (`hypVolume_chimney_inscribedTriangle`, pre-existing) against `dx dy dz / z³`.
4. **NEW: `idealTetrahedron … = chimney …`** (`idealTet_eq_chimney`, File A3) — the
   vertex-defined region equals the Milnor chimney, proved by DERIVING the three
   chord half-planes from the three vertical faces (via `sarea_circlePoint_unit`
   and the vertex-incidence orientation) and matching the hemisphere face to the
   chimney floor.  This is what makes `region_eq_chimney` a real proof.

**Cited, NOT proved in Lean — a single fact, now RELOCATED to File A1:**

* **The totally-geodesic-plane classification** ([ratcliffe] §4.6–4.7;
  [thurston1978] Ch. 7): in the upper half-space model the totally-geodesic planes
  ARE the vertical Euclidean planes and the hemispheres centred on `∂H³`.  This is
  ADOPTED as the concrete geodesic-plane model in
  `IdealBoundaryGeodesicPlane.geodesicPlaneThrough` — a **definition with a
  citation**, on the same footing as `hypVolume := dx dy dz / z³` and `hypAngle`
  are adopted in this corpus.  It is **not** an `axiom` and **not** a `sorry`; a
  reader who declines it reads every downstream theorem as a statement about the
  concrete Euclidean sets, one who grants it reads them as statements about genuine
  geodesic faces.  This is the ONLY residual — NOT a from-metric proof (Mathlib
  4.24.0 has no hyperbolic metric), and honestly so.

## What is NOT claimed (do not oversell)

This is **not** "T2 proved unconditionally with zero citations" — that is
impossible in Mathlib 4.24.0.  The deliverable is precisely: *the ideal
tetrahedron is independently defined, `region = chimney` is PROVED, and the sole
residual is the relocated geodesic-plane model-faithfulness citation.*  The
`MostowIdealTetVolume` class is now **optional**: `idealTetVolume_of_vertices`
gives the volume identity for the concrete vertex-defined region WITHOUT the class.

Archimedean (ℝ): `Λ`, the hyperbolic volume measure, ordering, `π` — §7c.

-- Ref: [milnor1982] https://doi.org/10.1090/S0273-0979-1982-14958-8
--      (Appendix: the ideal-simplex volume formula and the normalized position)
-- Ref: [thurston1978] Ch. 7 (ideal simplices, geodesic faces, the Lobachevsky function)
-- Ref: [ratcliffe] §4.6–4.7 (the totally-geodesic-plane classification, cited in File A1)
-- Ref: [leitner2026] beans qou-idvt (T2), qou-5gai (H1–H5), qou-krvm (iv), qou-473l

The earlier steps of this file are a chain of modules under `MostowIdealTetVolume/`, one
archimedean step each (issue #12834).

Archimedean step: T3 region_eq_chimney_is_restrictive
-/
-- The class name intentionally repeats the namespace tail (per the block's `lean.ref`
-- convention, as in `RealisationVolumeCompatibility`); the resulting duplicated-namespace
-- lint is cosmetic and disabled here.
set_option linter.dupNamespace false

namespace QOU.Archimedean.MostowIdealTetVolume

open MeasureTheory
open QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky
open QOU.Archimedean.HyperbolicVolume

/-- **The dihedral-angle field is genuinely restrictive (§3b-tax non-degeneracy).**
The whole space `ℝ³` cannot be a `region_eq_chimney` region: a chimney lies inside
the upper half-space (`chimney_subset_upperHalfSpace`), so the point at height `-1`
is in `univ` but in no chimney.  Together with `tetDihedralAngles` requiring the
*correct* vertex angles, the class asserts real content — it is not
auto-satisfiable. -/
theorem region_eq_chimney_is_restrictive :
    ¬ ∀ {α β γ : ℝ}, 0 < α → 0 < β → 0 < γ →
        α < Real.pi / 2 → β < Real.pi / 2 → γ < Real.pi / 2 → α + β + γ = Real.pi →
        ∃ t : ℝ, (Set.univ : Set (Fin 3 → ℝ)) = chimney (inscribedTriangle 1 t α β γ) 1 := by
  intro h
  have hpos : (0 : ℝ) < Real.pi / 3 := by positivity
  have hlt : Real.pi / 3 < Real.pi / 2 := by
    have hπ : 0 < Real.pi := Real.pi_pos
    linarith
  have hsum : Real.pi / 3 + Real.pi / 3 + Real.pi / 3 = Real.pi := by ring
  obtain ⟨t, hU⟩ := h hpos hpos hpos hlt hlt hlt hsum
  have hmem : (fun _ : Fin 3 => (-1 : ℝ))
      ∈ chimney (inscribedTriangle 1 t (Real.pi / 3) (Real.pi / 3) (Real.pi / 3)) 1 := by
    rw [← hU]; trivial
  have hup := chimney_subset_upperHalfSpace _ _ hmem
  simp only [upperHalfSpace, Set.mem_setOf_eq] at hup
  norm_num at hup

end QOU.Archimedean.MostowIdealTetVolume
