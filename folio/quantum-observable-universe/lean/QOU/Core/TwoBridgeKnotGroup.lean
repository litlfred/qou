import QOU.Core.TwoBridgeRegions
import QOU.Core.TwoBridgeMeridian
import Mathlib.GroupTheory.PresentedGroup

/-!
# QOU.Core.TwoBridgeKnotGroup — the glued tetrahedra have the knot group as fundamental group

`Diagram.DehnGroup D x₀` is the group of a link diagram in **Dehn's presentation**: a generator for each
corner, with the relations that corners of one region are equal, the relation of each crossing, and
`x₀ = 1`.

The fundamental group of the glued tetrahedra of a triangulation without its vertices, based at a
tetrahedron, is characterised by its homomorphisms to any group `Γ`: they are the flat cocycles with
values in `Γ`, up to a choice in each tetrahedron that is `1` at the base.
`Word.exists_universal` shows that for the collapsed triangulation of a mixed 2-bridge word **Dehn's
group of the diagram has this universal property**: there is a flat cocycle with values in it from
which every flat cocycle arises by exactly one homomorphism. The closed curve in the link of the ideal
vertex whose holonomy is the completeness equation goes to the element of a meridian
(`Word.exists_universal_meridian`).

What is proved is a statement about the triangulation as a gluing of tetrahedra, with loops and
homotopies in the combinatorial sense (crossing faces, going round edges). For the glued topological
space it is `Word.fundamentalGroup_equiv_dehnGroup`. Any group; no ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram Finset

namespace Diagram

variable {N : ℕ}

/-- The relators of Dehn's presentation, with the corner `x₀` as the base region. -/
def dehnRels (D : Diagram N) (x₀ : Fin N × Fin 4) : Set (FreeGroup (Fin N × Fin 4)) :=
  {g | (∃ d, g = (FreeGroup.of d)⁻¹ * FreeGroup.of ((D.opp d).1, (D.opp d).2 - 1)) ∨
    (∃ c, g = (FreeGroup.of (c, 0))⁻¹ * FreeGroup.of (c, 1) *
      ((FreeGroup.of (c, 2))⁻¹ * FreeGroup.of (c, 3))) ∨ g = FreeGroup.of x₀}

/-- **The group of a link diagram**, in Dehn's presentation. -/
abbrev DehnGroup (D : Diagram N) (x₀ : Fin N × Fin 4) : Type := PresentedGroup (D.dehnRels x₀)

variable {D : Diagram N} {x₀ : Fin N × Fin 4}

/-- The generators form a region labelling. -/
theorem isDehn_of : D.IsDehn fun x => (PresentedGroup.of x : D.DehnGroup x₀) := by
  constructor
  · intro d
    have h : (PresentedGroup.mk (D.dehnRels x₀))
        ((FreeGroup.of d)⁻¹ * FreeGroup.of ((D.opp d).1, (D.opp d).2 - 1)) = 1 :=
      PresentedGroup.one_of_mem (Or.inl ⟨d, rfl⟩)
    rw [map_mul, map_inv, inv_mul_eq_one] at h
    exact h
  · intro c
    have h : (PresentedGroup.mk (D.dehnRels x₀)) ((FreeGroup.of (c, 0))⁻¹ * FreeGroup.of (c, 1) *
        ((FreeGroup.of (c, 2))⁻¹ * FreeGroup.of (c, 3))) = 1 :=
      PresentedGroup.one_of_mem (Or.inr (Or.inl ⟨c, rfl⟩))
    exact h

theorem of_base : (PresentedGroup.of x₀ : D.DehnGroup x₀) = 1 :=
  PresentedGroup.one_of_mem (Or.inr (Or.inr rfl))

/-- A region labelling with label `1` at the base gives a homomorphism. -/
theorem exists_hom {Γ : Type*} [Group Γ] {lam : Fin N × Fin 4 → Γ} (h : D.IsDehn lam)
    (h0 : lam x₀ = 1) : ∃ φ : D.DehnGroup x₀ →* Γ, ∀ x, φ (PresentedGroup.of x) = lam x := by
  have hr : ∀ g ∈ D.dehnRels x₀, FreeGroup.lift lam g = 1 := by
    rintro g (⟨d, rfl⟩ | ⟨c, rfl⟩ | rfl)
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [inv_mul_eq_one]; exact h.seg d
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      exact h.cross c
    · rw [FreeGroup.lift_apply_of]; exact h0
  exact ⟨PresentedGroup.toGroup hr, fun x => PresentedGroup.toGroup.of hr⟩

end Diagram

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)} {Γ : Type*} [Group Γ]

/-- The image of labels under a homomorphism. -/
def RegionLabels.map {Δ : Type*} [Group Δ] (φ : Δ →* Γ) (r : RegionLabels n Δ) :
    RegionLabels n Γ where
  outer b := φ (r.outer b)
  top b := φ (r.top b)
  reg i := φ (r.reg i)

section Map

variable {Δ : Type*} [Group Δ] (φ : Δ →* Γ) (r : RegionLabels n Δ)

