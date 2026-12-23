import Mathlib.Algebra.Ring.Basic
import Mathlib.Data.Int.Order.Basic
import Mathlib.Data.List.Induction
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination

/-!
# The level-one cyclotomic KLR relations of type `A_∞` leave no generator of nonzero degree

The Khovanov–Lauda–Rouquier algebra has generators `e(i)` for words `i` in the vertices of a quiver,
dots `y_r` of degree `2`, and crossings `ψ_r` with `deg ψ_r e(i) = -a(i_r, i_{r+1})`. For the quiver
`A_∞`, with vertices `ℤ` and arrows `x → x + 1`, and the cyclotomic relation of the fundamental
weight `Λ_0`, Brundan and Kleshchev identify the quotient with the Hecke algebra `H_n(q)` when `q`
is not a root of unity.

`LevelOneKLR A` is a family of elements of a ring `A` that satisfies these relations: that is, a
representation of the algebra. For every such family:

* `LevelOneKLR.e_eq_zero`: `e(i) = 0` unless `i` is *admissible*, the word of contents of a standard
  tableau. Admissible words are described by moving particles on `ℤ`: at first the sites `x < 0` are
  full, and the letter `x` moves a particle from `x - 1` to `x`.
* `LevelOneKLR.y_mul_e`: `y_r e(i) = 0`.
* `LevelOneKLR.ψ_mul_e_adjacent`, `LevelOneKLR.e_equal`: `ψ_r e(i) = 0` if `i_r` and `i_{r+1}` are
  adjacent, and `e(i) = 0` if they are equal.

So the generators that survive, `e(i)` and `ψ_r e(i)` with `|i_r - i_{r+1}| ≥ 2`, all have degree
`0`. The proof uses the relations only, over any ring.

## References

* J. Brundan, A. Kleshchev, *Blocks of cyclotomic Hecke algebras and Khovanov–Lauda algebras*,
  Invent. Math. 178 (2009) 451–484. [brundankleshchev2009]
* M. Khovanov, A. Lauda, *A diagrammatic approach to categorification of quantum groups I*,
  Represent. Theory 13 (2009) 309–347. [khovanovlauda2009]
-/

set_option autoImplicit false

namespace MathlibExt.KLR

