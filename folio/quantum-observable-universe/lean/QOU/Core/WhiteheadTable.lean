import QOU.Core.FigureEightTable
import QOU.Core.TwoBridgeKnot
import QOU.Core.TwoThreeMove

/-!
# QOU.Core.WhiteheadTable — the diagram of the Whitehead link gives four tetrahedra

The word `0 0 1 0 0` is the standard diagram of the Whitehead link (`Word.whitehead_code`). Its collapsed triangulation has five tetrahedra, glued as in `fiveGluing`
(`Word.whitehead_table`). Three of them lie around one edge. A 2–3 move replaces these three by two, and gives `whGluing`, a gluing of four tetrahedra
(`whitehead_isMove`).

`Glue.isMove_ofGluing` reads off a 2–3 move from two tables of face pairings by a finite check.

**Why.** The flat tetrahedron is one of the three around the edge: in the complete structure the shapes of the five are `i`, `i`, `-1`, `i`, `i`, and after the move all
four are `i`.

Finite combinatorics; no ring.

-- Ref: [thurston1978] W. P. Thurston, The geometry and topology of three-manifolds, Section 3.3.
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open QOU.Core.IdealGluingCombinatorics

/-- A table of face pairings, with the last `k` tetrahedra listed apart. -/
def Glue.ofSplit {m k : ℕ} (G : Gluing (m + k)) : Glue (Fin m ⊕ Fin k) (Fin 4) := fun a f b σ =>
  Glue.ofGluing G (finSumFinEquiv a) f (finSumFinEquiv b) σ

/-- Listing the last tetrahedra apart does not change the gluing. -/
theorem Glue.isIso_ofSplit {m k : ℕ} (G : Gluing (m + k)) : Glue.IsIso (Glue.ofSplit G) (Glue.ofGluing G) finSumFinEquiv fun _ => 1 := fun t f t' σ => by
  rw [one_mul, inv_one, mul_one, Equiv.Perm.one_apply]
  rfl

instance {m : ℕ} (t : Fin m ⊕ Fin 3) (f : Fin 4) : Decidable (Glue.Outer t f) := by
  cases t <;> unfold Glue.Outer <;> infer_instance

