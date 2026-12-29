import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.Regular.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# One symmetry between colour and isospin makes the three couplings one

Strands `0, 1, 2` are colour, `3, 4` isospin. `B` is a symmetric bilinear form on the zero-sum
charge vectors: the norms of the charges in the gauge action. Gauge symmetry gives invariance under
the permutations that keep the two blocks. That leaves three lengths. One more permutation, which
takes a colour strand to an isospin strand, makes them equal.
-/

set_option autoImplicit false

namespace QOU.StandardModel.OneMoreSymmetry

open Equiv Finset

variable {R : Type*} [CommRing R]

def ZeroSum (y : Fin 5 → R) : Prop := ∑ i, y i = 0

/-- `e_i - e_j`. -/
def root (i j : Fin 5) : Fin 5 → R :=
  fun k => (if k = i then 1 else 0) - (if k = j then 1 else 0)

/-- Relabelling by `g`. -/
def act (g : Perm (Fin 5)) (y : Fin 5 → R) : Fin 5 → R := fun i => y (g.symm i)

/-- `g` keeps colour strands colour and isospin strands isospin. -/
def Block (g : Perm (Fin 5)) : Prop := ∀ i, g i < 3 ↔ i < 3

structure Form (B : (Fin 5 → R) → (Fin 5 → R) → R) : Prop where
  symm : ∀ x y, ZeroSum x → ZeroSum y → B x y = B y x
  add : ∀ x y z, ZeroSum x → ZeroSum y → ZeroSum z → B (x + y) z = B x z + B y z
  smul : ∀ (c : R) x y, ZeroSum x → ZeroSum y → B (c • x) y = c * B x y

/-- `B` does not change when the strands are relabelled by `g`. -/
def Inv (B : (Fin 5 → R) → (Fin 5 → R) → R) (g : Perm (Fin 5)) : Prop :=
  ∀ x y, ZeroSum x → ZeroSum y → B (act g x) (act g y) = B x y

theorem zs_root (i j : Fin 5) : ZeroSum (root i j : Fin 5 → R) := by
  simp [ZeroSum, root, sum_sub_distrib]

theorem act_root (g : Perm (Fin 5)) (i j : Fin 5) :
    act g (root i j : Fin 5 → R) = root (g i) (g j) := by
  funext k
  simp only [act, root, Equiv.symm_apply_eq]

/-- The squared length of `e_i - e_j`. -/
def len (B : (Fin 5 → R) → (Fin 5 → R) → R) (i j : Fin 5) : R := B (root i j) (root i j)

theorem len_act {B : (Fin 5 → R) → (Fin 5 → R) → R} {g : Perm (Fin 5)} (h : Inv B g)
    (i j : Fin 5) : len B (g i) (g j) = len B i j := by
  have := h (root i j) (root i j) (zs_root i j) (zs_root i j)
  rwa [act_root] at this

section
variable {B : (Fin 5 → R) → (Fin 5 → R) → R} (hB : Form B)
include hB

theorem len_comm (i j : Fin 5) : len B i j = len B j i := by
  have n : (root i j : Fin 5 → R) = (-1 : R) • root j i := by
    funext k; simp only [root, Pi.smul_apply, smul_eq_mul]; ring
  have z := zs_root (R := R) j i
  have z' : ZeroSum ((-1 : R) • root j i : Fin 5 → R) := n ▸ zs_root i j
  unfold len
  rw [n, hB.smul _ _ _ z z', hB.symm _ _ z z', hB.smul _ _ _ z z]
  ring