/-- Elements of `A` that satisfy the relations of the KLR algebra of the quiver `x → x + 1` on `ℤ`,
with the cyclotomic relation of `Λ_0`. A word `i` is a list, and `u ++ x :: z :: v` has the letters
`x, z` in the places `r = u.length` and `r + 1`; places are counted from `0`. -/
structure LevelOneKLR (A : Type*) [Ring A] where
  /-- the idempotents -/
  e : List ℤ → A
  /-- the dots -/
  y : ℕ → A
  /-- the crossings -/
  ψ : ℕ → A
  e_mul_self : ∀ i, e i * e i = e i
  e_mul_ne : ∀ i j, i ≠ j → e i * e j = 0
  y_comm : ∀ r s, y r * y s = y s * y r
  y_e : ∀ r i, y r * e i = e i * y r
  ψ_e : ∀ u x z v, ψ u.length * e (u ++ x :: z :: v) = e (u ++ z :: x :: v) * ψ u.length
  ψ_y_far : ∀ r s, s ≠ r → s ≠ r + 1 → ψ r * y s = y s * ψ r
  ψ_ψ_far : ∀ r s, r + 1 < s → ψ r * ψ s = ψ s * ψ r
  ψ_y_ne : ∀ u x z v, x ≠ z →
    ψ u.length * y (u.length + 1) * e (u ++ x :: z :: v)
      = y u.length * ψ u.length * e (u ++ x :: z :: v)
  ψ_y_eq : ∀ u x v,
    ψ u.length * y (u.length + 1) * e (u ++ x :: x :: v)
      = (y u.length * ψ u.length + 1) * e (u ++ x :: x :: v)
  y_ψ_ne : ∀ u x z v, x ≠ z →
    y (u.length + 1) * ψ u.length * e (u ++ x :: z :: v)
      = ψ u.length * y u.length * e (u ++ x :: z :: v)
  y_ψ_eq : ∀ u x v,
    y (u.length + 1) * ψ u.length * e (u ++ x :: x :: v)
      = (ψ u.length * y u.length + 1) * e (u ++ x :: x :: v)
  ψ_sq_eq : ∀ u x v, ψ u.length * ψ u.length * e (u ++ x :: x :: v) = 0
  ψ_sq_far : ∀ u x z v, x ≠ z → z ≠ x + 1 → x ≠ z + 1 →
    ψ u.length * ψ u.length * e (u ++ x :: z :: v) = e (u ++ x :: z :: v)
  ψ_sq_up : ∀ u x v, ψ u.length * ψ u.length * e (u ++ x :: (x + 1) :: v)
    = (y (u.length + 1) - y u.length) * e (u ++ x :: (x + 1) :: v)
  ψ_sq_down : ∀ u x v, ψ u.length * ψ u.length * e (u ++ (x + 1) :: x :: v)
    = (y u.length - y (u.length + 1)) * e (u ++ (x + 1) :: x :: v)
  braid : ∀ u x z w v, ¬ (x = w ∧ (z = x + 1 ∨ x = z + 1)) →
    ψ u.length * ψ (u.length + 1) * ψ u.length * e (u ++ x :: z :: w :: v)
      = ψ (u.length + 1) * ψ u.length * ψ (u.length + 1) * e (u ++ x :: z :: w :: v)
  braid_up : ∀ u x v,
    ψ u.length * ψ (u.length + 1) * ψ u.length * e (u ++ x :: (x + 1) :: x :: v)
      = (ψ (u.length + 1) * ψ u.length * ψ (u.length + 1) + 1) * e (u ++ x :: (x + 1) :: x :: v)
  braid_down : ∀ u x v,
    ψ u.length * ψ (u.length + 1) * ψ u.length * e (u ++ (x + 1) :: x :: (x + 1) :: v)
      = (ψ (u.length + 1) * ψ u.length * ψ (u.length + 1) - 1)
        * e (u ++ (x + 1) :: x :: (x + 1) :: v)
  cyclotomic : ∀ v, y 0 * e (0 :: v) = 0
  cyclotomic_ne : ∀ x v, x ≠ 0 → e (x :: v) = 0

/-! ## Admissible words -/

/-- The configuration of particles on `ℤ` after a word: at first the sites `x < 0` are full; the
letter `x` empties `x - 1` and fills `x`. -/
def config (u : List ℤ) (z : ℤ) : Bool :=
  u.foldl (fun d x z => if z = x then true else if z = x - 1 then false else d z)
    (fun z => decide (z < 0)) z

theorem config_nil (z : ℤ) : config [] z = decide (z < 0) := rfl

theorem config_snoc (u : List ℤ) (x z : ℤ) :
    config (u ++ [x]) z = if z = x then true else if z = x - 1 then false else config u z := by
  simp [config, List.foldl_append]

/-- The letter `x` can follow the word `u`: a particle at `x - 1` can move to `x`. -/
def CanAdd (u : List ℤ) (x : ℤ) : Prop := config u (x - 1) = true ∧ config u x = false

instance (u : List ℤ) (x : ℤ) : Decidable (CanAdd u x) := by unfold CanAdd; infer_instance

/-- Every letter can follow the letters before it. -/
def Admissible (i : List ℤ) : Prop := ∀ u x v, i = u ++ x :: v → CanAdd u x

theorem Admissible.of_append {u v : List ℤ} (h : Admissible (u ++ v)) : Admissible u :=
  fun a x b hu => h a x (b ++ v) (by rw [hu]; simp)

/-- Two adjacent letters cannot both follow the same word. -/
theorem not_canAdd_succ {u : List ℤ} {x : ℤ} (h : CanAdd u x) : ¬ CanAdd u (x + 1) := fun h' => by
  have := h'.1
  rw [add_sub_cancel_right, h.2] at this
  exact Bool.false_ne_true this

