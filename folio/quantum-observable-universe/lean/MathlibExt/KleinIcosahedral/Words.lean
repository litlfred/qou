/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.

# A₅ from Klein's generators and relations

Klein writes the sixty rotations of the icosahedron as
`Sᵃ Uᵉ` and `Sᵃ T Sᵇ Uᵉ` with `a, b` modulo 5 and `e` modulo 2.
This file proves the group theory behind that list.

* `KleinRel s t u`: the relations that `S`, `T`, `U` satisfy.
* `word_mulWord`: in any group with such elements the sixty words are closed under
  multiplication, by one rule that does not depend on the group.
* `exists_label`, `label_injective`: for the standard triple of permutations of five letters
  the sixty words are the sixty elements of `A₅`, each once.

Finite group theory only.
-/
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.FinCases

namespace KleinIcosahedral

open Equiv

/-- Klein's relations between the rotation `s` of order five, the half-turn `t`, and the
half-turn `u` that reverses `s` and commutes with `t`. -/
structure KleinRel {G : Type*} [Group G] (s t u : G) : Prop where
  s5 : s ^ 5 = 1
  t2 : t * t = 1
  u2 : u * u = 1
  us : u * s = s ^ 4 * u
  ut : u * t = t * u
  r1 : t * s * t = s * t * s ^ 4 * u
  r2 : t * s ^ 2 * t = s ^ 3 * t * s ^ 3
  r3 : t * s ^ 3 * t = s ^ 2 * t * s ^ 2
  r4 : t * s ^ 4 * t = s ^ 4 * t * s * u

/-- Labels of the sixty words: `(a, none, e)` is `sᵃ uᵉ` and `(a, some b, e)` is `sᵃ t sᵇ uᵉ`. -/
abbrev Label := ZMod 5 × Option (ZMod 5) × ZMod 2

section Word
variable {G : Type*} [Group G]

/-- `s` to a power taken modulo five. -/
def pow5 (s : G) (a : ZMod 5) : G := s ^ a.val
/-- `u` to a power taken modulo two. -/
def pow2 (u : G) (e : ZMod 2) : G := u ^ e.val

/-- The word with a given label. -/
def word (s t u : G) : Label → G
  | (a, none, e) => pow5 s a * pow2 u e
  | (a, some b, e) => pow5 s a * t * pow5 s b * pow2 u e

/-- Left multiplication by `s` on labels. -/
def lS : Label → Label
  | (a, m, e) => (1 + a, m, e)

/-- Left multiplication by `u` on labels. -/
def lU : Label → Label
  | (a, m, e) => (-a, m.map (fun b => -b), 1 + e)

/-- Left multiplication by `t` on labels. -/
def lT : Label → Label
  | (a, none, e) => (0, some a, e)
  | (a, some b, e) =>
    if a = 0 then (b, none, e)
    else if a = 1 then (1, some (4 - b), 1 + e)
    else if a = 2 then (3, some (3 + b), e)
    else if a = 3 then (2, some (2 + b), e)
    else (4, some (1 - b), 1 + e)

/-- Multiplication of labels. -/
def mulWord : Label → Label → Label
  | (a, none, e), y => lS^[a.val] (lU^[e.val] y)
  | (a, some b, e), y => lS^[a.val] (lT (lS^[b.val] (lU^[e.val] y)))

variable {s t u : G}

theorem pow5_add (h : KleinRel s t u) (a b : ZMod 5) : pow5 s (a + b) = pow5 s a * pow5 s b := by
  unfold pow5
  rw [← pow_add, ZMod.val_add, ← pow_mod_orderOf, ← pow_mod_orderOf s (a.val + b.val)]
  rw [Nat.mod_mod_of_dvd _ (orderOf_dvd_of_pow_eq_one h.s5)]

theorem pow2_add (h : KleinRel s t u) (a b : ZMod 2) : pow2 u (a + b) = pow2 u a * pow2 u b := by
  unfold pow2
  rw [← pow_add, ZMod.val_add, ← pow_mod_orderOf, ← pow_mod_orderOf u (a.val + b.val)]
  rw [Nat.mod_mod_of_dvd _ (orderOf_dvd_of_pow_eq_one (by rw [pow_two]; exact h.u2))]

@[simp] theorem pow5_zero : pow5 s 0 = 1 := by simp [pow5]
theorem pow5_one : pow5 s 1 = s := by
  show s ^ 1 = s
  simp
theorem pow5_two : pow5 s 2 = s ^ 2 := rfl
theorem pow5_three : pow5 s 3 = s ^ 3 := rfl
theorem pow5_four : pow5 s 4 = s ^ 4 := rfl
theorem pow2_one : pow2 u 1 = u := by
  show u ^ 1 = u
  simp

theorem pow5_neg (h : KleinRel s t u) (b : ZMod 5) : pow5 s (-b) = (pow5 s b)⁻¹ := by
  rw [eq_inv_iff_mul_eq_one, ← pow5_add h]
  simp

theorem u_pow5 (h : KleinRel s t u) (b : ZMod 5) : u * pow5 s b = pow5 s (-b) * u := by
  have h4 : s ^ 4 = s⁻¹ := by
    rw [eq_inv_iff_mul_eq_one, ← pow_succ]; exact h.s5
  have hc : u * s * u⁻¹ = s⁻¹ := by rw [h.us, h4]; group
  have := conj_pow (a := u) (b := s) (i := b.val)
  rw [hc] at this
  rw [pow5_neg h]
  unfold pow5
  rw [← inv_pow, this]
  group

