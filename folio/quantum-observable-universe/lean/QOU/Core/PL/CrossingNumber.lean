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

/-- A **crossing** of `L`: a point `xo` on edge `jo` of component `io` (the over strand) and a
point `xu` on edge `ju` of component `iu` (the under strand), over the same point of the plane,
with `xo` higher in the third coordinate. -/
structure PolygonalLink.Crossing (L : PolygonalLink 𝕜 (Fin 3 → 𝕜)) where
  io : Fin L.k
  jo : Fin ((L.comp io).n + 1)
  iu : Fin L.k
  ju : Fin ((L.comp iu).n + 1)
  xo : Fin 3 → 𝕜
  xu : Fin 3 → 𝕜
  mem_over : xo ∈ (L.comp io).edge jo
  mem_under : xu ∈ (L.comp iu).edge ju
  pr_eq : pr xo = pr xu
  lt : xu 2 < xo 2

namespace PolygonalLink.Crossing

variable {L : PolygonalLink 𝕜 (Fin 3 → 𝕜)} (c : L.Crossing)

/-- The point of the plane where the crossing is seen. -/
noncomputable def pt : 𝕜 × 𝕜 := pr c.xo

/-- The direction of the over edge, projected to the plane. -/
noncomputable def overDir : 𝕜 × 𝕜 := pr ((L.comp c.io).v ((L.comp c.io).next c.jo) - (L.comp c.io).v c.jo)

/-- The direction of the under edge, projected to the plane. -/
noncomputable def underDir : 𝕜 × 𝕜 := pr ((L.comp c.iu).v ((L.comp c.iu).next c.ju) - (L.comp c.iu).v c.ju)

/-- The **sign** of the crossing: `+1` when the under strand turns counterclockwise from the over
strand (both strands oriented by the order of their vertices), `-1` when clockwise, `0` when the
projected edges are parallel (never in a diagram in general position). -/
noncomputable def sign : SignType := SignType.sign (det2 c.overDir c.underDir)

theorem pt_mem_doublePoints : c.pt ∈ L.doublePoints := by
  refine ⟨c.xo, ?_, c.xu, ?_, fun h => (h ▸ c.lt).false, rfl, c.pr_eq.symm⟩
  · exact L.comp_carrier_subset c.io ((L.comp c.io).edge_subset_carrier c.jo c.mem_over)
  · exact L.comp_carrier_subset c.iu ((L.comp c.iu).edge_subset_carrier c.ju c.mem_under)

end PolygonalLink.Crossing

omit [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜] in
/-- Two points over the same point of the plane with the same height are equal. -/
lemma eq_of_pr_eq_of_two_eq {x x' : Fin 3 → 𝕜} (h : pr x = pr x') (h2 : x 2 = x' 2) : x = x' := by
  have h0 : x 0 = x' 0 := congrArg Prod.fst h
  have h1 : x 1 = x' 1 := congrArg Prod.snd h
  funext i; fin_cases i <;> assumption

/-- **Every double point is a crossing**: over it there is an over point and an under point, on
edges of `L`. -/
theorem PolygonalLink.exists_crossing {L : PolygonalLink 𝕜 (Fin 3 → 𝕜)} {y : 𝕜 × 𝕜}
    (hy : y ∈ L.doublePoints) : ∃ c : L.Crossing, c.pt = y := by
  obtain ⟨x, hx, x', hx', hne, rfl, hy'⟩ := hy
  have hcar : ∀ {z}, z ∈ L.carrier → ∃ i j, z ∈ (L.comp i).edge j := by
    intro z hz
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    obtain ⟨j, hj⟩ := mem_iUnion.mp hi
    exact ⟨i, j, hj⟩
  obtain ⟨i, j, hj⟩ := hcar hx
  obtain ⟨i', j', hj'⟩ := hcar hx'
  have h2 : x 2 ≠ x' 2 := fun h => hne (eq_of_pr_eq_of_two_eq hy'.symm h)
  rcases lt_or_gt_of_ne h2 with hlt | hlt
  · exact ⟨⟨i', j', i, j, x', x, hj', hj, hy', hlt⟩, hy'⟩
  · exact ⟨⟨i, j, i', j', x, x', hj, hj', hy'.symm, hlt⟩, rfl⟩

/-- **Over and under are determined by the point of the plane** in a regular projection: two
crossings seen at the same point have the same over point and the same under point. -/
theorem PolygonalLink.Crossing.xo_xu_eq {L : PolygonalLink 𝕜 (Fin 3 → 𝕜)} (hR : L.IsRegularProj)
    (c d : L.Crossing) (h : c.pt = d.pt) : c.xo = d.xo ∧ c.xu = d.xu := by
  have mem : ∀ (e : L.Crossing), e.xo ∈ L.carrier ∧ e.xu ∈ L.carrier := fun e =>
    ⟨L.comp_carrier_subset e.io ((L.comp e.io).edge_subset_carrier e.jo e.mem_over),
      L.comp_carrier_subset e.iu ((L.comp e.iu).edge_subset_carrier e.ju e.mem_under)⟩
  have hne : ∀ (e : L.Crossing), e.xo ≠ e.xu := fun e h' => (h' ▸ e.lt).false
  have hc := mem c; have hd := mem d
  have p1 : pr c.xo = pr d.xo := h
  have p2 : pr c.xo = pr d.xu := h.trans d.pr_eq
  have p3 : pr c.xo = pr c.xu := c.pr_eq
  -- `d.xo` and `d.xu` are each `c.xo` or `c.xu`
  have h1 : d.xo = c.xo ∨ d.xo = c.xu := by
    rcases hR.1 _ hc.1 _ hc.2 _ hd.1 p3 p1 with e | e | e
    · exact absurd e (hne c)
    · exact Or.inl e.symm
    · exact Or.inr e.symm
  have h2 : d.xu = c.xo ∨ d.xu = c.xu := by
    rcases hR.1 _ hc.1 _ hc.2 _ hd.2 p3 p2 with e | e | e
    · exact absurd e (hne c)
    · exact Or.inl e.symm
    · exact Or.inr e.symm
  rcases h1 with e1 | e1 <;> rcases h2 with e2 | e2
  · exact absurd (e1.trans e2.symm) (hne d)
  · exact ⟨e1.symm, e2.symm⟩
  · exfalso; have := d.lt; rw [e1, e2] at this; exact lt_asymm this c.lt
  · exact absurd (e1.trans e2.symm) (hne d)

/-- The **crossing sign** at a double point of a regular projection. -/
noncomputable def PolygonalLink.crossingSign (L : PolygonalLink 𝕜 (Fin 3 → 𝕜)) (y : 𝕜 × 𝕜) :
    SignType := by
  classical
  exact if h : ∃ c : L.Crossing, c.pt = y then h.choose.sign else 0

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
