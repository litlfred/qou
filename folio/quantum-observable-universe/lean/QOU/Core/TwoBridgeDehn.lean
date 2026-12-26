import QOU.Core.TwoBridgeEdgeClasses

/-!
# QOU.Core.TwoBridgeDehn — Dehn labellings of a 2-bridge diagram and the collapsed triangulation

The knot group of a diagram has Dehn's presentation: one generator for each region (go down through
the region and come back up through a fixed one) and one relation for each crossing. For the 2-bridge
diagram of a word the regions are

* the two outer regions, beside the columns `0, 1` and `1, 2`: `outer false`, `outer true`;
* the two regions that touch the crossing `0` in the middle: `top false` below it and `top true`
  beside it;
* the region below each crossing `i > 0`: `reg i`, where the one below the last crossing is an outer
  region (`closed`).

A labelling of the regions by elements of a group that satisfies the relations is a `Word.Dehn`.

From a labelling we get a **flat cocycle on the collapsed triangulation**: an element of the group
for each face pairing of the table in `TwoBridgeTable` (the element of the path from one
tetrahedron to the next: it is `1` if the path passes over the strand, and `(region)⁻¹ (next region)` if
it passes under), such that the product round each edge is `1`. The latter is shown by potentials: an
element `Word.pot` for each edge of each tetrahedron, so that crossing a face multiplies the
potentials of its three edges by the element of the face (`Word.pot_round`, …, `Word.pot_last_outer`).

This is one half of the statement that the collapsed triangulation has the knot group as its
fundamental group. Any group; no ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram

namespace Word

variable {n : ℕ} (w : Word n) {Γ : Type*} [Group Γ]

/-- The labels of the regions of the diagram. -/
structure RegionLabels (n : ℕ) (Γ : Type*) where
  /-- The outer regions. -/
  outer : Bool → Γ
  /-- The regions below (`false`) and beside (`true`) the crossing `0`. -/
  top : Bool → Γ
  /-- The region below a crossing `i > 0`. -/
  reg : Fin (n + 1) → Γ

namespace RegionLabels

variable {w} (r : RegionLabels n Γ)

/-- The region above the crossing `i` in the column pair `b`. -/
def above (w : Word n) (b : Bool) (i : Fin (n + 1)) : Γ :=
  if w.before b i = 0 then r.top b else r.reg (w.before b i)

omit [Group Γ] in
theorem above_zero {b : Bool} {i : Fin (n + 1)} (h : w.before b i = 0) :
    r.above w b i = r.top b := if_pos h

omit [Group Γ] in
theorem above_pos {b : Bool} {i : Fin (n + 1)} (h : 0 < w.before b i) :
    r.above w b i = r.reg (w.before b i) := if_neg h.ne'

end RegionLabels

/-- **Dehn's relations** for the 2-bridge diagram of a word: passing under the over-strand of a
crossing at its two ends gives inverse elements. -/
structure Dehn (r : RegionLabels n Γ) : Prop where
  first : (r.outer true)⁻¹ * r.outer false * ((r.top false)⁻¹ * r.top true) = 1
  cross : ∀ i, 0 < i → (r.above w (w.letter i) i)⁻¹ * r.outer (w.letter i) *
    ((r.reg i)⁻¹ * r.above w (!w.letter i) i) = 1
  closed : r.reg (Fin.last n) = r.outer (!w.letter (Fin.last n))

variable {w} {r : RegionLabels n Γ} {one p : Fin (n + 1)}

omit [Group Γ] in
/-- The region above the crossing after `i`, with the letter of `i`. -/
theorem above_self {i j : Fin (n + 1)} (h : i.val + 1 = j.val) (h0 : 0 < i) :
    r.above w (w.letter i) j = r.reg i := by
  have := w.before_succ_self h h0 rfl
  rw [r.above_pos (by rw [this]; exact h0), this]

omit [Group Γ] in
/-- The region above the crossing after `i`, with the other letter. -/
theorem above_ne {i j : Fin (n + 1)} (h : i.val + 1 = j.val) :
    r.above w (!w.letter i) j = r.above w (!w.letter i) i := by
  unfold RegionLabels.above
  rw [w.before_succ_ne h (by cases w.letter i <;> decide)]

namespace Dehn

