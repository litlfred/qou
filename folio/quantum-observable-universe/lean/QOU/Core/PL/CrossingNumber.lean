/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.RegularProjection

/-!
# Double points of a projection, and the crossing number of a link type

Over an ordered commutative ring `𝕜`, for a polygonal link `L` in `𝕜³` and the vertical
projection `pr : 𝕜³ → 𝕜²`:

* `PolygonalLink.doublePoints L`: the points of the plane over which `L` has two distinct points.
  For a regular projection these are the crossings of the diagram.
* `PolygonalLink.IsDiagram L`: `L` has a regular projection with finitely many double points.
* `crossingNumber K`: for a link type `K` (a class of links up to Δ-equivalence), the least number
  of double points of a diagram of a link in `K` (`0` if `K` has no diagram).
* `crossingNumber_le`: every diagram of a link in `K` has at least `crossingNumber K` double points.
* `crossingNumber_mk_le` and `exists_diagram_eq_crossingNumber`: the minimum is attained when a
  diagram exists.

Nothing here assumes that a link can be moved into general position.

Ring arithmetic and the order only. No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- The **double points** of the vertical projection of `L`: the points of the plane with two
distinct preimages on `L`. -/
def PolygonalLink.doublePoints (L : PolygonalLink 𝕜 (Fin 3 → 𝕜)) : Set (𝕜 × 𝕜) :=
  {y | ∃ x ∈ L.carrier, ∃ x' ∈ L.carrier, x ≠ x' ∧ pr x = y ∧ pr x' = y}

/-- `L` is a **diagram**: its projection is regular and has finitely many double points. -/
def PolygonalLink.IsDiagram (L : PolygonalLink 𝕜 (Fin 3 → 𝕜)) : Prop :=
  L.IsRegularProj ∧ L.doublePoints.Finite

/-- The numbers of double points of the diagrams of links in the type `K`. -/
def diagramCrossings (K : Quotient (deltaSetoid (𝕜 := 𝕜) (E := Fin 3 → 𝕜))) : Set ℕ :=
  {n | ∃ L : PolygonalLink 𝕜 (Fin 3 → 𝕜), ⟦L⟧ = K ∧ L.IsDiagram ∧ L.doublePoints.ncard = n}

/-- The **crossing number** of a link type: the least number of double points of a diagram of a
link of that type (`0` when the type has no diagram). -/
noncomputable def crossingNumber (K : Quotient (deltaSetoid (𝕜 := 𝕜) (E := Fin 3 → 𝕜))) : ℕ :=
  sInf (diagramCrossings K)

/-- Every diagram of a link of type `K` has at least `crossingNumber K` double points. -/
theorem crossingNumber_le {K : Quotient (deltaSetoid (𝕜 := 𝕜) (E := Fin 3 → 𝕜))}
    {L : PolygonalLink 𝕜 (Fin 3 → 𝕜)} (hL : ⟦L⟧ = K) (hD : L.IsDiagram) :
    crossingNumber K ≤ L.doublePoints.ncard :=
  Nat.sInf_le ⟨L, hL, hD, rfl⟩

/-- A diagram of `L` has at least as many double points as the crossing number of the type
of `L`. -/
theorem crossingNumber_mk_le {L : PolygonalLink 𝕜 (Fin 3 → 𝕜)} (hD : L.IsDiagram) :
    crossingNumber (⟦L⟧ : Quotient (deltaSetoid (𝕜 := 𝕜) (E := Fin 3 → 𝕜))) ≤
      L.doublePoints.ncard :=
  crossingNumber_le rfl hD

/-- If the type `K` has a diagram, some diagram of a link of type `K` has exactly
`crossingNumber K` double points. -/
theorem exists_diagram_eq_crossingNumber {K : Quotient (deltaSetoid (𝕜 := 𝕜) (E := Fin 3 → 𝕜))}
    (h : ∃ L : PolygonalLink 𝕜 (Fin 3 → 𝕜), ⟦L⟧ = K ∧ L.IsDiagram) :
    ∃ L : PolygonalLink 𝕜 (Fin 3 → 𝕜), ⟦L⟧ = K ∧ L.IsDiagram ∧
      L.doublePoints.ncard = crossingNumber K := by
  obtain ⟨L, hL, hD⟩ := h
  have hne : (diagramCrossings K).Nonempty := ⟨_, L, hL, hD, rfl⟩
  exact Nat.sInf_mem hne

namespace Shape

variable {σ : Shape} {W : σ.Slot → Fin 3 → 𝕜}

/-- **A link in general position is a diagram**: its projection is regular, and two distinct
edges cross at most once, so there are finitely many double points. -/
theorem GenPos.isDiagram (hW : Simple 𝕜 W) (hG : GenPos W univ) : (link 𝕜 W hW).IsDiagram := by
  refine ⟨hG.isRegularProj hW, ?_⟩
  have hedge : ∀ e, pr (W e) ≠ pr (W (nx e)) := fun e =>
    hG.inj e trivial (nx e) trivial (nx_ne e).symm
  have hsub : (link 𝕜 W hW).doublePoints ⊆
      ⋃ p ∈ {p : σ.Slot × σ.Slot | p.1 ≠ p.2}, (pe W p.1 ∩ pe W p.2) := by
    rintro y ⟨x, hx, x', hx', hne, rfl, hy⟩
    rw [link_carrier] at hx hx'
    obtain ⟨e, hxe⟩ := mem_iUnion.mp hx
    obtain ⟨f, hxf⟩ := mem_iUnion.mp hx'
    have hef : e ≠ f := by
      rintro rfl
      exact hne (eq_of_pr_eq_of_mem_segment (hedge e) hxe hxf hy.symm)
    exact mem_biUnion (x := (e, f)) hef ⟨pr_mem_pe hxe, hy ▸ pr_mem_pe hxf⟩
  refine Finite.subset (Finite.biUnion (toFinite _) fun p hp => ?_) hsub
  refine Subsingleton.finite fun y hy y' hy' => ?_
  exact hG.pe_inter_unique trivial trivial trivial trivial hp hy.1 hy.2 hy'.1 hy'.2

end Shape

end QOU.MathlibExt.PL