theorem above_map (b : Bool) (i : Fin (n + 1)) : (r.map φ).above w b i = φ (r.above w b i) := by
  unfold RegionLabels.above; split_ifs <;> rfl

theorem dehn_map {r : RegionLabels n Δ} (hr : w.Dehn r) : w.Dehn (r.map φ) := by
  refine ⟨?_, fun i hi => ?_, congrArg φ hr.closed⟩
  · have := congrArg φ hr.first
    (have hsf := this; simp only [map_mul, map_inv, map_one] at hsf ⊢; exact hsf)
  · have := congrArg φ (hr.cross i hi)
    rw [above_map, above_map]
    (have hsf := this; simp only [map_mul, map_inv, map_one] at hsf ⊢; exact hsf)

theorem cornerLab_map (x : Fin (n + 1) × Fin 4) :
    cornerLab w (r.map φ) x = φ (cornerLab w r x) := by
  obtain ⟨i, k⟩ := x
  unfold cornerLab
  rw [above_map, above_map]
  dsimp only
  split_ifs <;> fin_cases k <;> rfl

theorem dehnEl_map (x : Fin (n + 1) × Fin 4) (f : Fin 4) :
    dehnEl w (r.map φ) one x f = φ (dehnEl w r one x f) := by
  unfold dehnEl underN underS underFirst
  rw [above_map, above_map]
  split_ifs <;> simp only [map_mul, map_inv, map_one] <;> rfl

end Map

