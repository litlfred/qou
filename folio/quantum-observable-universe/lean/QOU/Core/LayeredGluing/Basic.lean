import Mathlib.GroupTheory.Perm.Fin
import QOU.Core.AngledGluingCount
import QOU.Core.AngledGluingProduct

/-!
# The layered triangulation of a cyclic word, for the sphere with four punctures

An ideal triangulation of the sphere with four punctures whose edges have the slopes `a`, `b` and `a + b` has two edges of each slope. A letter
flips the two edges of the slope `a + b` to the slope `b - a`, and each flip is an ideal tetrahedron. So a letter is a layer of two
tetrahedra. The letter `false` goes on with the slopes `(a - b, b)` and the letter `true` with `(a, b - a)`. The tetrahedron `c` of a
layer is the parallelogram at the point `p = (c, 0)`, with the vertices `p`, `p + a + b`, `p + b`, `p + a` in this order. Its faces `0` and
`1` are above, and `2` and `3` are below.

`layered σ w` stacks the layers `i` with the letters `w i`; the layer `σ i` lies on the layer `i`. For a cycle `σ` this is the
Floyd–Hatcher triangulation of a bundle over the circle. The table `cross` holds the pairings of the faces between two layers.

**Results.** `layered_wellFormed`, `layered_connected`, and `onDifferentEdges_topEdge`: the `2 m` edges that are created by the flips are
different. For the last one, `Creates j c i s` says that the edge `s` of the layer `i` was created by the tetrahedron `c` of the layer `j`. This
relation does not change along the cycle of an edge.

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, §3 (the layered triangulation) and the appendix by D. Futer (the sphere with four punctures).
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

/-- Is a face of a tetrahedron above? -/
def isTop (k : Fin 4) : Bool := decide (k.1 < 2)

/-- **The pairings between two layers**: for the letter of the lower layer, the tetrahedron and the face, the tetrahedron on the other side
and the map of the vertices. -/
def cross : Bool → Fin 2 → Fin 4 → Fin 2 × (Fin 4 → Fin 4)
  | false => ![![(1, ![3, 0, 1, 2]), (0, ![0, 3, 2, 1]), (1, ![3, 0, 1, 2]), (0, ![0, 3, 2, 1])],
      ![(1, ![2, 1, 0, 3]), (0, ![1, 2, 3, 0]), (1, ![2, 1, 0, 3]), (0, ![1, 2, 3, 0])]]
  | true => ![![(1, ![3, 1, 2, 0]), (0, ![0, 2, 1, 3]), (0, ![0, 2, 1, 3]), (1, ![3, 1, 2, 0])],
      ![(0, ![3, 1, 2, 0]), (1, ![0, 2, 1, 3]), (1, ![0, 2, 1, 3]), (0, ![3, 1, 2, 0])]]

variable {m : ℕ} (σ : Equiv.Perm (Fin m)) (w : Fin m → Bool)

/-- The number of the tetrahedron `c` of the layer `i`. -/
def cell (i : Fin m) (c : Fin 2) : Fin (m * 2) := finProdFinEquiv (i, c)

theorem exists_cell (t : Fin (m * 2)) : ∃ i c, cell i c = t := ⟨_, _, finProdFinEquiv.apply_symm_apply t⟩

theorem cell_inj {i i' : Fin m} {c c' : Fin 2} : cell i c = cell i' c' ↔ i = i' ∧ c = c' := by
  rw [cell, cell, finProdFinEquiv.injective.eq_iff, Prod.mk.injEq]

/-- The layer on the other side of a face. -/
def beyond (i : Fin m) (k : Fin 4) : Fin m := bif isTop k then σ i else σ.symm i

/-- The letter between a layer and the layer on the other side of a face. -/
def letter (i : Fin m) (k : Fin 4) : Bool := bif isTop k then w i else w (σ.symm i)

/-- **The layered triangulation.** -/
def layered : Gluing (m * 2) where
  partner t k := let x := finProdFinEquiv.symm t
    (cell (beyond σ x.1 k) (cross (letter σ w x.1 k) x.2 k).1, (cross (letter σ w x.1 k) x.2 k).2 k)
  perm t k := let x := finProdFinEquiv.symm t
    (cross (letter σ w x.1 k) x.2 k).2

