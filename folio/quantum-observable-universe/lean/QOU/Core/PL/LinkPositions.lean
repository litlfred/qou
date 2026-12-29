import QOU.Core.PL.LinkShape

/-!
# Polygonal links from vertex positions, and one-vertex Δ-moves, over an ordered ring

A link of a given `Shape` is described by a position map `W : σ.Slot → E` into a module `E`
over an ordered commutative ring `𝕜`. This file defines the edges `edgeW 𝕜 W e`, simplicity
`Simple 𝕜 W`, the components `poly 𝕜 W i` and the link `link 𝕜 W h`, and proves:

* `Simple.isSimple`, `Simple.disjoint`, `link_carrier`: simple positions give a polygonal link.
* `deltaEquiv_update`: **moving one vertex is a Δ-equivalence** under the triangle conditions
  (re-index the component so the moved vertex is last, then one Δ-move).
* `simple_of`, `edgeW_update_*`: a criterion for simplicity and how edges change under a move.
* `PolygonalLink.shape`, `posOf`, `simple_posOf`, `link_posOf`: every link is `link` of its own
  positions.

Everything is segments and convex hulls over `𝕜`; no division, norm or topology. PL moves are
finite data. Extracted from `QOU.Transcendental.BraidKnotOctonion.PLGenericSlide` and
generalised from `ℝ` by the per-theorem transcendental strangler (bean `qou-tnz4`). Names and
namespaces are unchanged; the scalar ring is now an explicit argument of `edgeW`, `Simple`,
`poly`, `link` (write `edgeW ℝ W` over the reals).

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

namespace Shape

variable {σ : Shape}

/-! ## Positions -/

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

variable (𝕜) in
/-- The edge in slot `e`: from vertex `e` to vertex `nx e`. -/
def edgeW (W : σ.Slot → E) (e : σ.Slot) : Set E := segment 𝕜 (W e) (W (nx e))

variable (𝕜) in
/-- **Simple positions**: the vertices are distinct, an edge meets the next one exactly in their
shared vertex, and non-adjacent edges are disjoint. -/
def Simple (W : σ.Slot → E) : Prop :=
  Function.Injective W ∧
    ∀ e f, e ≠ f →
      edgeW 𝕜 W e ∩ edgeW 𝕜 W f = if f = nx e then {W f} else if e = nx f then {W e} else ∅

variable (𝕜) in
/-- The `i`-th component as a polygon. -/
def poly (W : σ.Slot → E) (i : Fin σ.k) : Polygon 𝕜 E where
  n := σ.n i
  two_le := σ.two_le i
  v j := W ⟨i, j⟩

lemma poly_edge (W : σ.Slot → E) (i : Fin σ.k) (j : Fin (σ.n i + 1)) :
    (poly 𝕜 W i).edge j = edgeW 𝕜 W ⟨i, j⟩ := rfl

lemma poly_carrier (W : σ.Slot → E) (i : Fin σ.k) :
    (poly 𝕜 W i).carrier = ⋃ j, edgeW 𝕜 W ⟨i, j⟩ := rfl

variable {W : σ.Slot → E}

lemma Simple.adj (h : Simple 𝕜 W) (e : σ.Slot) : edgeW 𝕜 W e ∩ edgeW 𝕜 W (nx e) = {W (nx e)} := by
  rw [h.2 e (nx e) (nx_ne e).symm, if_pos rfl]

lemma Simple.disj (h : Simple 𝕜 W) {e f : σ.Slot} (hef : e ≠ f) (h1 : f ≠ nx e) (h2 : e ≠ nx f) :
    Disjoint (edgeW 𝕜 W e) (edgeW 𝕜 W f) := by
  rw [disjoint_iff_inter_eq_empty, h.2 e f hef, if_neg h1, if_neg h2]