/-- **Three lengths.** With the symmetries of the blocks, the length of `e_i - e_j` depends only on
the kinds of the two strands. -/
theorem three_lengths (hg : ∀ g, Block g → Inv B g) :
    (∀ i j : Fin 5, i < 3 → j < 3 → i ≠ j → len B i j = len B 0 1) ∧
      (∀ i j : Fin 5, ¬ i < 3 → ¬ j < 3 → i ≠ j → len B i j = len B 3 4) ∧
      (∀ i j : Fin 5, i < 3 → ¬ j < 3 → len B i j = len B 0 3) := by
  have s : ∀ i j : Fin 5, (i < 3 ↔ j < 3) → Inv B (swap i j) := fun i j h => hg _ (by
    revert h; revert i j; unfold Block; decide)
  have m : ∀ i j k l : Fin 5, (i < 3 ↔ j < 3) → len B (swap i j k) (swap i j l) = len B k l :=
    fun i j k l h => len_act (s i j h) k l
  have a1 : len B 0 2 = len B 0 1 := m 1 2 0 1 (by decide)
  have a2 : len B 1 2 = len B 0 2 := m 0 1 0 2 (by decide)
  have b1 : len B 1 3 = len B 0 3 := m 0 1 0 3 (by decide)
  have b2 : len B 2 3 = len B 0 3 := m 0 2 0 3 (by decide)
  have b3 : ∀ i : Fin 5, i < 3 → len B i 4 = len B i 3 := by
    intro i hi
    have h : swap 3 4 i = i := by revert hi; revert i; decide
    have e := m 3 4 i 3 (by decide)
    rwa [h, swap_apply_left] at e
  refine ⟨?_, ?_, ?_⟩
  · intro i j hi hj hij
    fin_cases i <;> fin_cases j <;> first
      | exact absurd rfl hij
      | exact absurd hi (by decide)
      | exact absurd hj (by decide)
      | rfl
      | exact a1
      | exact a2.trans a1
      | exact len_comm hB _ _
      | exact (len_comm hB _ _).trans a1
      | exact (len_comm hB _ _).trans (a2.trans a1)
  · intro i j hi hj hij
    fin_cases i <;> fin_cases j <;> first
      | exact absurd rfl hij
      | exact absurd (by decide) hi
      | exact absurd (by decide) hj
      | rfl
      | exact len_comm hB _ _
  · intro i j hi hj
    fin_cases i <;> fin_cases j <;> first
      | exact absurd hi (by decide)
      | exact absurd (by decide) hj
      | rfl
      | exact b1
      | exact b2
      | exact b3 0 (by decide)
      | exact (b3 1 (by decide)).trans b1
      | exact (b3 2 (by decide)).trans b2

omit hB in
/-- A permutation that takes a colour strand to an isospin strand also takes some pair of colour
strands to a mixed pair, and the isospin pair to a pair with a colour strand. -/
theorem moves (g : Perm (Fin 5)) (c : Fin 5) (hc : c < 3) (hgc : ¬ g c < 3) :
    (∃ i j : Fin 5, i < 3 ∧ j < 3 ∧ i ≠ j ∧ g i < 3 ∧ ¬ g j < 3) ∧ (g 3 < 3 ∨ g 4 < 3) := by
  have inj := g.injective
  have two : ∀ u v w : Fin 5, ¬ u < 3 → ¬ v < 3 → ¬ w < 3 → u = v ∨ u = w ∨ v = w := by decide
  constructor
  · by_contra H
    push_neg at H
    have all : ∀ i : Fin 5, i < 3 → ¬ g i < 3 := by
      intro i hi hgi
      by_cases e : i = c
      · exact hgc (e ▸ hgi)
      · exact hgc (H i c hi hc e hgi)
    rcases two _ _ _ (all 0 (by decide)) (all 1 (by decide)) (all 2 (by decide)) with h | h | h <;>
      exact absurd (inj h) (by decide)
  · by_contra H
    push_neg at H
    have n3 : c ≠ 3 := by rintro rfl; exact absurd hc (by decide)
    have n4 : c ≠ 4 := by rintro rfl; exact absurd hc (by decide)
    rcases two _ _ _ hgc (not_lt.mpr H.1) (not_lt.mpr H.2) with h | h | h
    · exact n3 (inj h)
    · exact n4 (inj h)
    · exact absurd (inj h) (by decide)

/-- **One more symmetry.** It makes the three lengths equal. -/
theorem one_more (hg : ∀ g, Block g → Inv B g) (g : Perm (Fin 5)) (hi : Inv B g)
    (c : Fin 5) (hc : c < 3) (hgc : ¬ g c < 3) :
    len B 0 1 = len B 0 3 ∧ len B 3 4 = len B 0 3 := by
  obtain ⟨A, W, M⟩ := three_lengths hB hg
  obtain ⟨⟨i, j, h1, h2, h3, h4, h5⟩, h6⟩ := moves g c hc hgc
  have a : len B 0 1 = len B 0 3 := by
    rw [← A i j h1 h2 h3, ← len_act hi i j, M _ _ h4 h5]
  refine ⟨a, ?_⟩
  rw [← len_act hi 3 4]
  by_cases p : g 3 < 3 <;> by_cases r : g 4 < 3
  · rw [A _ _ p r (fun h => absurd (g.injective h) (by decide)), a]
  · exact M _ _ p r
  · rw [len_comm hB, M _ _ r p]
  · exact absurd h6 (by simp [p, r])