/-- If the site `x` is full and `x - 1` is empty, the last letter among `x - 1, x, x + 1` is `x`. -/
theorem exists_last (u : List ℤ) (x : ℤ) (h1 : config u (x - 1) = false) (h2 : config u x = true) :
    ∃ a b, u = a ++ x :: b ∧ ∀ c ∈ b, c ≠ x ∧ x ≠ c + 1 ∧ c ≠ x + 1 := by
  induction u using List.reverseRecOn with
  | nil =>
    rw [config_nil, decide_eq_false_iff_not] at h1
    rw [config_nil, decide_eq_true_iff] at h2
    omega
  | append_singleton u c ih =>
    rw [config_snoc] at h1 h2
    by_cases hc : c = x
    · exact ⟨u, [], by rw [hc], by simp⟩
    by_cases hc1 : x = c + 1
    · rw [if_pos (by omega)] at h1; exact absurd h1 (by simp)
    by_cases hc2 : c = x + 1
    · rw [if_neg (by omega), if_pos (by omega)] at h2; exact absurd h2 (by simp)
    rw [if_neg (by omega), if_neg (by omega)] at h1 h2
    obtain ⟨a, b, rfl, hb⟩ := ih h1 h2
    refine ⟨a, b ++ [c], by simp, fun d hd => ?_⟩
    rcases List.mem_append.1 hd with hd | hd
    · exact hb d hd
    · rw [List.mem_singleton.1 hd]; exact ⟨hc, hc1, hc2⟩

namespace LevelOneKLR

variable {A : Type*} [Ring A] (S : LevelOneKLR A)

/-- `ψ_r` carries `e(i)` to `e(s_r i)`, so `ψ_r² e(i)` vanishes with `e(s_r i)`. -/
theorem ψ_sq_of_swap {u v : List ℤ} {x z : ℤ} (h : S.e (u ++ z :: x :: v) = 0) :
    S.ψ u.length * S.ψ u.length * S.e (u ++ x :: z :: v) = 0 := by
  rw [mul_assoc, S.ψ_e, h, zero_mul, mul_zero]

/-- Letters at distance at least two can be exchanged. -/
theorem e_swap_far {u v : List ℤ} {x z : ℤ} (h0 : x ≠ z) (h1 : z ≠ x + 1) (h2 : x ≠ z + 1)
    (h : S.e (u ++ z :: x :: v) = 0) : S.e (u ++ x :: z :: v) = 0 := by
  rw [← S.ψ_sq_far u x z v h0 h1 h2, S.ψ_sq_of_swap h]

/-- A letter can be moved to the right past letters at distance at least two. -/
theorem e_move_far {a : List ℤ} {x : ℤ} (b : List ℤ) {v : List ℤ}
    (hb : ∀ c ∈ b, c ≠ x ∧ x ≠ c + 1 ∧ c ≠ x + 1) (h : S.e (a ++ b ++ x :: v) = 0) :
    S.e (a ++ x :: (b ++ v)) = 0 := by
  induction b generalizing a with
  | nil => simpa using h
  | cons c b ih =>
    obtain ⟨h0, h1, h2⟩ := hb c (by simp)
    refine S.e_swap_far (Ne.symm h0) h2 h1 ?_
    have := ih (a := a ++ [c]) (fun d hd => hb d (by simp [hd])) (by simpa using h)
    simpa using this

/-- Two equal letters in a row give `0` when the dot at the first of them does. -/
theorem e_equal_of_y {u v : List ℤ} {x : ℤ} (h : S.y u.length * S.e (u ++ x :: x :: v) = 0) :
    S.e (u ++ x :: x :: v) = 0 := by
  have h1 := S.y_ψ_eq u x v
  rw [add_mul, one_mul, mul_assoc (S.ψ _), h, mul_zero, zero_add] at h1
  have h2 := S.ψ_sq_eq u x v
  have h3 : S.y (u.length + 1) * S.ψ u.length * S.e (u ++ x :: x :: v) * S.ψ u.length
      = S.ψ u.length * S.e (u ++ x :: x :: v) := by
    rw [h1, S.ψ_e]
  have h4 : S.ψ u.length * S.e (u ++ x :: x :: v) = 0 := by
    rw [← h3, mul_assoc _ (S.e _), ← S.ψ_e, ← mul_assoc, mul_assoc (S.y _), mul_assoc (S.y _), h2,
      mul_zero]
  rw [← h1, mul_assoc, h4, mul_zero]

