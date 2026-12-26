import QOU.Core.TwoBridgeSpaceGlue
import QOU.Core.SimplexGluingRelabel
import QOU.Core.RileyIdealTriangulations

/-!
# QOU.Core.FigureEightTable — the collapse of the figure-eight diagram is Thurston's gluing

`Glue.ofGluing` turns the face pairings of `QOU.Core.IdealGluingCombinatorics` into a gluing of simplices.
For the diagram `0 0 1 0` of the figure-eight knot, the collapsed triangulation has two tetrahedra, and
`Word.figureEight_table` shows that it is `RileyIdealTriangulations.figGluing`, the gluing of two
tetrahedra behind the hyperbolic structure, after exchanging the vertices `1` and `3` of both.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open QOU.Core.IdealGluingCombinatorics

/-- Face pairings as a gluing of simplices. -/
def Glue.ofGluing {n : ℕ} (G : Gluing n) : Glue (Fin n) (Fin 4) := fun t k t' σ =>
  (G.partner t k).1 = t' ∧ ∀ v, G.perm t k v = σ v

end QOU.Core.SimplexGluing

namespace QOU.Core.OctahedralGluing

open QOU.Core.SimplexGluing QOU.Core.RileyIdealTriangulations Diagram

namespace Word

theorem figureEight_mixed : figureEight.Mixed 1 2 := ⟨rfl, rfl, 2, by decide, by decide, by decide⟩

/-- The number of a corner of the figure-eight diagram in the gluing of two tetrahedra. -/
def figNumber (x : Fin 4 × Fin 4) : Fin 2 := if x = figureEight.S 1 then 0 else 1