variable {σ w}

theorem partner_cell (i : Fin m) (c : Fin 2) (k : Fin 4) : (layered σ w).partner (cell i c) k =
    (cell (beyond σ i k) (cross (letter σ w i k) c k).1, (cross (letter σ w i k) c k).2 k) := by
  simp only [layered, cell, Equiv.symm_apply_apply]

theorem perm_cell (i : Fin m) (c : Fin 2) (k : Fin 4) :
    (layered σ w).perm (cell i c) k = (cross (letter σ w i k) c k).2 := by
  simp only [layered, cell, Equiv.symm_apply_apply]

theorem next_cell (i : Fin m) (c : Fin 2) (k l : Fin 4) : (layered σ w).next (cell i c, k, l) =
    (cell (beyond σ i k) (cross (letter σ w i k) c k).1, (cross (letter σ w i k) c k).2 l, (cross (letter σ w i k) c k).2 k) := by
  simp only [Gluing.next, partner_cell, perm_cell]

/-- A face above is glued to a face below. -/
theorem isTop_cross : ∀ (L : Bool) (c : Fin 2) (k : Fin 4), isTop ((cross L c k).2 k) = !isTop k := by decide

theorem beyond_beyond {i : Fin m} {k k' : Fin 4} (h : isTop k' = !isTop k) : beyond σ (beyond σ i k) k' = i := by
  unfold beyond; rw [h]
  cases isTop k <;> simp

theorem letter_beyond {i : Fin m} {k k' : Fin 4} (h : isTop k' = !isTop k) : letter σ w (beyond σ i k) k' = letter σ w i k := by
  unfold beyond letter; rw [h]
  cases isTop k <;> simp

theorem layered_wellFormed : (layered σ w).WellFormed := by
  have h1 : ∀ (L : Bool) (c : Fin 2) (k : Fin 4), (cross L (cross L c k).1 ((cross L c k).2 k)).1 = c ∧
      (cross L (cross L c k).1 ((cross L c k).2 k)).2 ((cross L c k).2 k) = k := by decide
  have h2 : ∀ (L : Bool) (c : Fin 2) (k x : Fin 4), (cross L (cross L c k).1 ((cross L c k).2 k)).2 ((cross L c k).2 x) = x := by decide
  have h3 : ∀ (L : Bool) (c : Fin 2) (k : Fin 4), inversions (cross L c k).2 % 2 = 1 := by decide
  refine ⟨fun t k h => ?_, fun t k => ?_, fun t k => ?_, fun t k x => ?_, fun t k => ?_⟩ <;>
    obtain ⟨i, c, rfl⟩ := exists_cell t
  · rw [partner_cell] at h
    have h := (isTop_cross (letter σ w i k) c k).symm.trans (congrArg isTop (congrArg Prod.snd h))
    revert h; cases isTop k <;> decide
  · have ht := isTop_cross (letter σ w i k) c k
    rw [partner_cell, partner_cell, beyond_beyond ht, letter_beyond ht, (h1 _ c k).1, (h1 _ c k).2]
  · rw [perm_cell, partner_cell]
  · have ht := isTop_cross (letter σ w i k) c k
    rw [perm_cell, partner_cell, perm_cell, letter_beyond ht]
    exact h2 _ c k x
  · rw [perm_cell]; exact h3 _ c k

/-! ### The edges -/

/-- The three slopes of the edges in the triangulation below a layer. -/
inductive Slope | a | b | d
  deriving DecidableEq