/-- The first relation, for either letter. -/
theorem first' (hr : w.Dehn r) (b : Bool) :
    r.outer b * (r.top b)⁻¹ * r.top (!b) = r.outer (!b) := by
  have h : r.outer false * (r.top false)⁻¹ * r.top true = r.outer true := by
    have := hr.first
    rw [mul_assoc, inv_mul_eq_one] at this
    rw [mul_assoc]; exact this.symm
  cases b
  · exact h
  · change r.outer true * (r.top true)⁻¹ * r.top false = r.outer false
    rw [← h]; group

/-- The relation at a crossing, solved for the outer region. -/
theorem outer_eq (hr : w.Dehn r) {i : Fin (n + 1)} (h0 : 0 < i) :
    r.outer (w.letter i) =
      r.above w (w.letter i) i * (r.above w (!w.letter i) i)⁻¹ * r.reg i := by
  have h := hr.cross i h0
  rw [mul_assoc, inv_mul_eq_one] at h
  rw [h]; group

/-- **The last crossing**, seen from the crossing before it. -/
theorem last_eq (hr : w.Dehn r) (h : p.val + 1 = n) (h0 : 0 < p) :
    r.above w (!w.letter p) p * (r.reg p)⁻¹ * r.outer (w.letter p) = r.outer (!w.letter p) := by
  have hln : (0 : Fin (n + 1)) < Fin.last n := Fin.lt_def.2 (by
    have := Fin.lt_def.1 h0; rw [Fin.val_zero, Fin.val_last] at *; omega)
  have hp : p.val + 1 = (Fin.last n).val := by rw [Fin.val_last]; exact h
  have e1 : r.above w (w.letter p) (Fin.last n) = r.reg p := by
    have := w.before_succ_self hp h0 rfl
    rw [r.above_pos (by rw [this]; exact h0), this]
  have e2 : r.above w (!w.letter p) (Fin.last n) = r.above w (!w.letter p) p := by
    unfold RegionLabels.above
    rw [w.before_succ_ne hp (by cases w.letter p <;> decide)]
  have hc := hr.outer_eq hln
  rw [hr.closed] at hc
  by_cases hl : w.letter (Fin.last n) = w.letter p
  · rw [hl, e1, e2] at hc
    rw [hc]; group
  · have hl' : w.letter (Fin.last n) = !w.letter p := Bool.eq_not.2 hl
    rw [hl', Bool.not_not, e1, e2] at hc
    exact hc.symm

end Dehn

/-! ## The potentials -/

/-- The factor of the under-arc through the crossing `i`: it is `1` except at `p = n - 1`. -/
def arcFactor (w : Word n) (r : RegionLabels n Γ) (p i : Fin (n + 1)) : Γ :=
  if i = p then r.above w (!w.letter p) p * (r.reg p)⁻¹ else 1

/-- The potential of the edge that joins the two ideal points through the region below `i`, or
through the inner region beside the crossing `1` for `i = 0`. -/
def regionPot (w : Word n) (r : RegionLabels n Γ) (one p i : Fin (n + 1)) : Γ :=
  if i = 0 then r.top (!w.letter one) else if i = w.turn p then r.outer (w.letter p) else 1

/-- The element of the path from `N_i` to `S_i` round the outer corner: under the over-strand. -/
def underN (w : Word n) (r : RegionLabels n Γ) (i : Fin (n + 1)) : Γ :=
  (r.above w (w.letter i) i)⁻¹ * r.outer (w.letter i)

/-- The element of the path from `S_i` to `I_i`: under the over-strand. -/
def underS (w : Word n) (r : RegionLabels n Γ) (i : Fin (n + 1)) : Γ :=
  (r.reg i)⁻¹ * r.above w (!w.letter i) i

/-- The potentials of the edges of `N_j`, where `i` is the crossing before `j`. -/
def potN (w : Word n) (r : RegionLabels n Γ) (one p i j : Fin (n + 1)) : Fin 4 → Fin 4 → Γ :=
  sixEdges (w.letter j)
    (if j = p then arcFactor w r p p * r.above w (!w.letter p) p else 1)
    (arcFactor w r p j * r.above w (w.letter j) j) (r.outer (w.letter i))
    (r.above w (w.letter j) j) (r.outer (w.letter j))
    (regionPot w r one p (w.before (w.letter j) j))

/-- The potentials of the edges of `S_i`, where `j` is the crossing after `i`. -/
def potS (w : Word n) (r : RegionLabels n Γ) (one p i j : Fin (n + 1)) : Fin 4 → Fin 4 → Γ :=
  sixEdges (w.letter i)
    (if i = one then r.outer (w.letter one) * (underS w r one)⁻¹ else underN w r i)
    (r.reg i) (r.outer (w.letter i))
    (arcFactor w r p j * r.reg i) (r.outer (w.letter i))
    (regionPot w r one p i)

/-- The potentials of the edges of `I_j`, where `i` and `k` are the crossings before and after. -/
def potI (w : Word n) (r : RegionLabels n Γ) (one p i j k : Fin (n + 1)) : Fin 4 → Fin 4 → Γ :=
  sixEdges (w.letter j) 1
    (r.outer (w.letter i)) (arcFactor w r p j * r.above w (!w.letter j) j)
    (r.outer (w.letter j)) (arcFactor w r p k * r.above w (!w.letter j) j)
    (regionPot w r one p (w.before (!w.letter j) j))

/-- **A face pairing with the element `g` is compatible with the potentials** `l`, `l'` of the edges
of the two tetrahedra. -/
def Flat (l l' : Fin 4 → Fin 4 → Γ) (f : Fin 4) (σ : Fin 4 → Fin 4) (g : Γ) : Prop :=
  Agree (fun u v => l u v * g) l' f σ

theorem sixEdges_mul (b : Bool) (x01 x0a x0b x1a x1b xab g : Γ) :
    (fun u v => sixEdges b x01 x0a x0b x1a x1b xab u v * g) =
      sixEdges b (x01 * g) (x0a * g) (x0b * g) (x1a * g) (x1b * g) (xab * g) := by
  funext u v
  unfold sixEdges
  dsimp only
  split_ifs <;> rfl

theorem arcFactor_of_ne {i : Fin (n + 1)} (h : i ≠ p) : arcFactor w r p i = 1 := if_neg h

/-- Round a crossing. -/
theorem pot_round (hr : w.Dehn r) {i j k : Fin (n + 1)} (h0 : 0 < j) (h1 : j ≠ one) (hp : j ≠ p) :
    Flat (potN w r one p i j) (potI w r one p i j k) (fa (w.letter j)) ![0, 1, 3, 2] 1 ∧
      Flat (potS w r one p j k) (potI w r one p i j k) (fb (w.letter j)) ![0, 1, 3, 2]
        (underS w r j) ∧
      Flat (potN w r one p i j) (potS w r one p j k) (fb (w.letter j)) ![0, 1, 3, 2]
        (underN w r j) := by
  have hc := hr.cross j h0
  unfold Flat potN potS potI
  simp only [sixEdges_mul, if_neg h1, if_neg hp, arcFactor_of_ne hp]
  refine ⟨agree_round_a _ (mul_one _) (mul_one _) (mul_one _), agree_round_b _ hc ?_ ?_,
    agree_round_b _ (one_mul _) ?_ ?_⟩
  · unfold underS; group
  · unfold underS; group
  · unfold underN; group
  · unfold underN; group

/-- Down the middle column. -/
theorem pot_middle {i j : Fin (n + 1)} (h : i.val + 1 = j.val) (h0 : 0 < i)
    (g k : Fin (n + 1)) :
    (w.letter j = w.letter i →
      Flat (potS w r one p i j) (potN w r one p i j) 0 ![1, 0, 2, 3] 1 ∧
      Flat (potI w r one p g i j) (potI w r one p i j k) 0 ![1, 0, 2, 3] 1) ∧
    (w.letter j ≠ w.letter i →
      Flat (potS w r one p i j) (potI w r one p i j k) 0 ![1, 0, 2, 3] 1 ∧
      Flat (potI w r one p g i j) (potN w r one p i j) 0 ![1, 0, 2, 3] 1) := by
  constructor
  · intro hl
    unfold Flat potS potN potI
    simp only [mul_one]
    rw [hl, above_self h h0, above_ne h, w.before_succ_self h h0 rfl,
      w.before_succ_ne (b := !w.letter i) h (by cases w.letter i <;> decide)]
    exact ⟨agree_middle_same _ rfl rfl rfl, agree_middle_same _ rfl rfl rfl⟩
  · intro hl
    have hl' : w.letter j = !w.letter i := Bool.eq_not.2 hl
    unfold Flat potS potN potI
    simp only [mul_one]
    rw [hl', Bool.not_not, above_self h h0, above_ne h, w.before_succ_self h h0 rfl,
      w.before_succ_ne (b := !w.letter i) h (by cases w.letter i <;> decide)]
    exact ⟨agree_middle_ne _ rfl rfl rfl, agree_middle_ne _ rfl rfl rfl⟩

/-- Down an outer column. -/
theorem pot_down {i j : Fin (n + 1)} (h : w.Next i j) (h0 : 0 < i) (g k : Fin (n + 1)) :
    Flat (potS w r one p i k) (potN w r one p g j) 1 ![1, 0, 2, 3] 1 := by
  have hb := h.before_eq w h0
  have ha : r.above w (w.letter j) j = r.reg i := by
    rw [r.above_pos (by rw [hb]; exact h0), hb]
  unfold Flat potS potN
  simp only [mul_one]
  rw [ha, hb, h.2.1]
  exact agree_outer _ rfl rfl rfl

/-- Nothing comes before the crossing `1`. -/
theorem before_one (h1 : one.val = 1) (b : Bool) : w.before b one = 0 :=
  w.before_eq_zero fun m h2 h3 => by
    have := Fin.lt_def.1 h2; have := Fin.lt_def.1 h3; rw [Fin.val_zero] at *; omega

/-- `S_1 → I`: under the over-strand of the crossing `1`. -/
theorem pot_first_inner {j : Fin (n + 1)} (h1 : one.val = 1) (h : one.val + 1 = j.val)
    (k : Fin (n + 1)) :
    (w.letter j = w.letter one → Flat (potS w r one p one j) (potI w r one p one j k)
      (fb (w.letter one)) (permFirstInner (w.letter one)) (underS w r one)) ∧
    (w.letter j ≠ w.letter one → Flat (potS w r one p one j) (potN w r one p one j)
      (fb (w.letter one)) (permFirstInner (w.letter one)) (underS w r one)) := by
  have h0 : (0 : Fin (n + 1)) < one := Fin.lt_def.2 (by rw [h1]; exact Nat.one_pos)
  have hb : w.before (!w.letter one) j = 0 := by
    rw [w.before_succ_ne h (by cases w.letter one <;> decide), before_one h1]
  have ha : r.above w (!w.letter one) one = r.top (!w.letter one) :=
    r.above_zero (before_one h1 _)
  have ha' : r.above w (!w.letter one) j = r.top (!w.letter one) := r.above_zero hb
  have e1 : r.outer (w.letter one) * (underS w r one)⁻¹ * underS w r one = r.outer (w.letter one) :=
    inv_mul_cancel_right _ _
  have e2 : r.reg one * underS w r one = r.top (!w.letter one) := by
    unfold underS; rw [ha]; group
  have e3 : regionPot w r one p 0 = r.top (!w.letter one) := if_pos rfl
  constructor
  · intro hl
    unfold Flat potS potI
    simp only [sixEdges_mul, if_true]
    rw [hl, hb, ha', e3]
    exact agree_first_inner_same _ e1 e2 (by rw [mul_assoc, e2])
  · intro hl
    have hl' : w.letter j = !w.letter one := Bool.eq_not.2 hl
    unfold Flat potS potN
    simp only [sixEdges_mul, if_true]
    rw [hl', hb, ha', e3]
    exact agree_first_inner_ne _ e1 e2 (by rw [mul_assoc, e2])

/-- `N_{n-1} → I`: over the strand. -/
theorem pot_last_inner {i : Fin (n + 1)} (ht : 0 < w.turn p)
    (h : i.val + 1 = p.val) (g : Fin (n + 1)) :
    (w.letter p = w.letter i → Flat (potN w r one p i p) (potI w r one p g i p)
      (fa (w.letter p)) (permLastInner (w.letter p)) 1) ∧
    (w.letter p ≠ w.letter i → Flat (potN w r one p i p) (potS w r one p i p)
      (fa (w.letter p)) (permLastInner (w.letter p)) 1) := by
  have hreg : regionPot w r one p (w.turn p) = r.outer (w.letter p) := by
    rw [regionPot, if_neg ht.ne', if_pos rfl]
  constructor
  · intro hl
    have hb : w.before (!w.letter i) i = w.turn p := by
      rw [turn, hl]
      exact (w.before_succ_ne h (by cases w.letter i <;> decide)).symm
    have ha : r.above w (!w.letter p) p = r.above w (!w.letter i) i := by rw [hl, above_ne h]
    unfold Flat potN potI
    simp only [mul_one, if_true]
    rw [hb, hreg, ha, ← hl]
    exact agree_last_inner_same _ rfl rfl rfl
  · intro hl
    have hl' : w.letter i = !w.letter p := Bool.eq_not.2 (Ne.symm hl)
    have hi : 0 < i := by
      rcases w.before_cases (!w.letter p) p with ⟨h1, -⟩ | ⟨h1, h2, -, -⟩
      · exact absurd h1 ht.ne'
      · have := Fin.lt_def.1 h1; have := Fin.lt_def.1 h2
        exact Fin.lt_def.2 (by omega)
    have hb : w.turn p = i := w.before_succ_self h hi hl'
    have ha : r.above w (!w.letter p) p = r.reg i := by rw [← hl', above_self h hi]
    have hr : regionPot w r one p i = r.outer (w.letter p) := by rw [← hb]; exact hreg
    unfold Flat potN potS
    simp only [mul_one, if_true]
    rw [hr, ha, hl']
    exact agree_last_inner_ne _ rfl rfl rfl

/-- The element of the path from `S_1` round the crossings `1` and `0`. -/
def underFirst (w : Word n) (r : RegionLabels n Γ) (one : Fin (n + 1)) : Γ :=
  (r.outer (w.letter one))⁻¹ * r.top (!w.letter one)

/-- `S_1 → O`: under the over-strands of the crossings `1` and `0`. -/
theorem pot_first_outer (hr : w.Dehn r) {t : Fin (n + 1)} (h1 : one.val = 1)
    (ht : w.letter t ≠ w.letter one) (hbt : w.before (w.letter t) t = 0) (g k : Fin (n + 1)) :
    Flat (potS w r one p one k) (potN w r one p g t) (fa (w.letter one))
      (permFirstOuter (w.letter one)) (underFirst w r one) := by
  have h0 : (0 : Fin (n + 1)) < one := Fin.lt_def.2 (by rw [h1]; exact Nat.one_pos)
  have hl' : w.letter t = !w.letter one := Bool.eq_not.2 ht
  have ha : ∀ b, r.above w b one = r.top b := fun b => r.above_zero (before_one h1 b)
  have hat : r.above w (!w.letter one) t = r.top (!w.letter one) :=
    r.above_zero (by rw [← hl']; exact hbt)
  have e3 : regionPot w r one p 0 = r.top (!w.letter one) := if_pos rfl
  have hc := hr.outer_eq h0
  rw [ha, ha] at hc
  have hf := hr.first' (w.letter one)
  have e2 : r.outer (w.letter one) * underFirst w r one = r.top (!w.letter one) :=
    mul_inv_cancel_left _ _
  have e1 : r.outer (w.letter one) * (underS w r one)⁻¹ * underFirst w r one =
      r.outer (!w.letter one) := by
    have : (underS w r one)⁻¹ * (r.outer (w.letter one))⁻¹ = (r.top (w.letter one))⁻¹ := by
      unfold underS; rw [ha, hc]; group
    rw [underFirst, mul_assoc, ← mul_assoc (underS w r one)⁻¹, this, ← mul_assoc, hf]
  unfold Flat potS potN
  simp only [sixEdges_mul, if_true]
  rw [hbt, e3, hl', hat]
  exact agree_first_outer _ e1 e2 e2

/-- `N_{n-1} → O`: under the over-strand of the crossing `n - 1`. -/
theorem pot_last_outer (hr : w.Dehn r) (h : p.val + 1 = n) (ht : 0 < w.turn p) (g k : Fin (n + 1)) :
    Flat (potN w r one p g p) (potS w r one p (w.turn p) k) (fb (w.letter p))
      (permLastOuter (w.letter p)) (underN w r p) := by
  obtain ⟨h1, -⟩ | ⟨-, h2, h3, -⟩ := w.before_cases (!w.letter p) p
  · exact absurd h1 ht.ne'
  have h0 : 0 < p := ht.trans h2
  have hreg : regionPot w r one p (w.turn p) = r.outer (w.letter p) := by
    rw [regionPot, if_neg ht.ne', if_pos rfl]
  have ha : r.above w (!w.letter p) p = r.reg (w.turn p) := r.above_pos ht
  have hl : w.letter (w.turn p) = !w.letter p := h3
  have e2 : r.above w (w.letter p) p * underN w r p = r.outer (w.letter p) :=
    mul_inv_cancel_left _ _
  have hf : arcFactor w r p p = r.above w (!w.letter p) p * (r.reg p)⁻¹ := if_pos rfl
  unfold Flat potN potS
  simp only [sixEdges_mul, if_true]
  rw [hreg, hl]
  refine agree_last_outer _ ?_ ?_ e2
  · rw [hf, ← ha, underN, hr.outer_eq h0]; group
  · rw [mul_assoc, e2, hf, hr.last_eq h h0]

end Word

end QOU.Core.OctahedralGluing