/-- **The collapse of the figure-eight diagram is the gluing of two tetrahedra behind its hyperbolic
structure.** -/
theorem figureEight_table [∀ x a b, Decidable (figureEight.diagram.CrushedEdge cut x a b)] :
    ∃ e : {x : Fin 4 × Fin 4 // ¬ figureEight.Removed x} ≃ Fin 2,
      Glue.IsIso figureEight.tetGlue (Glue.ofGluing figGluing) e fun _ => Equiv.swap 1 3 := by
  have h := figureEight_mixed
  have hkept : ∀ x, ¬ figureEight.Removed x ↔ x = figureEight.S 1 ∨ x = figureEight.N 2 := by
    intro x
    rw [← isTet_iff h x]
    have h1 : ∀ i : Fin 4, 1 < i → i ≤ 2 → i = 2 := by decide
    have h2 : ∀ i : Fin 4, 1 ≤ i → i < 2 → i = 1 := by decide
    have h3 : ∀ i : Fin 4, 1 < i → i < 2 → False := by decide
    constructor
    · rintro (⟨i, a, b, rfl⟩ | ⟨i, a, b, rfl⟩ | ⟨i, a, b, rfl⟩)
      · rw [h1 i a b]; exact .inr rfl
      · rw [h2 i a b]; exact .inl rfl
      · exact (h3 i a b).elim
    · rintro (rfl | rfl)
      · exact .inr (.inl ⟨1, le_rfl, by decide, rfl⟩)
      · exact .inl ⟨2, by decide, le_rfl, rfl⟩
  have hS := (hkept (figureEight.S 1)).2 (.inl rfl)
  have hN := (hkept (figureEight.N 2)).2 (.inr rfl)
  let e : {x : Fin 4 × Fin 4 // ¬ figureEight.Removed x} ≃ Fin 2 :=
    { toFun := fun x => figNumber x.1
      invFun := ![⟨_, hS⟩, ⟨_, hN⟩]
      left_inv := by
        rintro ⟨x, hx⟩
        rcases (hkept x).1 hx with rfl | rfl
        · rfl
        · rfl
      right_inv := by intro i; fin_cases i <;> rfl }
  -- The eight glued faces, as functions on the vertices.
  let Q : Fin 4 × Fin 4 → Fin 4 → Fin 4 × Fin 4 → (Fin 4 → Fin 4) → Prop := fun x f y s =>
    (figGluing.partner (figNumber x) (Equiv.swap 1 3 f)).1 = figNumber y ∧
      ∀ v, figGluing.perm (figNumber x) (Equiv.swap 1 3 f) (Equiv.swap 1 3 v) = Equiv.swap 1 3 (s v)
  have t1 : figureEight.diagram.Through cut (figureEight.S 1, 2) (figureEight.N 2, 1) ![3, 0, 1, 2] :=
    (Table.row h (Table.first_inner_N (w := figureEight) (one := 1) (p := 2) (j := 2) rfl
    (by decide))).2.2.1
  have t2 : figureEight.diagram.Through cut (figureEight.S 1, 3) (figureEight.N 2, 0) ![3, 1, 2, 0] :=
    (Table.row h (Table.first_outer (w := figureEight) (one := 1) (p := 2) (t := 2)
    (by decide) (by decide) (by decide))).2.2.1
  have t3 : figureEight.diagram.Through cut (figureEight.N 2, 2) (figureEight.S 1, 0) ![1, 3, 0, 2] :=
    (Table.row h (Table.last_inner_S (w := figureEight) (one := 1) (p := 2) (i := 1) rfl
    (by decide))).2.2.1
  have t4' := (Table.row h (Table.last_outer (w := figureEight) (one := 1) (p := 2))).2.2.1
  have hturn : figureEight.turn 2 = 1 := by decide
  rw [hturn] at t4'
  have t4 : figureEight.diagram.Through cut (figureEight.N 2, 3) (figureEight.S 1, 1) ![0, 3, 2, 1] := t4'
  have sym : ∀ {x y : Fin 4 × Fin 4} {f g : Fin 4} {s : Fin 4 → Fin 4} (s' : Fin 4 → Fin 4),
      (∀ v, s (s' v) = v) → figureEight.diagram.Through cut (x, f) (y, g) s →
        figureEight.diagram.Through cut (y, g) (x, f) s' := by
    intro x y f g s s' hs ht
    obtain ⟨τ, h1, h2⟩ := ht.symm
    have : τ = s' := funext fun v => by rw [← h2 (s' v), hs v]
    rwa [← this]
  have rows : ∀ (x : {x : Fin 4 × Fin 4 // ¬ figureEight.Removed x}) (f : Fin 4),
      ∃ y : {x : Fin 4 × Fin 4 // ¬ figureEight.Removed x}, ∃ s : Fin 4 → Fin 4,
        figureEight.diagram.Through cut (x.1, f) (y.1, s f) s ∧ Q x.1 f y.1 s := by
    rintro ⟨x, hx⟩ f
    rcases (hkept x).1 hx with rfl | rfl
    · fin_cases f
      · exact ⟨⟨_, hN⟩, ![2, 0, 3, 1], sym ![2, 0, 3, 1] (by decide) t3,
          (by decide : Q (figureEight.S 1) 0 (figureEight.N 2) ![2, 0, 3, 1])⟩
      · exact ⟨⟨_, hN⟩, ![0, 3, 2, 1], sym ![0, 3, 2, 1] (by decide) t4,
          (by decide : Q (figureEight.S 1) 1 (figureEight.N 2) ![0, 3, 2, 1])⟩
      · exact ⟨⟨_, hN⟩, ![3, 0, 1, 2], t1,
          (by decide : Q (figureEight.S 1) 2 (figureEight.N 2) ![3, 0, 1, 2])⟩
      · exact ⟨⟨_, hN⟩, ![3, 1, 2, 0], t2,
          (by decide : Q (figureEight.S 1) 3 (figureEight.N 2) ![3, 1, 2, 0])⟩
    · fin_cases f
      · exact ⟨⟨_, hS⟩, ![3, 1, 2, 0], sym ![3, 1, 2, 0] (by decide) t2,
          (by decide : Q (figureEight.N 2) 0 (figureEight.S 1) ![3, 1, 2, 0])⟩
      · exact ⟨⟨_, hS⟩, ![1, 2, 3, 0], sym ![1, 2, 3, 0] (by decide) t1,
          (by decide : Q (figureEight.N 2) 1 (figureEight.S 1) ![1, 2, 3, 0])⟩
      · exact ⟨⟨_, hS⟩, ![1, 3, 0, 2], t3,
          (by decide : Q (figureEight.N 2) 2 (figureEight.S 1) ![1, 3, 0, 2])⟩
      · exact ⟨⟨_, hS⟩, ![0, 3, 2, 1], t4,
          (by decide : Q (figureEight.N 2) 3 (figureEight.S 1) ![0, 3, 2, 1])⟩
  refine ⟨e, fun x f y σ => ?_⟩
  obtain ⟨y', s, ht, hQ1, hQ2⟩ := rows x f
  constructor
  · intro hG
    obtain ⟨e1, e2⟩ := Through.unique (p := (x.1, f)) (q := (y'.1, s f)) (q' := (y.1, σ f))
      (figureEight.collapsible (by norm_num)) x.2 y'.2 y.2 ht hG
    refine ⟨hQ1.trans (congrArg figNumber (congrArg Prod.fst e1)), fun v => ?_⟩
    have := hQ2 (Equiv.swap 1 3 v)
    rw [Equiv.swap_apply_self, e2] at this
    rw [show e x = figNumber x.1 from rfl, this]
    simp only [Equiv.Perm.mul_apply, Equiv.swap_inv]
  · rintro ⟨h1, h2⟩
    have hy : y' = y := e.injective (hQ1.symm.trans h1)
    have hs : s = σ := funext fun v => (Equiv.swap (1 : Fin 4) 3).injective (by
      have := h2 (Equiv.swap 1 3 v)
      simp only [Equiv.Perm.mul_apply, Equiv.swap_inv, Equiv.swap_apply_self] at this
      exact (hQ2 v).symm.trans this)
    subst hy
    change figureEight.diagram.Through cut (x.1, f) (y'.1, σ f) σ
    rw [← hs]
    exact ht

end Word

end QOU.Core.OctahedralGluing
