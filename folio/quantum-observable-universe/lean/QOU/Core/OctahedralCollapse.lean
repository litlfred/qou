import QOU.Core.OctahedralEdges
import QOU.Core.EdgeCrushing

/-!
# QOU.Core.OctahedralCollapse — the collapsed gluing of an open link diagram

Cutting a segment `s` of a link diagram gives an open diagram. Garoufalidis–Yoon
(arXiv 2411.03801, §3.2) crush four edges of the octahedral decomposition: those of the two
regions beside `s`, of the over-arc of `s` and of the under-arc of `s`. The tetrahedra that
contain none of the four are kept, and the faces are paired along the crushed ones.

`Diagram.CrushedEdge s` is this set of edges. It respects the octahedral gluing
(`crushedEdge_invariant`), so whenever no crushed tetrahedron with a surviving face has two
crushed edges (`Diagram.Collapsible s`, a finite condition on the diagram), the kept tetrahedra
form a well-formed gluing (`collapse_wellFormed`).

Finite combinatorics; no ring and no field. That the glued space is the complement of the link
is not claimed here.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing

namespace Diagram

variable {N : ℕ} (D : Diagram N)

/-- Two corners in the same region: joined by the region walk. -/
def SameRegion : Fin N × Fin 4 → Fin N × Fin 4 → Prop :=
  Relation.EqvGen fun x y => y = D.regionNext x

/-- Across an outer face one stays in the region. -/
theorem sameRegion_partner (x : Fin N × Fin 4) {f : Fin 4} (h2 : f ≠ 2) (h3 : f ≠ 3) :
    D.SameRegion x (D.cornerPartner x f).1 := by
  obtain ⟨c, k⟩ := x
  by_cases hf : f = outerFace k
  · subst hf; rw [cornerPartner_left]
    exact Relation.EqvGen.rel _ _ rfl
  · rw [cornerPartner_right D c k f h2 h3 hf]
    refine (Relation.EqvGen.rel _ _ ?_).symm _ _
    simp only [acrossRight, regionNext, D.opp_opp, add_sub_cancel_right]

variable (s : Fin N × Fin 4)

/-- The edge from the apex `a` to `v` in the corner `x` is on the over-arc or on the under-arc
of `s`. -/
def CrushedArc (x : Fin N × Fin 4) (a v : Fin 4) : Prop :=
  ((equator x.2 v).val % 2 = 0 → D.SameOver (arcEnd x a v) s) ∧
    ((equator x.2 v).val % 2 = 1 → D.SameUnder (arcEnd x a v) s)

/-- The corner `x` is in one of the two regions beside `s`. -/
def CrushedRegion (x : Fin N × Fin 4) : Prop :=
  D.SameRegion x s ∨ D.SameRegion x (D.opp s)

/-- **The crushed edges** of the diagram cut at the segment `s`. -/
def CrushedEdge (x : Fin N × Fin 4) (a b : Fin 4) : Prop :=
  (a = 0 ∨ a = 1) ∧ (b = 2 ∨ b = 3) ∧ D.CrushedArc s x a b ∨
    (b = 0 ∨ b = 1) ∧ (a = 2 ∨ a = 3) ∧ D.CrushedArc s x b a ∨
    (a = 2 ∧ b = 3 ∨ a = 3 ∧ b = 2) ∧ D.CrushedRegion s x

theorem crushedEdge_symm (x : Fin N × Fin 4) (a b : Fin 4) (h : D.CrushedEdge s x a b) :
    D.CrushedEdge s x b a := by
  unfold CrushedEdge at h ⊢; tauto

theorem crushedEdge_ne (x : Fin N × Fin 4) (a b : Fin 4) (h : D.CrushedEdge s x a b) :
    a ≠ b := by
  rintro rfl
  rcases h with ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩ | ⟨h1, -⟩ <;> revert a <;> decide