set_option backward.isDefEq.respectTransparency false in
lemma Simple.isSimple (h : Simple 𝕜 W) (i : Fin σ.k) : (poly 𝕜 W i).IsSimple := by
  refine ⟨fun j j' hj => ?_, fun j j' hjj => ?_⟩
  · have := h.1 hj
    exact eq_of_heq (Sigma.mk.inj this).2
  · have hne : (⟨i, j⟩ : σ.Slot) ≠ ⟨i, j'⟩ := fun e => hjj (eq_of_heq (Sigma.mk.inj e).2)
    rw [poly_edge, poly_edge, h.2 _ _ hne]
    have e1 : ((⟨i, j'⟩ : σ.Slot) = nx ⟨i, j⟩) ↔ j' = (poly 𝕜 W i).next j := by
      simp [nx, Polygon.next, poly]
    have e2 : ((⟨i, j⟩ : σ.Slot) = nx ⟨i, j'⟩) ↔ j = (poly 𝕜 W i).next j' := by
      simp [nx, Polygon.next, poly]
    simp only [e1, e2]
    rfl

lemma Simple.disjoint (h : Simple 𝕜 W) :
    Pairwise fun i j => Disjoint (poly 𝕜 W i).carrier (poly 𝕜 W j).carrier := by
  intro i i' hii
  rw [poly_carrier, poly_carrier, Set.disjoint_iUnion_left]
  intro j
  rw [Set.disjoint_iUnion_right]
  intro j'
  have hne : (⟨i, j⟩ : σ.Slot) ≠ ⟨i', j'⟩ := fun e => hii (congrArg Sigma.fst e)
  refine h.disj hne (fun e => hii ?_) (fun e => hii ?_)
  · exact (congrArg Sigma.fst e).symm
  · exact congrArg Sigma.fst e

variable (𝕜) in
/-- **The link with positions `W`.** -/
def link (W : σ.Slot → E) (h : Simple 𝕜 W) : PolygonalLink 𝕜 E where
  k := σ.k
  comp := poly 𝕜 W
  simple := h.isSimple
  disjoint := h.disjoint

lemma link_carrier (h : Simple 𝕜 W) : (link 𝕜 W h).carrier = ⋃ e, edgeW 𝕜 W e := by
  ext x
  simp only [PolygonalLink.carrier, link, poly_carrier, mem_iUnion]
  exact ⟨fun ⟨i, j, hx⟩ => ⟨⟨i, j⟩, hx⟩, fun ⟨⟨i, j⟩, hx⟩ => ⟨i, j, hx⟩⟩

lemma edgeW_subset_carrier (h : Simple 𝕜 W) (e : σ.Slot) : edgeW 𝕜 W e ⊆ (link 𝕜 W h).carrier := by
  rw [link_carrier]; exact subset_iUnion (edgeW 𝕜 W) e

/-! ## Moving one vertex is a Δ-equivalence under the triangle conditions -/

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] {σ : Shape}

lemma poly_update_of_ne (W : σ.Slot → E) (s : σ.Slot) (c : E) {i : Fin σ.k} (hi : i ≠ s.1) :
    poly 𝕜 (Function.update W s c) i = poly 𝕜 W i := by
  simp only [poly, Polygon.mk.injEq, heq_eq_eq, true_and]
  funext j
  exact Function.update_of_ne (fun e => hi (congrArg Sigma.fst e)) _ _

set_option backward.isDefEq.respectTransparency false in
lemma rot_poly_update (W : σ.Slot → E) (s : σ.Slot) (c : E) :
    (poly 𝕜 (Function.update W s c) s.1).rot (s.2.val + 1) =
      ((poly 𝕜 W s.1).rot (s.2.val + 1)).setLast c := by
  obtain ⟨m, j⟩ := s
  simp only [poly, Polygon.rot, Polygon.setLast, Polygon.mk.injEq, heq_eq_eq, true_and]
  funext i
  by_cases hi : i = Fin.last _
  · subst hi
    rw [Function.update_self, sh_last]
    exact Function.update_self _ _ _
  · rw [Function.update_of_ne hi, Function.update_of_ne]
    intro e
    apply sh_ne_sh_last j hi
    rw [Sigma.mk.inj_iff] at e
    exact eq_of_heq e.2

set_option backward.isDefEq.respectTransparency false in
/-- **Moving the vertex in slot `s` to `c` is a Δ-equivalence** when `c ∉ {b, d}`,
`[b, c] ∩ [c, d] ⊆ {c}`, the triangle `{b, d, c}` meets the link only in `[b, d]`, and the
triangle `{a, c, b}` meets the moved link only in `[a, c]`; here `b = W s`, `d = W (nx s)`,
`a = W (pv s)`. -/
theorem deltaEquiv_update (W : σ.Slot → E) (hW : Simple 𝕜 W) (s : σ.Slot) (c : E)
    (hW' : Simple 𝕜 (Function.update W s c))
    (hca : c ≠ W s) (hcb : c ≠ W (nx s))
    (hseg : segment 𝕜 (W s) c ∩ segment 𝕜 c (W (nx s)) ⊆ {c})
    (htri₁ : convexHull 𝕜 {W s, W (nx s), c} ∩ (⋃ e, edgeW 𝕜 W e) = segment 𝕜 (W s) (W (nx s)))
    (htri₂ : convexHull 𝕜 {W (pv s), c, W s} ∩ (⋃ e, edgeW 𝕜 (Function.update W s c) e) =
      segment 𝕜 (W (pv s)) c) :
    DeltaEquiv (link 𝕜 W hW) (link 𝕜 _ hW') := by
  set W' := Function.update W s c with hW'_def
  set L := link 𝕜 W hW
  set L' := link 𝕜 W' hW'
  set m := s.1
  set r := s.2.val + 1
  set L₁ := L.rotateComp m r
  set L₂ := L'.rotateComp m r
  have h1 : Move L L₁ := L.move_rotateComp m r
  have h2 : Move L' L₂ := L'.move_rotateComp m r
  have hL₁m : L₁.comp m = (poly 𝕜 W m).rot r := by
    show Function.update (poly 𝕜 W) m ((poly 𝕜 W m).rotateBy r) m = _
    rw [Function.update_self, Polygon.rotateBy_eq_rot]
  have hL₂m : L₂.comp m = (poly 𝕜 W' m).rot r := by
    show Function.update (poly 𝕜 W') m ((poly 𝕜 W' m).rotateBy r) m = _
    rw [Function.update_self, Polygon.rotateBy_eq_rot]
  have hlast : ((poly 𝕜 W m).rot r).v (Fin.last _) = W s := by
    show W ⟨m, sh _ r (Fin.last _)⟩ = W s
    rw [sh_last]
  have hzero : ((poly 𝕜 W m).rot r).v 0 = W (nx s) := by
    show W ⟨m, sh _ r 0⟩ = W (nx s)
    rw [sh_zero]
    rfl
  have hpen : ((poly 𝕜 W m).rot r).v ((poly 𝕜 W m).rot r).penult = W (pv s) := by
    show W ⟨m, sh _ r ⟨σ.n m - 1, _⟩⟩ = W (pv s)
    rw [sh_penult (σ.two_le m)]
    rfl
  have hc₁ : L₁.carrier = ⋃ e, edgeW 𝕜 W e := by
    rw [PolygonalLink.rotateComp_carrier, link_carrier]
  have hc₂ : L₂.carrier = ⋃ e, edgeW 𝕜 W' e := by
    rw [PolygonalLink.rotateComp_carrier, link_carrier]
  have key : DeltaEquiv L₁ L₂ := by
    refine PolygonalLink.deltaEquiv_setLast L₁ L₂ (Equiv.refl _) m c (fun i hi => ?_) ?_ ?_ ?_
      ?_ ?_ ?_
    · show Function.update (poly 𝕜 W') m ((poly 𝕜 W' m).rotateBy r) i =
        Function.update (poly 𝕜 W) m ((poly 𝕜 W m).rotateBy r) i
      rw [Function.update_of_ne hi, Function.update_of_ne hi]
      exact poly_update_of_ne W s c hi
    · show L₂.comp m = _
      rw [hL₂m, hL₁m]
      exact rot_poly_update W s c
    · rw [hL₁m, hlast]; exact hca
    · rw [hL₁m, hzero]; exact hcb
    · rw [hL₁m, hlast, hzero]; exact hseg
    · rw [hL₁m, hlast, hzero, hc₁]; exact htri₁
    · rw [hL₁m, hlast, hpen, hc₂]; exact htri₂
  exact Relation.EqvGen.trans _ _ _ (Relation.EqvGen.rel _ _ h1)
    (Relation.EqvGen.trans _ _ _ key (Relation.EqvGen.symm _ _ (Relation.EqvGen.rel _ _ h2)))

/-! ## A criterion for simple positions -/

section Criterion

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] {σ : Shape} {W : σ.Slot → E}

lemma right_mem_edgeW (e : σ.Slot) : W (nx e) ∈ edgeW 𝕜 W e := right_mem_segment 𝕜 _ _

lemma left_mem_edgeW (e : σ.Slot) : W e ∈ edgeW 𝕜 W e := left_mem_segment 𝕜 _ _

/-- Simplicity from its halves: injective positions, adjacent edges meet only in the shared
vertex, non-adjacent edges are disjoint. -/
theorem simple_of (hinj : Function.Injective W)
    (hadj : ∀ e, edgeW 𝕜 W e ∩ edgeW 𝕜 W (nx e) ⊆ {W (nx e)})
    (hdisj : ∀ e f, e ≠ f → f ≠ nx e → e ≠ nx f → Disjoint (edgeW 𝕜 W e) (edgeW 𝕜 W f)) :
    Simple 𝕜 W := by
  refine ⟨hinj, fun e f hef => ?_⟩
  split_ifs with h1 h2
  · subst h1
    exact Subset.antisymm (hadj e)
      (singleton_subset_iff.mpr ⟨right_mem_edgeW e, left_mem_edgeW _⟩)
  · subst h2
    rw [inter_comm]
    exact Subset.antisymm (hadj f)
      (singleton_subset_iff.mpr ⟨right_mem_edgeW f, left_mem_edgeW _⟩)
  · exact disjoint_iff_inter_eq_empty.mp (hdisj e f hef h1 h2)

lemma edgeW_update_of_ne (s : σ.Slot) (c : E) {f : σ.Slot} (h1 : f ≠ s) (h2 : nx f ≠ s) :
    edgeW 𝕜 (Function.update W s c) f = edgeW 𝕜 W f := by
  simp only [edgeW, Function.update_of_ne h1, Function.update_of_ne h2]

lemma edgeW_update_self (s : σ.Slot) (c : E) :
    edgeW 𝕜 (Function.update W s c) s = segment 𝕜 c (W (nx s)) := by
  simp only [edgeW, Function.update_self, Function.update_of_ne (nx_ne s)]

lemma edgeW_update_pv (s : σ.Slot) (c : E) :
    edgeW 𝕜 (Function.update W s c) (pv s) = segment 𝕜 (W (pv s)) c := by
  rw [edgeW, nx_pv, Function.update_self, Function.update_of_ne (pv_ne s)]

lemma edgeW_pv (s : σ.Slot) : edgeW 𝕜 W (pv s) = segment 𝕜 (W (pv s)) (W s) := by
  simp only [edgeW, nx_pv]

end Criterion


end Shape

/-! ## From a link to positions -/

namespace PolygonalLink

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

/-- The shape of a link. -/
def shape (L : PolygonalLink 𝕜 E) : Shape where
  k := L.k
  n i := (L.comp i).n
  two_le i := (L.comp i).two_le

/-- The vertex positions of a link. -/
def posOf (L : PolygonalLink 𝕜 E) : L.shape.Slot → E := fun e => (L.comp e.1).v e.2

set_option backward.isDefEq.respectTransparency false in
theorem simple_posOf (L : PolygonalLink 𝕜 E) : Shape.Simple 𝕜 L.posOf := by
  refine ⟨fun e f hef => ?_, fun e f hef => ?_⟩
  · obtain ⟨i, j⟩ := e
    obtain ⟨i', j'⟩ := f
    by_cases hi : i = i'
    · subst hi
      have := (L.simple i).1 hef
      simp only at this
      subst this
      rfl
    · exfalso
      have h1 : L.posOf ⟨i, j⟩ ∈ (L.comp i).carrier := (L.comp i).vertex_mem_carrier j
      have h2 : L.posOf ⟨i', j'⟩ ∈ (L.comp i').carrier := (L.comp i').vertex_mem_carrier j'
      rw [← hef] at h2
      exact Set.disjoint_left.mp (L.disjoint hi) h1 h2
  · obtain ⟨i, j⟩ := e
    obtain ⟨i', j'⟩ := f
    by_cases hi : i = i'
    · subst hi
      have hj : j ≠ j' := fun e => hef (by rw [e])
      have := (L.simple i).2 j j' hj
      have e1 : ((⟨i, j'⟩ : L.shape.Slot) = Shape.nx ⟨i, j⟩) ↔ j' = (L.comp i).next j := by
        simp [Shape.nx, Polygon.next, shape]
      have e2 : ((⟨i, j⟩ : L.shape.Slot) = Shape.nx ⟨i, j'⟩) ↔ j = (L.comp i).next j' := by
        simp [Shape.nx, Polygon.next, shape]
      simp only [e1, e2]
      exact this
    · have hne1 : ¬ ((⟨i', j'⟩ : L.shape.Slot) = Shape.nx ⟨i, j⟩) :=
        fun e => hi (congrArg Sigma.fst e).symm
      have hne2 : ¬ ((⟨i, j⟩ : L.shape.Slot) = Shape.nx ⟨i', j'⟩) :=
        fun e => hi (congrArg Sigma.fst e)
      rw [if_neg hne1, if_neg hne2]
      apply Set.eq_empty_of_forall_notMem
      rintro x ⟨h1, h2⟩
      exact Set.disjoint_left.mp (L.disjoint hi) ((L.comp i).edge_subset_carrier j h1)
        ((L.comp i').edge_subset_carrier j' h2)

theorem link_posOf (L : PolygonalLink 𝕜 E) : Shape.link 𝕜 L.posOf L.simple_posOf = L := rfl

end PolygonalLink

end QOU.MathlibExt.PL