/-- A braid word `c, d, c` with adjacent `c, d` gives `0` when equal neighbours do. -/
theorem e_braid {a v : List ℤ} {c d : ℤ} (hcd : d = c + 1 ∨ c = d + 1)
    (h1 : S.e (a ++ c :: c :: d :: v) = 0) (h2 : S.e (a ++ d :: c :: c :: v) = 0) :
    S.e (a ++ c :: d :: c :: v) = 0 := by
  have e1 : S.ψ a.length * S.e (a ++ c :: d :: c :: v) = 0 := by rw [S.ψ_e, h2, zero_mul]
  have e2 : S.ψ (a.length + 1) * S.e (a ++ c :: d :: c :: v) = 0 := by
    have := S.ψ_e (a ++ [c]) d c v
    simp only [List.length_append, List.length_singleton, List.append_assoc,
      List.singleton_append] at this
    rw [this, h1, zero_mul]
  rcases hcd with rfl | rfl
  · have h := S.braid_up a c v
    rw [mul_assoc, e1, mul_zero, add_mul, one_mul, mul_assoc, e2, mul_zero, zero_add] at h
    exact h.symm
  · have h := S.braid_down a d v
    rw [mul_assoc, e1, mul_zero, sub_mul, one_mul, mul_assoc, e2, mul_zero, zero_sub] at h
    exact neg_eq_zero.1 h.symm

/-- The two facts, by induction on the place `u.length` of the letter `x`: the word gives `0` if `x`
cannot follow `u`, and the dot at `x` gives `0`. -/
theorem main (m : ℕ) : ∀ (u : List ℤ) (x : ℤ) (v : List ℤ), u.length = m →
    (¬ CanAdd u x → S.e (u ++ x :: v) = 0) ∧ S.y m * S.e (u ++ x :: v) = 0 := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
  intro u z v hu
  rcases List.eq_nil_or_concat u with rfl | ⟨u, x, rfl⟩
  · obtain rfl : m = 0 := hu.symm
    rw [List.nil_append]
    by_cases hx : z = 0
    · subst hx
      exact ⟨fun h => absurd (by decide) h, S.cyclotomic v⟩
    · rw [S.cyclotomic_ne z v hx]; simp
  obtain rfl : m = u.length + 1 := by simpa using hu.symm
  rw [List.concat_eq_append, List.append_assoc, List.singleton_append]
  -- equal letters next to each other
  have heq : ∀ (a : List ℤ) (c : ℤ) (w : List ℤ), a.length < u.length + 1 →
      S.e (a ++ c :: c :: w) = 0 := fun a c w ha => S.e_equal_of_y (ih _ ha a c (c :: w) rfl).2
  have hbr : ∀ (a : List ℤ) (c d : ℤ) (w : List ℤ), a.length < u.length → (d = c + 1 ∨ c = d + 1) →
      S.e (a ++ c :: d :: c :: w) = 0 := fun a c d w ha hcd => by
    refine S.e_braid hcd (heq a c _ (by omega)) ?_
    have := heq (a ++ [d]) c w (by simp; omega)
    simpa using this
  have hu1 := fun w c => ih u.length (Nat.lt_succ_self _) u c w rfl
  by_cases hxa : CanAdd u x
  swap
  · rw [(hu1 _ _).1 hxa]; simp
  by_cases h0 : x = z
  · subst h0; rw [heq u x v (Nat.lt_succ_self _)]; simp
  by_cases hup : z = x + 1
  · subst hup
    refine ⟨fun hn => ?_, ?_⟩
    · have hc : config u (x + 1) = true := by
        by_contra hc
        refine hn ⟨?_, ?_⟩
        · rw [config_snoc, add_sub_cancel_right, if_pos rfl]
        · rw [config_snoc, if_neg (by omega), if_neg (by omega)]; simpa using hc
      obtain ⟨a, b, rfl, hb⟩ := exists_last u (x + 1)
        (by rw [add_sub_cancel_right]; exact hxa.2) hc
      rw [List.append_assoc, List.cons_append]
      refine S.e_move_far b hb ?_
      exact hbr (a ++ b) (x + 1) x v (by simp) (.inr rfl)
    · have h := S.ψ_sq_up u x v
      rw [S.ψ_sq_of_swap ((hu1 _ _).1 (not_canAdd_succ hxa)), sub_mul, (hu1 _ _).2, sub_zero] at h
      exact h.symm
  by_cases hdown : x = z + 1
  · subst hdown
    have hz : ¬ CanAdd u z := fun h => not_canAdd_succ h hxa
    refine ⟨fun hn => ?_, ?_⟩
    · have hz1 : config u z = true := by simpa using hxa.1
      have hc : config u (z - 1) = false := by
        by_contra hc
        refine hn ⟨?_, ?_⟩
        · rw [config_snoc, if_neg (by omega), if_neg (by omega)]; simpa using hc
        · rw [config_snoc, if_neg (by omega), if_pos (by omega)]
      obtain ⟨a, b, rfl, hb⟩ := exists_last u z hc hz1
      rw [List.append_assoc, List.cons_append]
      refine S.e_move_far b hb ?_
      exact hbr (a ++ b) z (z + 1) v (by simp) (.inl rfl)
    · have h := S.ψ_sq_down u z v
      rw [S.ψ_sq_of_swap ((hu1 _ _).1 hz), sub_mul, (hu1 _ _).2, zero_sub] at h
      exact neg_eq_zero.1 h.symm
  refine ⟨fun hn => ?_, ?_⟩
  · refine S.e_swap_far h0 hup hdown ((hu1 _ _).1 fun h => hn ?_)
    refine ⟨?_, ?_⟩
    · rw [config_snoc, if_neg (by omega), if_neg (by omega)]; exact h.1
    · rw [config_snoc, if_neg (Ne.symm h0), if_neg (by omega)]; exact h.2
  · rw [← S.ψ_sq_far u x z v h0 hup hdown, mul_assoc, S.ψ_e, ← mul_assoc, ← mul_assoc,
      S.y_ψ_ne u z x v (Ne.symm h0), mul_assoc (S.ψ _), (hu1 _ _).2, mul_zero, zero_mul]