theorem word_lS (h : KleinRel s t u) (x : Label) : word s t u (lS x) = s * word s t u x := by
  rcases x with ⟨a, _ | b, e⟩ <;> simp only [lS, word, pow5_add h, pow5_one, mul_assoc]

theorem word_lU (h : KleinRel s t u) (x : Label) : word s t u (lU x) = u * word s t u x := by
  rcases x with ⟨a, _ | b, e⟩ <;>
    simp only [lU, word, Option.map, pow2_add h, pow2_one]
  · rw [← mul_assoc, ← mul_assoc, u_pow5 h]
  · have e1 := u_pow5 h a
    have e2 := u_pow5 h b
    calc _ = pow5 s (-a) * t * (pow5 s (-b) * u) * pow2 u e := by group
      _ = pow5 s (-a) * (t * u) * pow5 s b * pow2 u e := by rw [← e2]; group
      _ = (pow5 s (-a) * u) * t * pow5 s b * pow2 u e := by rw [← h.ut]; group
      _ = _ := by rw [← e1]; group

theorem word_lT (h : KleinRel s t u) (x : Label) : word s t u (lT x) = t * word s t u x := by
  rcases x with ⟨a, _ | b, e⟩
  · simp only [lT, word, pow5_zero, one_mul, mul_assoc]
  · have e2 := u_pow5 h b
    have ha : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 := by revert a; decide
    rcases ha with rfl | rfl | rfl | rfl | rfl
    · show pow5 s b * pow2 u e = t * (pow5 s 0 * t * pow5 s b * pow2 u e)
      rw [pow5_zero, one_mul, ← mul_assoc, ← mul_assoc, h.t2, one_mul]
    · show pow5 s 1 * t * pow5 s (4 - b) * pow2 u (1 + e) = t * (pow5 s 1 * t * pow5 s b * pow2 u e)
      rw [sub_eq_add_neg, pow5_add h, pow2_add h, pow2_one, pow5_one, pow5_four]
      calc _ = s * t * s ^ 4 * (pow5 s (-b) * u) * pow2 u e := by group
        _ = (s * t * s ^ 4 * u) * pow5 s b * pow2 u e := by rw [← e2]; group
        _ = _ := by rw [← h.r1]; group
    · show pow5 s 3 * t * pow5 s (3 + b) * pow2 u e = t * (pow5 s 2 * t * pow5 s b * pow2 u e)
      rw [pow5_add h, pow5_three, pow5_two]
      calc _ = (s ^ 3 * t * s ^ 3) * pow5 s b * pow2 u e := by group
        _ = _ := by rw [← h.r2]; group
    · show pow5 s 2 * t * pow5 s (2 + b) * pow2 u e = t * (pow5 s 3 * t * pow5 s b * pow2 u e)
      rw [pow5_add h, pow5_three, pow5_two]
      calc _ = (s ^ 2 * t * s ^ 2) * pow5 s b * pow2 u e := by group
        _ = _ := by rw [← h.r3]; group
    · show pow5 s 4 * t * pow5 s (1 - b) * pow2 u (1 + e) = t * (pow5 s 4 * t * pow5 s b * pow2 u e)
      rw [sub_eq_add_neg, pow5_add h, pow2_add h, pow2_one, pow5_one, pow5_four]
      calc _ = s ^ 4 * t * s * (pow5 s (-b) * u) * pow2 u e := by group
        _ = (s ^ 4 * t * s * u) * pow5 s b * pow2 u e := by rw [← e2]; group
        _ = _ := by rw [← h.r4]; group

theorem word_lS_iterate (h : KleinRel s t u) (n : ℕ) (x : Label) :
    word s t u (lS^[n] x) = s ^ n * word s t u x := by
  induction n with
  | zero => simp
  | succ n ih => rw [Function.iterate_succ_apply', word_lS h, ih, pow_succ', mul_assoc]

theorem word_lU_iterate (h : KleinRel s t u) (n : ℕ) (x : Label) :
    word s t u (lU^[n] x) = u ^ n * word s t u x := by
  induction n with
  | zero => simp
  | succ n ih => rw [Function.iterate_succ_apply', word_lU h, ih, pow_succ', mul_assoc]

/-- The sixty words multiply by a rule on labels that is the same in every group. -/
theorem word_mulWord (h : KleinRel s t u) (x y : Label) :
    word s t u (mulWord x y) = word s t u x * word s t u y := by
  rcases x with ⟨a, _ | b, e⟩
  · simp only [mulWord, word_lS_iterate h, word_lU_iterate h]
    simp only [word, pow5, pow2, mul_assoc]
  · simp only [mulWord, word_lS_iterate h, word_lT h, word_lU_iterate h]
    simp only [word, pow5, pow2, mul_assoc]

end Word

/-- The five-cycle `i ↦ i + 1`. -/
def σ : Perm (Fin 5) := finRotate 5
/-- The double transposition `(1 3)(2 4)`. -/
def θ : Perm (Fin 5) := swap 1 3 * swap 2 4
/-- The double transposition `(1 4)(2 3)`. -/
def υ : Perm (Fin 5) := swap 1 4 * swap 2 3

theorem perm_rel : KleinRel σ θ υ := by
  constructor <;> decide

/-- The label of an even permutation. -/
theorem exists_label : ∀ g : Perm (Fin 5), Perm.sign g = 1 → ∃ x, word σ θ υ x = g := by
  decide +kernel

theorem label_injective : Function.Injective (word σ θ υ) := by
  have h : ∀ x y : Label, word σ θ υ x = word σ θ υ y → x = y := by decide +kernel
  exact fun x y => h x y

end KleinIcosahedral