/-- `Creates σ w j c i s x`: the edge number `x` of the slope `s` below the layer `i` was created by the tetrahedron `c` of the layer `j`. -/
inductive Creates (σ : Equiv.Perm (Fin m)) (w : Fin m → Bool) (j : Fin m) (c : Fin 2) : Fin m → Slope → Fin 2 → Prop
  | flipA {i : Fin m} {x : Fin 2} (h : w j = false) (hi : i = σ j) (hx : x = 1 - c) : Creates σ w j c i .a x
  | flipB {i : Fin m} {x : Fin 2} (h : w j = true) (hi : i = σ j) (hx : x = 1 - c) : Creates σ w j c i .b x
  | keepB {i i' : Fin m} {x : Fin 2} (h : w i = false) (hi : i' = σ i) (h' : Creates σ w j c i .b x) : Creates σ w j c i' .b x
  | keepA {i i' : Fin m} {x : Fin 2} (h : w i = true) (hi : i' = σ i) (h' : Creates σ w j c i .a x) : Creates σ w j c i' .a x
  | oldA {i i' : Fin m} {x : Fin 2} (h : w i = false) (hi : i' = σ i) (h' : Creates σ w j c i .a x) : Creates σ w j c i' .d x
  | oldB {i i' : Fin m} {x : Fin 2} (h : w i = true) (hi : i' = σ i) (h' : Creates σ w j c i .b x) : Creates σ w j c i' .d x

section Creates

variable {j : Fin m} {c : Fin 2} {i : Fin m} {x : Fin 2}

theorem creates_a_false (h : w i = false) : Creates σ w j c (σ i) .a x ↔ i = j ∧ x = 1 - c := by
  constructor
  · rintro (⟨-, hi, hx⟩ | _ | _ | ⟨h', hi, -⟩)
    · exact ⟨σ.injective hi, hx⟩
    · rw [← σ.injective hi, h] at h'; cases h'
  · rintro ⟨rfl, hx⟩; exact .flipA h rfl hx

theorem creates_a_true (h : w i = true) : Creates σ w j c (σ i) .a x ↔ Creates σ w j c i .a x := by
  constructor
  · rintro (⟨h', hi, -⟩ | _ | _ | ⟨-, hi, h'⟩)
    · rw [← σ.injective hi, h] at h'; cases h'
    · exact σ.injective hi ▸ h'
  · exact .keepA h rfl

theorem creates_b_true (h : w i = true) : Creates σ w j c (σ i) .b x ↔ i = j ∧ x = 1 - c := by
  constructor
  · rintro (_ | ⟨-, hi, hx⟩ | ⟨h', hi, -⟩)
    · exact ⟨σ.injective hi, hx⟩
    · rw [← σ.injective hi, h] at h'; cases h'
  · rintro ⟨rfl, hx⟩; exact .flipB h rfl hx

theorem creates_b_false (h : w i = false) : Creates σ w j c (σ i) .b x ↔ Creates σ w j c i .b x := by
  constructor
  · rintro (_ | ⟨h', hi, -⟩ | ⟨-, hi, h'⟩)
    · rw [← σ.injective hi, h] at h'; cases h'
    · exact σ.injective hi ▸ h'
  · exact .keepB h rfl

theorem creates_d_false (h : w i = false) : Creates σ w j c (σ i) .d x ↔ Creates σ w j c i .a x := by
  constructor
  · rintro (_ | _ | _ | _ | ⟨-, hi, h'⟩ | ⟨h', hi, -⟩)
    · exact σ.injective hi ▸ h'
    · rw [← σ.injective hi, h] at h'; cases h'
  · exact .oldA h rfl

theorem creates_d_true (h : w i = true) : Creates σ w j c (σ i) .d x ↔ Creates σ w j c i .b x := by
  constructor
  · rintro (_ | _ | _ | _ | ⟨h', hi, -⟩ | ⟨-, hi, h'⟩)
    · rw [← σ.injective hi, h] at h'; cases h'
    · exact σ.injective hi ▸ h'
  · exact .oldB h rfl

end Creates

/-- The edge of a tetrahedron on two faces: its slope and its number, or its tetrahedron for the edge at the top. -/
def edgeOf (c : Fin 2) : Fin 4 → Fin 4 → Option (Slope × Fin 2) :=
  ![![none, none, some (.b, 1 - c), some (.a, 1)], ![none, none, some (.a, 0), some (.b, c)],
    ![some (.b, 1 - c), some (.a, 0), none, some (.d, c)], ![some (.a, 1), some (.b, c), some (.d, c), none]]

/-- Was the edge of a flag created by the tetrahedron `c` of the layer `j`? -/
def Made (σ : Equiv.Perm (Fin m)) (w : Fin m → Bool) (j : Fin m) (c : Fin 2) (i : Fin m) (c' : Fin 2) (k l : Fin 4) : Prop :=
  match edgeOf c' k l with
  | none => i = j ∧ c' = c
  | some s => Creates σ w j c i s.1 s.2

/-- Going up through a face does not change the edge. -/
theorem made_up (j : Fin m) (c : Fin 2) (i : Fin m) (c' : Fin 2) {k l : Fin 4} (hk : isTop k = true) (hkl : k ≠ l) :
    Made σ w j c (σ i) (cross (w i) c' k).1 ((cross (w i) c' k).2 l) ((cross (w i) c' k).2 k) ↔ Made σ w j c i c' k l := by
  cases h : w i <;> fin_cases c' <;> fin_cases k <;>
    first
    | exact absurd hk (by decide)
    | skip
  all_goals
    fin_cases l <;>
      first
      | exact absurd rfl hkl
      | exact creates_b_false h
      | exact creates_d_false h
      | exact creates_a_true h
      | exact creates_d_true h
      | exact (creates_a_false h).trans (and_congr_right fun _ => by revert c; decide)
      | exact (creates_b_true h).trans (and_congr_right fun _ => by revert c; decide)

theorem made_flip (j : Fin m) (c : Fin 2) (i : Fin m) (c' : Fin 2) (k l : Fin 4) : Made σ w j c i c' l k ↔ Made σ w j c i c' k l := by
  have : ∀ (c' : Fin 2) (k l : Fin 4), edgeOf c' l k = edgeOf c' k l := by decide
  rw [Made, Made, this]

/-- The relation `Made` for flags. -/
def MadeFlag (σ : Equiv.Perm (Fin m)) (w : Fin m → Bool) (j : Fin m) (c : Fin 2) (φ : Flag (m * 2)) : Prop :=
  Made σ w j c (finProdFinEquiv.symm φ.1).1 (finProdFinEquiv.symm φ.1).2 φ.2.1 φ.2.2

theorem madeFlag_cell (j : Fin m) (c : Fin 2) (i : Fin m) (c' : Fin 2) (k l : Fin 4) :
    MadeFlag σ w j c (cell i c', k, l) ↔ Made σ w j c i c' k l := by
  rw [MadeFlag, cell, Equiv.symm_apply_apply]

/-- **The tetrahedron that created an edge** does not change along the cycle of the edge. -/
theorem madeFlag_next (j : Fin m) (c : Fin 2) {φ : Flag (m * 2)} (hφ : φ.2.1 ≠ φ.2.2) :
    MadeFlag σ w j c ((layered σ w).next φ) ↔ MadeFlag σ w j c φ := by
  have up : ∀ i c' k l, isTop k = true → k ≠ l →
      (MadeFlag σ w j c ((layered σ w).next (cell i c', k, l)) ↔ MadeFlag σ w j c (cell i c', k, l)) := fun i c' k l hk hkl => by
    rw [next_cell, madeFlag_cell, madeFlag_cell]
    simp only [beyond, letter, hk, cond_true]
    exact made_up j c i c' hk hkl
  have hf : ∀ ψ : Flag (m * 2), MadeFlag σ w j c (flip ψ) ↔ MadeFlag σ w j c ψ := fun ψ => made_flip _ _ _ _ _ _
  obtain ⟨t, k, l⟩ := φ
  obtain ⟨i, c', rfl⟩ := exists_cell t
  cases hk : isTop k
  · -- go back up from the layer below
    have h := next_flip_next (layered_wellFormed (σ := σ) (w := w)) (cell i c', k, l)
    have hn := next_cell (σ := σ) (w := w) i c' k l
    rw [← hf, ← hf (cell i c', k, l), ← h, hn]
    refine (up _ _ _ _ ?_ ?_).symm
    · rw [isTop_cross, hk]; rfl
    · have : ∀ (L : Bool) (c : Fin 2) (k l : Fin 4), k ≠ l → (cross L c k).2 k ≠ (cross L c k).2 l := by decide
      exact this _ _ _ _ hφ
  · exact up i c' k l hk hφ

/-- The edge at the top of a tetrahedron. -/
def topEdge (t : Fin (m * 2)) : Flag (m * 2) := (t, 0, 1)

/-- **The edges at the top of the tetrahedra are different.** -/
theorem onDifferentEdges_topEdge : OnDifferentEdges (layered σ w) topEdge := by
  intro s t hst
  obtain ⟨j, c, rfl⟩ := exists_cell s
  obtain ⟨i, c', rfl⟩ := exists_cell t
  have key : ∀ n, ((layered σ w).next^[n] (topEdge (cell j c))).2.1 ≠ ((layered σ w).next^[n] (topEdge (cell j c))).2.2 ∧
      MadeFlag σ w j c ((layered σ w).next^[n] (topEdge (cell j c))) := by
    intro n
    induction n with
    | zero => exact ⟨show (0 : Fin 4) ≠ 1 by decide, (madeFlag_cell j c j c 0 1).2 (by fin_cases c <;> exact ⟨rfl, rfl⟩)⟩
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      refine ⟨?_, (madeFlag_next j c ih.1).2 ih.2⟩
      generalize (layered σ w).next^[n] (topEdge (cell j c)) = φ at ih
      obtain ⟨t, k, l⟩ := φ
      obtain ⟨i, c', rfl⟩ := exists_cell t
      rw [next_cell]
      have : ∀ (L : Bool) (c : Fin 2) (k l : Fin 4), k ≠ l → (cross L c k).2 l ≠ (cross L c k).2 k := by decide
      exact this _ _ _ _ ih.1
  have hne : ¬ (i = j ∧ c' = c) := fun h => hst (cell_inj.2 ⟨h.1.symm, h.2.symm⟩)
  constructor <;> intro h <;> obtain ⟨n, hn⟩ := (mem_cycleFlags layered_wellFormed).1 h <;> have h := (key n).2 <;> rw [hn] at h
  · exact hne (by have := (madeFlag_cell j c i c' 0 1).1 h; fin_cases c' <;> exact this)
  · exact hne (by have := (madeFlag_cell j c i c' 1 0).1 h; fin_cases c' <;> exact this)

/-- If the layers are connected, then the tetrahedra are connected. -/
theorem layered_connected (hσ : ∀ i j : Fin m, Relation.ReflTransGen (fun a b => σ a = b) i j) (s t : Fin (m * 2)) :
    Relation.ReflTransGen (fun a b => ∃ k, ((layered σ w).partner a k).1 = b) s t := by
  have up : ∀ i c c', ∃ k, ((layered σ w).partner (cell i c) k).1 = cell (σ i) c' := fun i c c' => by
    have : ∀ (L : Bool) (c c' : Fin 2), ∃ k, isTop k = true ∧ (cross L c k).1 = c' := by decide
    obtain ⟨k, hk, h⟩ := this (w i) c c'
    refine ⟨k, ?_⟩
    rw [partner_cell]
    simp only [beyond, letter, hk, cond_true, h]
  obtain ⟨i, c, rfl⟩ := exists_cell s
  obtain ⟨j, c', rfl⟩ := exists_cell t
  have h1 : ∀ i' c, Relation.ReflTransGen (fun a b => σ a = b) i' (σ.symm j) →
      Relation.ReflTransGen (fun a b => ∃ k, ((layered σ w).partner a k).1 = b) (cell i' c) (cell j c') := by
    intro i' c h
    induction h using Relation.ReflTransGen.head_induction_on generalizing c with
    | refl =>
      have h := up (σ.symm j) c c'
      rw [σ.apply_symm_apply] at h
      exact .single h
    | head h _ ih => exact .head (up _ c 0) (h ▸ ih 0)
  exact h1 i c (hσ _ _)

end QOU.Core.LayeredGluing