/-- **A 2–3 move between two tables.** It is enough to compare the partner and the numbers of the vertices at each face. -/
theorem Glue.isMove_ofGluing {m : ℕ} {G : Gluing (m + 3)} {G' : Gluing (m + 2)}
    (axis : ∀ i : Fin 3, G.partner (finSumFinEquiv (.inr i)) 2 = (finSumFinEquiv (.inr (i + 1)), 3) ∧
      G.partner (finSumFinEquiv (.inr i)) 3 = (finSumFinEquiv (.inr (i + 2)), 2) ∧
      ∀ v, G.perm (finSumFinEquiv (.inr i)) 2 v = Equiv.swap 2 3 v ∧ G.perm (finSumFinEquiv (.inr i)) 3 v = Equiv.swap 2 3 v)
    (face : ∀ a : Fin 2, (G'.partner (finSumFinEquiv (.inr a)) 0).1 = finSumFinEquiv (.inr (1 - a)) ∧
      ∀ v, G'.perm (finSumFinEquiv (.inr a)) 0 v = Equiv.swap 2 3 v)
    (outer : ∀ (t : Fin m ⊕ Fin 3) (k : Fin 4), Glue.Outer t k → ∃ t' : Fin m ⊕ Fin 3, G.partner (finSumFinEquiv t) k = (finSumFinEquiv t', G.perm (finSumFinEquiv t) k k) ∧
      Glue.Outer t' (G.perm (finSumFinEquiv t) k k) ∧
      (G'.partner (finSumFinEquiv (Glue.out t k).1) ((Glue.out t k).2 k)).1 = finSumFinEquiv (Glue.out t' (G.perm (finSumFinEquiv t) k k)).1 ∧
      ∀ v, G'.perm (finSumFinEquiv (Glue.out t k).1) ((Glue.out t k).2 k) ((Glue.out t k).2 v) =
        (Glue.out t' (G.perm (finSumFinEquiv t) k k)).2 (G.perm (finSumFinEquiv t) k v))
    (onto : ∀ (s : Fin m ⊕ Fin 2) (k : Fin 4), (∃ a, s = .inr a ∧ k = 0) ∨ ∃ t l, Glue.Outer t l ∧ s = (Glue.out t l).1 ∧ k = (Glue.out t l).2 l) :
    Glue.IsMove (Glue.ofSplit G) (Glue.ofSplit G') where
  axis i := ⟨congrArg Prod.fst (axis i).1, fun v => ((axis i).2.2 v).1⟩
  face := ⟨(face 0).1, (face 0).2⟩
  left t k t' σ h := by
    obtain ⟨h1, h2⟩ := h
    by_cases ho : Glue.Outer t k
    · obtain ⟨t₁, a, b, c, d⟩ := outer t k ho
      rw [a] at h1
      obtain rfl := finSumFinEquiv.injective h1
      rw [h2] at b c d
      refine .inr ⟨ho, b, c, fun v => ?_⟩
      have := d ((Glue.out t k).2⁻¹ v)
      rw [show (Glue.out t k).2 ((Glue.out t k).2⁻¹ v) = v from Equiv.apply_symm_apply _ v, h2] at this
      exact this
    · rcases t with t | i
      · exact (ho trivial).elim
      · have hk : k = 2 ∨ k = 3 := by
          have : ∀ k : Fin 4, ¬(k = 0 ∨ k = 1) → k = 2 ∨ k = 3 := by decide
          exact this k ho
        obtain ⟨a, b, c⟩ := axis i
        rcases hk with rfl | rfl
        · rw [a] at h1
          exact .inl ⟨i, rfl, .inl ⟨rfl, (finSumFinEquiv.injective h1).symm⟩, Equiv.ext fun v => (h2 v).symm.trans (c v).1⟩
        · rw [b] at h1
          exact .inl ⟨i, rfl, .inr ⟨rfl, (finSumFinEquiv.injective h1).symm⟩, Equiv.ext fun v => (h2 v).symm.trans (c v).2⟩
  right s k s' σ h := by
    obtain ⟨h1, h2⟩ := h
    rcases onto s k with ⟨a, rfl, rfl⟩ | ⟨t, l, ho, rfl, rfl⟩
    · obtain ⟨b, c⟩ := face a
      exact .inl ⟨a, rfl, rfl, (finSumFinEquiv.injective (b.symm.trans h1)).symm, Equiv.ext fun v => (h2 v).symm.trans (c v)⟩
    · obtain ⟨t₁, a, b, c, d⟩ := outer t l ho
      generalize hm : G.perm (finSumFinEquiv t) l l = m' at a b c d
      let τ : Equiv.Perm (Fin 4) := (Glue.out t₁ m').2⁻¹ * σ * (Glue.out t l).2
      have hτ : ∀ v, G.perm (finSumFinEquiv t) l v = τ v := fun v => by
        change _ = (Glue.out t₁ m').2⁻¹ (σ ((Glue.out t l).2 v))
        rw [← h2, d]
        exact (Equiv.symm_apply_apply _ _).symm
      have hl : τ l = m' := (hτ l).symm.trans hm
      refine .inr ⟨t, l, t₁, τ, ho, hl ▸ b, ⟨congrArg Prod.fst a, hτ⟩, rfl, rfl, ?_, ?_⟩
      · rw [hl]; exact finSumFinEquiv.injective (h1.symm.trans c)
      · rw [hl]; simp only [τ]; group

end QOU.Core.SimplexGluing

namespace QOU.Core.WhiteheadComplement

open QOU.Core.IdealGluingCombinatorics QOU.Core.SimplexGluing

/-- The face pairings of the five tetrahedra from the diagram of the Whitehead link. The last three lie around one edge. -/
def fiveGluing : Gluing 5 where
  partner := ![![(2, 1), (1, 0), (4, 1), (4, 0)], ![(0, 1), (2, 0), (3, 1), (3, 0)], ![(1, 1), (0, 0), (3, 3), (4, 2)], ![(1, 3), (1, 2), (4, 3), (2, 2)], ![(0, 3), (0, 2), (2, 3), (3, 2)]]
  perm := ![![![1, 0, 2, 3], ![1, 0, 2, 3], ![3, 0, 1, 2], ![3, 1, 2, 0]],
    ![![1, 0, 2, 3], ![1, 0, 2, 3], ![0, 2, 1, 3], ![1, 2, 3, 0]],
    ![![1, 0, 2, 3], ![1, 0, 2, 3], ![0, 1, 3, 2], ![0, 1, 3, 2]],
    ![![3, 0, 1, 2], ![0, 2, 1, 3], ![0, 1, 3, 2], ![0, 1, 3, 2]],
    ![![3, 1, 2, 0], ![1, 2, 3, 0], ![0, 1, 3, 2], ![0, 1, 3, 2]]]

/-- **The face pairings of the four tetrahedra of the Whitehead link.** -/
def whGluing : Gluing 4 where
  partner := ![![(2, 1), (1, 0), (2, 3), (3, 2)], ![(0, 1), (3, 1), (2, 2), (3, 3)], ![(3, 0), (0, 0), (1, 2), (0, 2)], ![(2, 0), (1, 1), (0, 3), (1, 3)]]
  perm := ![![![1, 0, 2, 3], ![1, 0, 2, 3], ![2, 0, 3, 1], ![3, 0, 1, 2]],
    ![![1, 0, 2, 3], ![0, 1, 3, 2], ![0, 3, 2, 1], ![0, 2, 1, 3]],
    ![![0, 1, 3, 2], ![1, 0, 2, 3], ![0, 3, 2, 1], ![1, 3, 0, 2]],
    ![![0, 1, 3, 2], ![0, 1, 3, 2], ![1, 2, 3, 0], ![0, 2, 1, 3]]]

theorem whGluing_wellFormed : whGluing.WellFormed := by decide

/-- **A 2–3 move takes the five tetrahedra to the four.** -/
theorem whitehead_isMove : Glue.IsMove (Glue.ofSplit (m := 2) (k := 3) fiveGluing) (Glue.ofSplit (m := 2) (k := 2) whGluing) :=
  Glue.isMove_ofGluing (by decide) (by decide) (by decide) (by decide)

end QOU.Core.WhiteheadComplement

namespace QOU.Core.OctahedralGluing

open QOU.Core.SimplexGluing QOU.Core.WhiteheadComplement Diagram

namespace Word

/-- The word of the Whitehead link. -/
def whitehead : Word 4 := ⟨![false, false, true, false, false], rfl, ⟨2, rfl⟩⟩

theorem whitehead_mixed : whitehead.Mixed 1 3 := ⟨rfl, rfl, 2, by decide, by decide, by decide⟩

/-- The planar-diagram code of the standard diagram of the Whitehead link. -/
def whiteheadCode (i : Fin 5) : Fin 4 → ℕ := ![![6, 1, 7, 2], ![10, 7, 5, 8], ![4, 5, 1, 6], ![2, 10, 3, 9], ![8, 4, 9, 3]] i

/-- The half-edge of the diagram of the word for the place `k` at the crossing `i` of the code. -/
def whiteheadPlace (x : Fin 5 × Fin 4) : Fin 5 × Fin 4 := (![0, 2, 1, 4, 3] x.1, ![2, 0, 2, 2, 0] x.1 + x.2)

/-- **The diagram of the word `0 0 1 0 0` is the standard diagram of the Whitehead link**: two half-edges are joined exactly when they have the same label. -/
theorem whitehead_code (x y : Fin 5 × Fin 4) :
    whitehead.diagram.opp (whiteheadPlace x) = whiteheadPlace y ↔ x ≠ y ∧ whiteheadCode x.1 x.2 = whiteheadCode y.1 y.2 := by
  revert x y
  decide

theorem whiteheadPlace_bijective : Function.Bijective whiteheadPlace := by
  decide +kernel

/-- The number of a corner of the diagram in the gluing of five tetrahedra. -/
def whNumber (x : Fin 5 × Fin 4) : Fin 5 :=
  if x = whitehead.S 1 then 0 else if x = whitehead.N 3 then 1 else if x = whitehead.I 2 then 2 else if x = whitehead.S 2 then 3 else 4

/-- **The collapse of the diagram of the Whitehead link is the gluing of five tetrahedra.** -/
theorem whitehead_table [∀ x a b, Decidable (whitehead.diagram.CrushedEdge cut x a b)] :
    ∃ e : {x : Fin 5 × Fin 4 // ¬ whitehead.Removed x} ≃ Fin 5, Glue.IsIso whitehead.tetGlue (Glue.ofGluing fiveGluing) e fun _ => 1 := by
  have h := whitehead_mixed
  have hkept : ∀ x, ¬ whitehead.Removed x ↔ x = whitehead.S 1 ∨ x = whitehead.N 3 ∨ x = whitehead.I 2 ∨ x = whitehead.S 2 ∨ x = whitehead.N 2 := by
    intro x
    rw [← isTet_iff h x]
    have h1 : ∀ i : Fin 5, 1 < i → i ≤ 3 → i = 2 ∨ i = 3 := by decide
    have h2 : ∀ i : Fin 5, 1 ≤ i → i < 3 → i = 1 ∨ i = 2 := by decide
    have h3 : ∀ i : Fin 5, 1 < i → i < 3 → i = 2 := by decide
    constructor
    · rintro (⟨i, a, b, rfl⟩ | ⟨i, a, b, rfl⟩ | ⟨i, a, b, rfl⟩)
      · rcases h1 i a b with rfl | rfl
        · exact .inr (.inr (.inr (.inr rfl)))
        · exact .inr (.inl rfl)
      · rcases h2 i a b with rfl | rfl
        · exact .inl rfl
        · exact .inr (.inr (.inr (.inl rfl)))
      · rw [h3 i a b]; exact .inr (.inr (.inl rfl))
    · rintro (rfl | rfl | rfl | rfl | rfl)
      · exact .inr (.inl ⟨1, le_rfl, by decide, rfl⟩)
      · exact .inl ⟨3, by decide, le_rfl, rfl⟩
      · exact .inr (.inr ⟨2, by decide, by decide, rfl⟩)
      · exact .inr (.inl ⟨2, by decide, by decide, rfl⟩)
      · exact .inl ⟨2, by decide, by decide, rfl⟩
  have k0 := (hkept (whitehead.S 1)).2 (.inl rfl)
  have k1 := (hkept (whitehead.N 3)).2 (.inr (.inl rfl))
  have k2 := (hkept (whitehead.I 2)).2 (.inr (.inr (.inl rfl)))
  have k3 := (hkept (whitehead.S 2)).2 (.inr (.inr (.inr (.inl rfl))))
  have k4 := (hkept (whitehead.N 2)).2 (.inr (.inr (.inr (.inr rfl))))
  let e : {x : Fin 5 × Fin 4 // ¬ whitehead.Removed x} ≃ Fin 5 :=
    { toFun := fun x => whNumber x.1
      invFun := ![⟨_, k0⟩, ⟨_, k1⟩, ⟨_, k2⟩, ⟨_, k3⟩, ⟨_, k4⟩]
      left_inv := by
        rintro ⟨x, hx⟩
        rcases (hkept x).1 hx with rfl | rfl | rfl | rfl | rfl <;> rfl
      right_inv := by intro i; fin_cases i <;> rfl }
  -- The glued faces, as functions on the vertices.
  let Q : Fin 5 × Fin 4 → Fin 4 → Fin 5 × Fin 4 → (Fin 4 → Fin 4) → Prop := fun x f y s =>
    (fiveGluing.partner (whNumber x) f).1 = whNumber y ∧ ∀ v, fiveGluing.perm (whNumber x) f v = s v
  have t0 : whitehead.diagram.Through cut (whitehead.N 2, 2) (whitehead.I 2, 3) ![0, 1, 3, 2] :=
    (Table.row h (Table.north_inner (w := whitehead) (one := 1) (p := 3) (i := 2) (by decide) (by decide))).2.2.1
  have t1 : whitehead.diagram.Through cut (whitehead.S 2, 3) (whitehead.I 2, 2) ![0, 1, 3, 2] :=
    (Table.row h (Table.south_inner (w := whitehead) (one := 1) (p := 3) (i := 2) (by decide) (by decide))).2.2.1
  have t2 : whitehead.diagram.Through cut (whitehead.N 2, 3) (whitehead.S 2, 2) ![0, 1, 3, 2] :=
    (Table.row h (Table.north_south (w := whitehead) (one := 1) (p := 3) (i := 2) (by decide) (by decide))).2.2.1
  have t3 : whitehead.diagram.Through cut (whitehead.S 1, 0) (whitehead.I 2, 1) ![1, 0, 2, 3] :=
    (Table.row h (Table.middle_SI (w := whitehead) (one := 1) (p := 3) (i := 1) (j := 2) rfl (by decide) (by decide) (by decide))).2.2.1
  have t4 : whitehead.diagram.Through cut (whitehead.I 2, 0) (whitehead.N 3, 1) ![1, 0, 2, 3] :=
    (Table.row h (Table.middle_IN (w := whitehead) (one := 1) (p := 3) (i := 2) (j := 3) rfl (by decide) (by decide) (by decide))).2.2.1
  have t5 : whitehead.diagram.Through cut (whitehead.S 1, 1) (whitehead.N 3, 0) ![1, 0, 2, 3] :=
    (Table.row h (Table.outer (w := whitehead) (one := 1) (p := 3) (i := 1) (j := 3) (by unfold Word.Next; decide) (by decide) (by decide))).2.2.1
  have t6 : whitehead.diagram.Through cut (whitehead.S 1, 2) (whitehead.N 2, 1) ![3, 0, 1, 2] :=
    (Table.row h (Table.first_inner_N (w := whitehead) (one := 1) (p := 3) (j := 2) rfl (by decide))).2.2.1
  have t7 : whitehead.diagram.Through cut (whitehead.N 3, 3) (whitehead.S 2, 0) ![1, 2, 3, 0] :=
    (Table.row h (Table.last_inner_S (w := whitehead) (one := 1) (p := 3) (i := 2) rfl (by decide))).2.2.1
  have t8 : whitehead.diagram.Through cut (whitehead.S 1, 3) (whitehead.N 2, 0) ![3, 1, 2, 0] :=
    (Table.row h (Table.first_outer (w := whitehead) (one := 1) (p := 3) (t := 2) (by decide) (by decide) (by decide))).2.2.1
  have t9' := (Table.row h (Table.last_outer (w := whitehead) (one := 1) (p := 3))).2.2.1
  rw [show whitehead.turn 3 = 2 by decide] at t9'
  have t9 : whitehead.diagram.Through cut (whitehead.N 3, 2) (whitehead.S 2, 1) ![0, 2, 1, 3] := t9'
  have sym : ∀ {x y : Fin 5 × Fin 4} {f g : Fin 4} {s : Fin 4 → Fin 4} (s' : Fin 4 → Fin 4),
      (∀ v, s (s' v) = v) → whitehead.diagram.Through cut (x, f) (y, g) s → whitehead.diagram.Through cut (y, g) (x, f) s' := by
    intro x y f g s s' hs ht
    obtain ⟨τ, h1, h2⟩ := ht.symm
    have : τ = s' := funext fun v => by rw [← h2 (s' v), hs v]
    rwa [← this]
  have rows : ∀ (x : {x : Fin 5 × Fin 4 // ¬ whitehead.Removed x}) (f : Fin 4),
      ∃ y : {x : Fin 5 × Fin 4 // ¬ whitehead.Removed x}, ∃ s : Fin 4 → Fin 4,
        whitehead.diagram.Through cut (x.1, f) (y.1, s f) s ∧ Q x.1 f y.1 s := by
    rintro ⟨x, hx⟩ f
    rcases (hkept x).1 hx with rfl | rfl | rfl | rfl | rfl
    · fin_cases f
      · exact ⟨⟨_, k2⟩, ![1, 0, 2, 3], t3,
          (by decide : Q (whitehead.S 1) 0 (whitehead.I 2) ![1, 0, 2, 3])⟩
      · exact ⟨⟨_, k1⟩, ![1, 0, 2, 3], t5,
          (by decide : Q (whitehead.S 1) 1 (whitehead.N 3) ![1, 0, 2, 3])⟩
      · exact ⟨⟨_, k4⟩, ![3, 0, 1, 2], t6,
          (by decide : Q (whitehead.S 1) 2 (whitehead.N 2) ![3, 0, 1, 2])⟩
      · exact ⟨⟨_, k4⟩, ![3, 1, 2, 0], t8,
          (by decide : Q (whitehead.S 1) 3 (whitehead.N 2) ![3, 1, 2, 0])⟩
    · fin_cases f
      · exact ⟨⟨_, k0⟩, ![1, 0, 2, 3], sym ![1, 0, 2, 3] (by decide) t5,
          (by decide : Q (whitehead.N 3) 0 (whitehead.S 1) ![1, 0, 2, 3])⟩
      · exact ⟨⟨_, k2⟩, ![1, 0, 2, 3], sym ![1, 0, 2, 3] (by decide) t4,
          (by decide : Q (whitehead.N 3) 1 (whitehead.I 2) ![1, 0, 2, 3])⟩
      · exact ⟨⟨_, k3⟩, ![0, 2, 1, 3], t9,
          (by decide : Q (whitehead.N 3) 2 (whitehead.S 2) ![0, 2, 1, 3])⟩
      · exact ⟨⟨_, k3⟩, ![1, 2, 3, 0], t7,
          (by decide : Q (whitehead.N 3) 3 (whitehead.S 2) ![1, 2, 3, 0])⟩
    · fin_cases f
      · exact ⟨⟨_, k1⟩, ![1, 0, 2, 3], t4,
          (by decide : Q (whitehead.I 2) 0 (whitehead.N 3) ![1, 0, 2, 3])⟩
      · exact ⟨⟨_, k0⟩, ![1, 0, 2, 3], sym ![1, 0, 2, 3] (by decide) t3,
          (by decide : Q (whitehead.I 2) 1 (whitehead.S 1) ![1, 0, 2, 3])⟩
      · exact ⟨⟨_, k3⟩, ![0, 1, 3, 2], sym ![0, 1, 3, 2] (by decide) t1,
          (by decide : Q (whitehead.I 2) 2 (whitehead.S 2) ![0, 1, 3, 2])⟩
      · exact ⟨⟨_, k4⟩, ![0, 1, 3, 2], sym ![0, 1, 3, 2] (by decide) t0,
          (by decide : Q (whitehead.I 2) 3 (whitehead.N 2) ![0, 1, 3, 2])⟩
    · fin_cases f
      · exact ⟨⟨_, k1⟩, ![3, 0, 1, 2], sym ![3, 0, 1, 2] (by decide) t7,
          (by decide : Q (whitehead.S 2) 0 (whitehead.N 3) ![3, 0, 1, 2])⟩
      · exact ⟨⟨_, k1⟩, ![0, 2, 1, 3], sym ![0, 2, 1, 3] (by decide) t9,
          (by decide : Q (whitehead.S 2) 1 (whitehead.N 3) ![0, 2, 1, 3])⟩
      · exact ⟨⟨_, k4⟩, ![0, 1, 3, 2], sym ![0, 1, 3, 2] (by decide) t2,
          (by decide : Q (whitehead.S 2) 2 (whitehead.N 2) ![0, 1, 3, 2])⟩
      · exact ⟨⟨_, k2⟩, ![0, 1, 3, 2], t1,
          (by decide : Q (whitehead.S 2) 3 (whitehead.I 2) ![0, 1, 3, 2])⟩
    · fin_cases f
      · exact ⟨⟨_, k0⟩, ![3, 1, 2, 0], sym ![3, 1, 2, 0] (by decide) t8,
          (by decide : Q (whitehead.N 2) 0 (whitehead.S 1) ![3, 1, 2, 0])⟩
      · exact ⟨⟨_, k0⟩, ![1, 2, 3, 0], sym ![1, 2, 3, 0] (by decide) t6,
          (by decide : Q (whitehead.N 2) 1 (whitehead.S 1) ![1, 2, 3, 0])⟩
      · exact ⟨⟨_, k2⟩, ![0, 1, 3, 2], t0,
          (by decide : Q (whitehead.N 2) 2 (whitehead.I 2) ![0, 1, 3, 2])⟩
      · exact ⟨⟨_, k3⟩, ![0, 1, 3, 2], t2,
          (by decide : Q (whitehead.N 2) 3 (whitehead.S 2) ![0, 1, 3, 2])⟩
  refine ⟨e, fun x f y σ => ?_⟩
  obtain ⟨y', s, ht, hQ1, hQ2⟩ := rows x f
  rw [one_mul, inv_one, mul_one, Equiv.Perm.one_apply]
  constructor
  · intro hG
    obtain ⟨e1, e2⟩ := Through.unique (p := (x.1, f)) (q := (y'.1, s f)) (q' := (y.1, σ f))
      (whitehead.collapsible (by norm_num)) x.2 y'.2 y.2 ht hG
    exact ⟨hQ1.trans (congrArg whNumber (congrArg Prod.fst e1)), fun v => (hQ2 v).trans (congrFun e2 v)⟩
  · rintro ⟨h1, h2⟩
    have hy : y' = y := e.injective (hQ1.symm.trans h1)
    have hs : s = σ := funext fun v => (hQ2 v).symm.trans (h2 v)
    subst hy
    change whitehead.diagram.Through cut (x.1, f) (y'.1, σ f) σ
    rw [← hs]
    exact ht

end Word

end QOU.Core.OctahedralGluing