/-- Crossing a face keeps the crushed arcs. -/
theorem crushedArc_invariant (x : Fin N × Fin 4) {f a v : Fin 4} (ha : a = 0 ∨ a = 1)
    (hv : v = 2 ∨ v = 3) (haf : a ≠ f) (hvf : v ≠ f) (h : D.CrushedArc s x a v) :
    (D.cornerPerm x f a = 0 ∨ D.cornerPerm x f a = 1) ∧
      (D.cornerPerm x f v = 2 ∨ D.cornerPerm x f v = 3) ∧
      D.CrushedArc s (D.cornerPartner x f).1 (D.cornerPerm x f a) (D.cornerPerm x f v) := by
  obtain ⟨c, k⟩ := x
  by_cases h2 : f = 2
  · subst h2
    obtain rfl : v = 3 := by rcases hv with rfl | rfl <;> [exact absurd rfl hvf; rfl]
    rcases ha with rfl | rfl <;>
      simpa [cornerPerm, cornerPartner, CrushedArc, arcEnd, arcIdx, equator] using h
  by_cases h3 : f = 3
  · subst h3
    obtain rfl : v = 2 := by rcases hv with rfl | rfl <;> [rfl; exact absurd rfl hvf]
    rcases ha with rfl | rfl <;>
      simpa [cornerPerm, cornerPartner, CrushedArc, arcEnd, arcIdx, equator] using h
  have key : ∀ f a : Fin 4, a = 0 ∨ a = 1 → a ≠ f → f ≠ 2 → f ≠ 3 →
      f = 0 ∧ a = 1 ∨ f = 1 ∧ a = 0 := by decide
  have hfa := key f a ha haf h2 h3
  obtain ⟨h1, h4, h5⟩ := D.cornerPerm_type (c, k) hfa hv
  obtain ⟨h6, h7⟩ := D.arcEnd_cornerPerm (c, k) hfa hv
  refine ⟨by tauto, h4, fun he => ?_, fun he => ?_⟩
  · have h8 := h5.symm.trans he
    exact ((h6 h8).symm _ _).trans _ _ _ (h.1 h8)
  · have h8 := h5.symm.trans he
    exact ((h7 h8).symm _ _).trans _ _ _ (h.2 h8)

/-- **The crushed edges respect the octahedral gluing.** -/
theorem crushedEdge_invariant (x : Fin N × Fin 4) (f a b : Fin 4) (haf : a ≠ f) (hbf : b ≠ f)
    (h : D.CrushedEdge s x a b) :
    D.CrushedEdge s (D.cornerPartner x f).1 (D.cornerPerm x f a) (D.cornerPerm x f b) := by
  rcases h with ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩ | ⟨h1, h3⟩
  · exact Or.inl (D.crushedArc_invariant s x h1 h2 haf hbf h3)
  · exact Or.inr (Or.inl (D.crushedArc_invariant s x h1 h2 hbf haf h3))
  · have hf2 : f ≠ 2 := by rintro rfl; tauto
    have hf3 : f ≠ 3 := by rintro rfl; tauto
    refine Or.inr (Or.inr ⟨?_, ?_⟩)
    · unfold cornerPerm
      rcases h1 with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> split_ifs <;> simp
    · have hr := (D.sameRegion_partner x hf2 hf3).symm _ _
      exact h3.imp (hr.trans _ _ _) (hr.trans _ _ _)

/-- **The diagram can be collapsed at `s`**: a corner with a face free of crushed edges has at
most one crushed edge. -/
def Collapsible : Prop := ∀ x k, (∀ a b, D.CrushedEdge s x a b → a = k ∨ b = k) →
  ∀ a b a' b', D.CrushedEdge s x a b → D.CrushedEdge s x a' b' →
    a = a' ∧ b = b' ∨ a = b' ∧ b = a'

variable {D s} in
/-- The crushed edges of a collapsible diagram, on the numbered tetrahedra. -/
def Collapsible.edgeCrush (h : D.Collapsible s) : EdgeCrush D.octGluing where
  K t := D.CrushedEdge s (finProdFinEquiv.symm t)
  symm t := D.crushedEdge_symm s _
  ne t := D.crushedEdge_ne s _
  invariant t k a b ha hb hK := by
    simpa only [octGluing, Equiv.symm_apply_apply] using
      D.crushedEdge_invariant s (finProdFinEquiv.symm t) k a b ha hb hK
  single t := h _

variable [∀ x a b, Decidable (D.CrushedEdge s x a b)]

variable {D s} in
/-- The crushing of a collapsible diagram. -/
def Collapsible.crushing (h : D.Collapsible s) : Crushing D.octGluing :=
  haveI : ∀ t a b, Decidable (h.edgeCrush.K t a b) := fun t a b =>
    inferInstanceAs (Decidable (D.CrushedEdge s (finProdFinEquiv.symm t) a b))
  h.edgeCrush.toCrushing D.octGluing_wellFormed

/-- **The collapsed gluing of a diagram cut at `s` is well-formed**: the kept tetrahedra, in any
numbering `e`, are glued in pairs of faces, no face to itself, with orientation. -/
theorem collapse_wellFormed (h : D.Collapsible s) {n' : ℕ}
    (e : Fin n' ≃ {t // h.crushing.kept t = true}) :
    (h.crushing.glue D.octGluing_wellFormed e).WellFormed :=
  h.crushing.glue_wellFormed D.octGluing_wellFormed e

end Diagram

end QOU.Core.OctahedralGluing