omit [Group Γ] in
/-- The labels that matter are determined by the labels of the corners. -/
theorem labels_of_cornerLab {r r' : RegionLabels n Γ} (h : cornerLab w r = cornerLab w r') :
    r.outer = r'.outer ∧ r.top = r'.top ∧ ∀ i, 0 < i → r.reg i = r'.reg i := by
  have h0 := fun k => (cornerLab_zero (w := w) r k).symm.trans
    ((congrFun h (0, k)).trans (cornerLab_zero r' k))
  refine ⟨funext fun b => ?_, funext fun b => ?_, fun i hi => ?_⟩
  · cases b
    · exact h0 1
    · exact h0 0
  · cases b
    · exact h0 2
    · exact h0 3
  · cases hl : w.letter i with
    | true =>
      exact (cornerLab_true r hi hl 3).symm.trans
        ((congrFun h (i, 3)).trans (cornerLab_true r' hi hl 3))
    | false =>
      exact (cornerLab_false r hi hl 2).symm.trans
        ((congrFun h (i, 2)).trans (cornerLab_false r' hi hl 2))

/-- The elements of the faces only depend on these labels. -/
theorem dehnEl_congr (h : w.Mixed one p) {r r' : RegionLabels n Γ}
    (h1 : r.outer = r'.outer) (h2 : r.top = r'.top) (h3 : ∀ i, 0 < i → r.reg i = r'.reg i)
    {x y : Fin (n + 1) × Fin 4} {f g : Fin 4} {σ : Fin 4 → Fin 4} (t : w.Table one p x f y g σ) :
    dehnEl w r one x f = dehnEl w r' one x f := by
  have ha : ∀ b i, r.above w b i = r'.above w b i := fun b i => by
    rcases w.before_cases b i with ⟨e, -⟩ | ⟨e, -⟩
    · rw [r.above_zero e, r'.above_zero e, h2]
    · rw [r.above_pos e, r'.above_pos e, h3 _ e]
  have hx : 0 < x.1 := by
    rcases (t.row h).1 with ⟨i, a, -, rfl⟩ | ⟨i, a, -, rfl⟩ | ⟨i, a, -, rfl⟩
    · exact h.zero_lt_one.trans a
    · exact h.zero_lt_one.trans_le a
    · exact h.zero_lt_one.trans a
  unfold dehnEl underN underS underFirst
  rw [ha, ha, h1, h2, h3 _ hx]

omit [Group Γ] in
/-- The label of the outer corner of a crossing. -/
theorem cornerLab_O (r : RegionLabels n Γ) {i : Fin (n + 1)} (h0 : 0 < i) :
    cornerLab w r (w.O i) = r.outer (w.letter i) := by
  unfold O
  cases hl : w.letter i with
  | true => exact cornerLab_true r h0 hl 0
  | false => exact cornerLab_false r h0 hl 1

/-- **Dehn's group is the fundamental group of the collapsed triangulation.** There is a flat cocycle
`c` with values in Dehn's group of the diagram, with base region the outer region beside the crossing
`1`, such that every flat cocycle `c'` in any group is the image of `c` under exactly one
homomorphism, up to a choice in each tetrahedron that is `1` at the base `S_1`. Moreover the closed
curve of `Word.cuspPath_meridian` has the element `(region below the crossing 1)⁻¹`, a meridian of the
strand between this region and the base region. -/
theorem exists_universal [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)]
    (h : w.Mixed one p) :
    ∃ c : w.FlatCocycle (w.diagram.DehnGroup (w.O one)),
      (∀ {Γ : Type*} [Group Γ] (c' : w.FlatCocycle Γ),
        ∃! φ : w.diagram.DehnGroup (w.O one) →* Γ,
          ∃ γ : Fin (n + 1) × Fin 4 → Γ, γ (w.S one) = 1 ∧ ∀ x y f g σ,
            w.Table one p x f y g σ → c'.el x f = (γ x)⁻¹ * φ (c.el x f) * γ y) ∧
      ∀ {M : Type*} [CommGroup M] (s : Fin (n + 1) × Fin 4 → Fin 3 → M) (t : Fin (n + 1)),
        w.First one t → t ≤ p →
        w.CuspPath s c.el (w.S one, 0, fa (w.letter one)) (w.S one, 0, fa (w.letter one))
          (pw (w.letter one)
            (s (w.S one) 0 * (s (w.N t) 0 * ∏ k ∈ Ioo one t, s (w.I k) 0)⁻¹))
          (PresentedGroup.of (w.S one))⁻¹ := by
  have h01 := h.zero_lt_one
  obtain ⟨r, hr, hlam⟩ := (isDehn_iff _).1
    (isDehn_of (D := w.diagram) (x₀ := w.O one))
  have ho : r.outer (w.letter one) = 1 := by
    rw [← cornerLab_O r h01, ← hlam]; exact of_base
  obtain ⟨c, hc⟩ := exists_flatCocycle h hr
  refine ⟨c, ?_, ?_⟩
  · intro Γ _ c'
    obtain ⟨⟨r', hr'⟩, huniq⟩ := FlatCocycle.existsUnique_dehn h c'
    obtain ⟨hd', ho', γ, h1, hγ⟩ := hr'
    obtain ⟨φ, hφ⟩ := exists_hom (x₀ := w.O one) (isDehn_cornerLab hd')
      ((cornerLab_O r' h01).trans ho')
    have e : cornerLab w (r.map φ) = cornerLab w r' := by
      funext x
      rw [cornerLab_map, ← hlam]; exact hφ x
    obtain ⟨e1, e2, e3⟩ := labels_of_cornerLab e
    refine ⟨φ, ⟨γ, h1, fun x y f g σ t => ?_⟩, ?_⟩
    · rw [hγ x y f g σ t, hc x y f g σ t, ← dehnEl_map, dehnEl_congr h e1 e2 e3 t]
    · rintro ψ ⟨δ, hδ1, hδ⟩
      have hψ : c'.ComesFrom one p (r.map ψ) := by
        refine ⟨dehn_map ψ hr, ?_, δ, hδ1, fun x y f g σ t => ?_⟩
        · change ψ _ = 1; rw [ho, map_one]
        · rw [hδ x y f g σ t, hc x y f g σ t, dehnEl_map]
      obtain ⟨a1, a2, a3⟩ := huniq _ _ hψ ⟨hd', ho', γ, h1, hγ⟩
      -- The two homomorphisms agree on the labels of the corners.
      have key : ∀ x, ψ (cornerLab w r x) = φ (cornerLab w r x) := by
        have b : ∀ i, 0 < i → ψ (r.reg i) = φ (r.reg i) := fun i hi =>
          (a3 i hi).trans (e3 i hi).symm
        have o : ∀ d, ψ (r.outer d) = φ (r.outer d) := fun d =>
          (congrFun a1 d).trans (congrFun e1 d).symm
        have q : ∀ d, ψ (r.top d) = φ (r.top d) := fun d =>
          (congrFun a2 d).trans (congrFun e2 d).symm
        have ab : ∀ d i, ψ (r.above w d i) = φ (r.above w d i) := fun d i => by
          rcases w.before_cases d i with ⟨e, -⟩ | ⟨e, -⟩
          · rw [r.above_zero e]; exact q d
          · rw [r.above_pos e]; exact b _ e
        rintro ⟨i, k⟩
        rcases (Fin.zero_le i).eq_or_lt with rfl | h0
        · rw [cornerLab_zero]
          fin_cases k
          · exact o _
          · exact o _
          · exact q _
          · exact q _
        · cases hl : w.letter i with
          | true =>
            rw [cornerLab_true r h0 hl]
            fin_cases k
            · exact o _
            · exact ab _ _
            · exact ab _ _
            · exact b _ h0
          | false =>
            rw [cornerLab_false r h0 hl]
            fin_cases k
            · exact ab _ _
            · exact o _
            · exact b _ h0
            · exact ab _ _
      refine PresentedGroup.ext fun x => ?_
      have := key x
      rw [← hlam] at this
      exact this
  · intro M _ s t ht htp
    have q := meridian_element h s hc ht htp
    have e : r.reg one = PresentedGroup.of (w.S one) := by
      have := congrFun hlam (w.S one)
      refine Eq.trans ?_ this.symm
      unfold S
      cases hl : w.letter one with
      | true => exact (cornerLab_true r h01 hl 3).symm
      | false => exact (cornerLab_false r h01 hl 2).symm
    rw [ho, mul_one, e] at q
    exact q

end Word

end QOU.Core.OctahedralGluing