/-- The form is read off its lengths. -/
theorem polar {x y : Fin 5 → R} (hx : ZeroSum x) (hy : ZeroSum y) :
    2 * B x y = -∑ i, ∑ j, x i * y j * len B i j := by
  have z := zs_root (R := R)
  have zs : ∀ (c : R) {v : Fin 5 → R}, ZeroSum v → ZeroSum (c • v) := fun c v hv => by
    unfold ZeroSum at *; simp [← mul_sum, hv]
  have za : ∀ {u v : Fin 5 → R}, ZeroSum u → ZeroSum v → ZeroSum (u + v) := fun hu hv => by
    unfold ZeroSum at *; simp [sum_add_distrib, hu, hv]
  have ex : ∀ {v : Fin 5 → R}, ZeroSum v →
      v = v 0 • root 0 4 + v 1 • root 1 4 + v 2 • root 2 4 + v 3 • root 3 4 := by
    intro v hv
    unfold ZeroSum at hv
    simp only [Fin.sum_univ_five] at hv
    funext k
    fin_cases k <;> simp [root]
    linear_combination hv
  have L : ∀ {v w : Fin 5 → R}, ZeroSum v → ZeroSum w →
      B v w = v 0 * B (root 0 4) w + v 1 * B (root 1 4) w + v 2 * B (root 2 4) w
        + v 3 * B (root 3 4) w := by
    intro v w hv hw
    conv_lhs => rw [ex hv]
    rw [hB.add _ _ _ (za (za (zs _ (z 0 4)) (zs _ (z 1 4))) (zs _ (z 2 4))) (zs _ (z 3 4)) hw,
      hB.add _ _ _ (za (zs _ (z 0 4)) (zs _ (z 1 4))) (zs _ (z 2 4)) hw,
      hB.add _ _ _ (zs _ (z 0 4)) (zs _ (z 1 4)) hw,
      hB.smul _ _ _ (z 0 4) hw, hB.smul _ _ _ (z 1 4) hw, hB.smul _ _ _ (z 2 4) hw,
      hB.smul _ _ _ (z 3 4) hw]
  have P : ∀ i j : Fin 5, 2 * B (root i 4) (root j 4) = len B i 4 + len B j 4 - len B i j := by
    intro i j
    have e : (root i j : Fin 5 → R) = root i 4 + (-1 : R) • root j 4 := by
      funext k; simp only [root, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
    have zz := za (z i 4) (zs (-1) (z j 4))
    have t : len B i j = len B i 4 - 2 * B (root i 4) (root j 4) + len B j 4 := by
      unfold len
      rw [e, hB.add _ _ _ (z i 4) (zs _ (z j 4)) zz, hB.smul _ _ _ (z j 4) zz,
        hB.symm _ _ (z i 4) zz, hB.symm _ _ (z j 4) zz,
        hB.add _ _ _ (z i 4) (zs _ (z j 4)) (z i 4), hB.add _ _ _ (z i 4) (zs _ (z j 4)) (z j 4),
        hB.smul _ _ _ (z j 4) (z i 4), hB.smul _ _ _ (z j 4) (z j 4),
        hB.symm _ _ (z j 4) (z i 4)]
      ring
    linear_combination t
  have D : ∀ i, len B i i = 0 := by
    intro i
    have h0 : (root i i : Fin 5 → R) = (0 : R) • root i i := by funext k; simp [root]
    unfold len
    rw [h0, hB.smul _ _ _ (z i i) (h0 ▸ z i i), zero_mul]
  have Q : ∀ i, B (root i 4) y = y 0 * B (root 0 4) (root i 4) + y 1 * B (root 1 4) (root i 4)
      + y 2 * B (root 2 4) (root i 4) + y 3 * B (root 3 4) (root i 4) := fun i => by
    rw [hB.symm _ _ (z i 4) hy, L hy (z i 4)]
  have hx4 : x 4 = -(x 0 + x 1 + x 2 + x 3) := by
    unfold ZeroSum at hx; simp only [Fin.sum_univ_five] at hx; linear_combination hx
  have hy4 : y 4 = -(y 0 + y 1 + y 2 + y 3) := by
    unfold ZeroSum at hy; simp only [Fin.sum_univ_five] at hy; linear_combination hy
  rw [L hx hy, Q 0, Q 1, Q 2, Q 3]
  simp only [Fin.sum_univ_five, D, hx4, hy4]
  have c := len_comm hB
  rw [c 4 0, c 4 1, c 4 2, c 4 3]
  have p00 := P 0 0; have p01 := P 0 1; have p02 := P 0 2; have p03 := P 0 3
  have p10 := P 1 0; have p11 := P 1 1; have p12 := P 1 2; have p13 := P 1 3
  have p20 := P 2 0; have p21 := P 2 1; have p22 := P 2 2; have p23 := P 2 3
  have p30 := P 3 0; have p31 := P 3 1; have p32 := P 3 2; have p33 := P 3 3
  rw [D] at p00 p11 p22 p33
  rw [c 1 0] at p10 ⊢; rw [c 2 0] at p20 ⊢; rw [c 2 1] at p21 ⊢
  rw [c 3 0] at p30 ⊢; rw [c 3 1] at p31 ⊢; rw [c 3 2] at p32 ⊢
  linear_combination
    x 0 * (y 0 * p00 + y 1 * p10 + y 2 * p20 + y 3 * p30)
    + x 1 * (y 0 * p01 + y 1 * p11 + y 2 * p21 + y 3 * p31)
    + x 2 * (y 0 * p02 + y 1 * p12 + y 2 * p22 + y 3 * p32)
    + x 3 * (y 0 * p03 + y 1 * p13 + y 2 * p23 + y 3 * p33)

end

/-- `2 × colour charge`, `2 T₃` and `6 Y`. -/
def C2 : Fin 5 → R := root 0 1
def T2 : Fin 5 → R := root 3 4
def Y6 : Fin 5 → R := ![-2, -2, -2, 3, 3]

/-- The norms of the charges in the three lengths `a, b, m`. -/
theorem norms {B : (Fin 5 → R) → (Fin 5 → R) → R} (hB : Form B)
    (hg : ∀ g, Block g → Inv B g) :
    B C2 C2 = len B 0 1 ∧ B T2 T2 = len B 3 4 ∧
      2 * B Y6 Y6 = 2 * (36 * len B 0 3 - 12 * len B 0 1 - 9 * len B 3 4) := by
  refine ⟨rfl, rfl, ?_⟩
  have hY : ZeroSum (Y6 : Fin 5 → R) := by
    simp [ZeroSum, Y6, Fin.sum_univ_five]; ring
  obtain ⟨A, W, M⟩ := three_lengths hB hg
  have c := len_comm hB
  have D : ∀ i, len B i i = 0 := by
    intro i
    have z := zs_root (R := R) i i
    have h0 : (root i i : Fin 5 → R) = (0 : R) • root i i := by funext k; simp [root]
    unfold len
    rw [h0, hB.smul _ _ _ z (h0 ▸ z), zero_mul]
  rw [polar hB hY hY]
  simp only [Fin.sum_univ_five, D, c 1 0, c 2 0, c 2 1, c 3 0, c 3 1, c 3 2, c 4 0, c 4 1, c 4 2,
    c 4 3, A 0 2 (by decide) (by decide) (by decide), A 1 2 (by decide) (by decide) (by decide),
    M 1 3 (by decide) (by decide), M 2 3 (by decide) (by decide), M 0 4 (by decide) (by decide),
    M 1 4 (by decide) (by decide), M 2 4 (by decide) (by decide)]
  simp [Y6]
  ring

/-- The form with lengths `2a, 2b, 2m`. -/
def three (a b m : R) (x y : Fin 5 → R) : R :=
  -∑ i, ∑ j, x i * y j *
    (if i = j then 0 else if i < 3 then (if j < 3 then a else m) else (if j < 3 then m else b))

/-- **All three lengths are free.** -/
theorem three_occurs (a b m : R) :
    Form (three a b m) ∧ (∀ g, Block g → Inv (three a b m) g) ∧
      len (three a b m) 0 1 = 2 * a ∧ len (three a b m) 3 4 = 2 * b ∧
      len (three a b m) 0 3 = 2 * m := by
  refine ⟨⟨?_, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · intro x y _ _
    simp only [three, Fin.sum_univ_five]
    simp
    ring
  · intro x y z _ _ _
    simp only [three, Pi.add_apply, add_mul, sum_add_distrib]
    ring
  · intro c x y _ _
    simp only [three, Pi.smul_apply, smul_eq_mul, mul_neg, mul_sum]
    congr 1
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
  · intro g hg x y _ _
    unfold three act
    congr 1
    rw [← Equiv.sum_comp g]
    refine sum_congr rfl fun i _ => ?_
    rw [← Equiv.sum_comp g]
    refine sum_congr rfl fun j _ => ?_
    simp only [Equiv.symm_apply_apply, hg i, hg j, g.injective.eq_iff]
  · simp [len, three, root, Fin.sum_univ_five]; ring
  · simp [len, three, root, Fin.sum_univ_five]; ring
  · simp [len, three, root, Fin.sum_univ_five]; ring

/-- **A sum over the surface is invariant.** The pieces `F c` may weigh the strands unequally. If
relabelling the strands by `g` and moving the piece by `e` cancel, the sum does not change. -/
theorem sum_inv {S : Type*} [Fintype S] (F : S → (Fin 5 → R) → (Fin 5 → R) → R)
    (g : Perm (Fin 5)) (e : S ≃ S)
    (h : ∀ c x y, ZeroSum x → ZeroSum y → F (e c) (act g x) (act g y) = F c x y) :
    Inv (fun x y => ∑ c, F c x y) g := by
  intro x y hx hy
  show ∑ c, F c (act g x) (act g y) = _
  rw [← Equiv.sum_comp e]
  exact sum_congr rfl fun c _ => h c x y hx hy

/-- The three couplings in one: `5 |T₃|² = 3 |Y|²` and equal colour and isospin norms. -/
theorem one_coupling {B : (Fin 5 → R) → (Fin 5 → R) → R} (hB : Form B)
    (hg : ∀ g, Block g → Inv B g) (g : Perm (Fin 5)) (hi : Inv B g)
    (c : Fin 5) (hc : c < 3) (hgc : ¬ g c < 3) (h2 : IsRegular (2 : R)) :
    B C2 C2 = B T2 T2 ∧ B Y6 Y6 = 15 * B T2 T2 := by
  obtain ⟨n1, n2, n3⟩ := norms hB hg
  obtain ⟨e1, e2⟩ := one_more hB hg g hi c hc hgc
  refine ⟨by rw [n1, n2, e1, e2], h2.left ?_⟩
  show 2 * B Y6 Y6 = 2 * (15 * B T2 T2)
  rw [n3, n2, e1, e2]; ring

/-- All items of the proposition. -/
theorem one_more_symmetry :
    (∀ B : (Fin 5 → R) → (Fin 5 → R) → R, Form B → (∀ g, Block g → Inv B g) →
      ((∀ i j : Fin 5, i < 3 → j < 3 → i ≠ j → len B i j = len B 0 1) ∧
        (∀ i j : Fin 5, ¬ i < 3 → ¬ j < 3 → i ≠ j → len B i j = len B 3 4) ∧
        (∀ i j : Fin 5, i < 3 → ¬ j < 3 → len B i j = len B 0 3)) ∧
      (∀ x y, ZeroSum x → ZeroSum y → 2 * B x y = -∑ i, ∑ j, x i * y j * len B i j) ∧
      (B C2 C2 = len B 0 1 ∧ B T2 T2 = len B 3 4 ∧
        2 * B Y6 Y6 = 2 * (36 * len B 0 3 - 12 * len B 0 1 - 9 * len B 3 4)) ∧
      ∀ g : Perm (Fin 5), Inv B g → ∀ c : Fin 5, c < 3 → ¬ g c < 3 →
        (len B 0 1 = len B 0 3 ∧ len B 3 4 = len B 0 3) ∧
        (IsRegular (2 : R) → B C2 C2 = B T2 T2 ∧ B Y6 Y6 = 15 * B T2 T2)) ∧
    (∀ a b m : R, Form (three a b m) ∧ (∀ g, Block g → Inv (three a b m) g) ∧
      len (three a b m) 0 1 = 2 * a ∧ len (three a b m) 3 4 = 2 * b ∧
      len (three a b m) 0 3 = 2 * m) ∧
    (∀ (S : Type) [Fintype S] (F : S → (Fin 5 → R) → (Fin 5 → R) → R) (g : Perm (Fin 5))
      (e : S ≃ S),
      (∀ c x y, ZeroSum x → ZeroSum y → F (e c) (act g x) (act g y) = F c x y) →
      Inv (fun x y => ∑ c, F c x y) g) :=
  ⟨fun _ hB hg => ⟨three_lengths hB hg, fun _ _ hx hy => polar hB hx hy, norms hB hg,
      fun g hi c hc hgc => ⟨one_more hB hg g hi c hc hgc,
        fun h2 => one_coupling hB hg g hi c hc hgc h2⟩⟩,
    three_occurs, fun _ _ F g e h => sum_inv F g e h⟩

end QOU.StandardModel.OneMoreSymmetry