/-- **Only admissible words survive.** -/
theorem e_eq_zero {i : List ℤ} (h : ¬ Admissible i) : S.e i = 0 := by
  unfold Admissible at h
  push_neg at h
  obtain ⟨u, x, v, rfl, hx⟩ := h
  exact (S.main _ u x v rfl).1 hx

/-- **Every dot vanishes.** -/
theorem y_mul_e {r : ℕ} {i : List ℤ} (hr : r < i.length) : S.y r * S.e i = 0 := by
  have h := (S.main r (i.take r) i[r] (i.drop (r + 1)) (by simp; omega)).2
  rwa [List.getElem_cons_drop, List.take_append_drop] at h

/-- Words with two equal letters in a row vanish. -/
theorem e_equal (u v : List ℤ) (x : ℤ) : S.e (u ++ x :: x :: v) = 0 :=
  S.e_equal_of_y (S.main _ u x (x :: v) rfl).2

/-- **The crossing of adjacent letters vanishes.** -/
theorem ψ_mul_e_adjacent (u v : List ℤ) {x z : ℤ} (h : z = x + 1 ∨ x = z + 1) :
    S.ψ u.length * S.e (u ++ x :: z :: v) = 0 := by
  by_cases hx : CanAdd u x
  · have hz : ¬ CanAdd u z := by
      rcases h with rfl | rfl
      · exact not_canAdd_succ hx
      · exact fun h => not_canAdd_succ h hx
    rw [S.ψ_e, (S.main _ u z (x :: v) rfl).1 hz, zero_mul]
  · rw [(S.main _ u x (z :: v) rfl).1 hx, mul_zero]

end LevelOneKLR

end MathlibExt.KLR
