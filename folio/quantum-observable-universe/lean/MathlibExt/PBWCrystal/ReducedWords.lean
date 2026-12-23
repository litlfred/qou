import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.Order.Group.PosPart
import Mathlib.Algebra.Order.Pi
import Mathlib.Algebra.Order.Module.Defs
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Data.Pi.Interval
import Mathlib.Data.Int.Interval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Logic.Relation

/-!
# Reduced words in simply laced finite type

Let `A = (a_{ij})` be a symmetric family of integers with `a_{ii} = 2`, all other entries `0` or `−1`, and a positive definite
form `(v, w) = ∑ v_i a_{ij} w_j` (`FinADE`). The simple reflection `s_i(v) = v − (α_i, v) α_i` acts on `ℤ^I`, and a word
`(i₁, …, i_r)` acts by `s_{i₁} ⋯ s_{i_r}` (`act`). The word is reduced if no shorter word acts in the same way (`Red`).

* `sign`: a vector with `(v, v) = 2` has all coordinates `≥ 0` or all `≤ 0`. If `v = v⁺ − v⁻` with both parts nonzero,
  then `(v⁺, v⁻) ≤ 0` and the form is even, so `(v, v) ≥ 4`.
* `exch` (exchange): if `w(α_j)` is not positive, `w s_j` has a word that is one letter shorter.
* `red_snoc`: `l ++ [j]` is reduced exactly when `l` is reduced and `l(α_j) ≥ 0`.
* `matsumoto` (Matsumoto, Tits): two reduced words of the same element are related by moves `ij ↔ ji` (`a_{ij} = 0`)
  and `iji ↔ jij` (`a_{ij} = −1`).
* `exists_long`: every reduced word is the beginning of a word of the longest element (`Long`), and `long_unique`: all these
  words act in the same way.

-- Ref: Humphreys, *Reflection groups and Coxeter groups*, §1.4–1.8; Matsumoto 1964; Tits 1969
-/

namespace QuantumWeight.PBWCrystal.Weyl

open Finset

variable {I : Type*} [Fintype I] [DecidableEq I]

/-- The linear map `v ↦ (∑_j a_{ij} v_j)_i`. -/
def op (A : I → I → ℤ) : Module.End ℤ (I → ℤ) := LinearMap.pi fun i => ∑ j, A i j • LinearMap.proj j

omit [DecidableEq I] in
theorem op_apply (A : I → I → ℤ) (v : I → ℤ) (i : I) : op A v i = ∑ j, A i j * v j := by simp [op]

/-- The bilinear form `(v, w) = ∑ v_i a_{ij} w_j`. -/
def form (A : I → I → ℤ) : (I → ℤ) →ₗ[ℤ] (I → ℤ) →ₗ[ℤ] ℤ :=
  LinearMap.mk₂ ℤ (fun v w => ∑ i, v i * op A w i) (fun _ _ _ => by simp [add_mul, sum_add_distrib]) (fun _ _ _ => by simp [mul_sum, mul_assoc])
    (fun _ _ _ => by simp [mul_add, sum_add_distrib]) fun _ _ _ => by simp only [map_smul, Pi.smul_apply, smul_eq_mul, mul_sum, mul_left_comm]

@[inherit_doc] scoped notation:72 v:73 " ⬝[" A "] " w:73 => form A v w

omit [DecidableEq I] in
theorem form_apply (A : I → I → ℤ) (v w : I → ℤ) : v ⬝[A] w = ∑ i, v i * ∑ j, A i j * w j := by simp [form, op_apply]

/-- Simply laced and positive definite. -/
structure FinADE (A : I → I → ℤ) : Prop where
  diag : ∀ i, A i i = 2
  symm : ∀ i j, A i j = A j i
  off : ∀ i j, i ≠ j → A i j = 0 ∨ A i j = -1
  pos : ∀ v : I → ℤ, v ≠ 0 → 0 < v ⬝[A] v

/-- The simple root `α_i`. -/
abbrev e (i : I) : I → ℤ := Pi.single i 1

variable (A : I → I → ℤ)

/-- The simple reflection. -/
def s (i : I) : (I → ℤ) →ₗ[ℤ] (I → ℤ) where
  toFun v := v - op A v i • e i
  map_add' v w := by rw [map_add, Pi.add_apply]; module
  map_smul' c v := by rw [map_smul, Pi.smul_apply, RingHom.id_apply, smul_eq_mul]; module

theorem s_apply (i : I) (v : I → ℤ) : s A i v = v - op A v i • e i := rfl

/-- The action of a word. -/
def act : List I → (I → ℤ) →ₗ[ℤ] (I → ℤ)
  | [] => LinearMap.id
  | i :: l => s A i ∘ₗ act l

@[simp] theorem act_nil : act A [] = LinearMap.id := rfl
theorem act_cons (i : I) (l : List I) : act A (i :: l) = s A i ∘ₗ act A l := rfl
theorem act_append (l m : List I) : act A (l ++ m) = act A l ∘ₗ act A m := by
  induction l with
  | nil => rfl
  | cons i l ih => rw [List.cons_append, act_cons, ih, act_cons]; rfl
theorem act_snoc (l : List I) (j : I) : act A (l ++ [j]) = act A l ∘ₗ s A j := by rw [act_append]; rfl

/-- No shorter word acts in the same way. -/
def Red (l : List I) : Prop := ∀ l', act A l' = act A l → l.length ≤ l'.length

/-- A reduced word that no letter can extend. -/
def Long (l : List I) : Prop := Red A l ∧ ∀ j, ¬0 ≤ act A l (e j)

/-- One braid move. -/
inductive Move : List I → List I → Prop
  | two (u v : List I) (i j : I) (hij : i ≠ j) (h : A i j = 0) : Move (u ++ [i, j] ++ v) (u ++ [j, i] ++ v)
  | three (u v : List I) (i j : I) (h : A i j = -1) : Move (u ++ [i, j, i] ++ v) (u ++ [j, i, j] ++ v)

/-- A sequence of braid moves. -/
abbrev Braid : List I → List I → Prop := Relation.ReflTransGen (Move A)

variable {A}

omit [Fintype I] [DecidableEq I] in
theorem Move.snoc {l m : List I} (h : Move A l m) (x : I) : Move A (l ++ [x]) (m ++ [x]) := by
  cases h with
  | two u v i j hij h => simpa using Move.two u (v ++ [x]) i j hij h
  | three u v i j h => simpa using Move.three u (v ++ [x]) i j h
omit [Fintype I] [DecidableEq I] in
theorem Braid.snoc {l m : List I} (h : Braid A l m) (x : I) : Braid A (l ++ [x]) (m ++ [x]) :=
  Relation.ReflTransGen.lift (· ++ [x]) (fun _ _ h => h.snoc x) h

theorem Red.left {l m : List I} (h : Red A (l ++ m)) : Red A l := fun l' h' => by
  have := h (l' ++ m) (by rw [act_append, act_append, h']); simpa using this
theorem Red.right {l m : List I} (h : Red A (l ++ m)) : Red A m := fun l' h' => by
  have := h (l ++ l') (by rw [act_append, act_append, h']); simpa using this
theorem Red.congr {l m : List I} (h : Red A l) (ha : act A m = act A l) (hl : m.length = l.length) : Red A m :=
  fun l' h' => hl ▸ h l' (h'.trans ha)
theorem red_nil : Red A ([] : List I) := fun _ _ => Nat.zero_le _
theorem exists_red (l : List I) : ∃ l', Red A l' ∧ act A l' = act A l := by
  induction hn : l.length using Nat.strong_induction_on generalizing l with
  | _ n ih =>
    by_cases h : Red A l
    · exact ⟨l, h, rfl⟩
    · rw [Red] at h; push_neg at h
      obtain ⟨m, h1, h2⟩ := h
      obtain ⟨l', h3, h4⟩ := ih _ (hn ▸ h2) m rfl
      exact ⟨l', h3, h4.trans h1⟩

namespace FinADE

variable (H : FinADE A)
include H

omit [DecidableEq I] in
theorem comm (v w : I → ℤ) : v ⬝[A] w = w ⬝[A] v := by
  rw [form_apply, form_apply]
  simp only [mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by rw [H.symm j i]; ring

omit H in
theorem e_dot (i : I) (w : I → ℤ) : e i ⬝[A] w = op A w i := by simp [form, e, Pi.single_apply]
theorem dot_e (i : I) (w : I → ℤ) : w ⬝[A] e i = op A w i := by rw [H.comm, e_dot]
omit H in
theorem mul_e (i j : I) : op A (e j) i = A i j := by simp [op_apply, e, Pi.single_apply]

theorem s_form (i : I) (v w : I → ℤ) : s A i v ⬝[A] s A i w = v ⬝[A] w := by
  simp only [s_apply, map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply,
    H.dot_e, e_dot, mul_e, H.diag, smul_eq_mul]
  ring

theorem act_form (l : List I) (v w : I → ℤ) : act A l v ⬝[A] act A l w = v ⬝[A] w := by
  induction l with
  | nil => rfl
  | cons i l ih => rw [act_cons, LinearMap.comp_apply, LinearMap.comp_apply, H.s_form, ih]

theorem s_s (i : I) : s A i ∘ₗ s A i = LinearMap.id := by
  refine LinearMap.ext fun v => ?_
  simp only [LinearMap.comp_apply, s_apply, map_sub, map_smul, mul_e, H.diag, LinearMap.id_apply]
  module

theorem act_reverse (l : List I) : act A l ∘ₗ act A l.reverse = LinearMap.id := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    rw [List.reverse_cons, act_snoc, act_cons]
    calc _ = s A i ∘ₗ (act A l ∘ₗ act A l.reverse) ∘ₗ s A i := rfl
      _ = _ := by rw [ih]; exact H.s_s i

theorem act_reverse_eq {l m : List I} (h : act A l = act A m) : act A l.reverse = act A m.reverse := by
  have h1 := H.act_reverse l
  have h2 := H.act_reverse m.reverse
  rw [List.reverse_reverse] at h2
  calc act A l.reverse = (act A m.reverse ∘ₗ act A m) ∘ₗ act A l.reverse := by rw [h2]; rfl
    _ = act A m.reverse ∘ₗ (act A l ∘ₗ act A l.reverse) := by rw [h]; rfl
    _ = _ := by rw [h1]; rfl

theorem red_reverse {l : List I} (h : Red A l) : Red A l.reverse := fun m hm => by
  have := h m.reverse (by rw [H.act_reverse_eq hm, List.reverse_reverse])
  simpa using this

/-! ### Signs of roots -/

theorem even (v : I → ℤ) : Even (v ⬝[A] v) := by
  have : v = ∑ i, v i • e i := by
    funext j; simp [e, Finset.sum_apply, Pi.single_apply]
  rw [this]
  refine Finset.sum_induction _ (fun v => Even (v ⬝[A] v)) ?_ ⟨0, by simp⟩ ?_
  · rintro v w ⟨a, ha⟩ ⟨b, hb⟩
    refine ⟨a + b + v ⬝[A] w, ?_⟩
    simp only [map_add, LinearMap.add_apply]; rw [ha, hb, H.comm w v]; ring
  · intro i _
    refine ⟨v i * v i, ?_⟩
    rw [map_smul, map_smul, LinearMap.smul_apply, e_dot, mul_e, H.diag, smul_eq_mul, smul_eq_mul]; ring

theorem two_le {v : I → ℤ} (h : v ≠ 0) : 2 ≤ v ⬝[A] v := by
  have := H.pos v h
  obtain ⟨a, ha⟩ := H.even v
  omega

/-- **Every root is positive or negative.** -/
theorem sign {v : I → ℤ} (h : v ⬝[A] v = 2) : 0 ≤ v ∨ v ≤ 0 := by
  by_contra hc
  rw [not_or] at hc
  have h1 : v⁺ ≠ 0 := fun h0 => hc.2 (posPart_eq_zero.1 h0)
  have h2 : v⁻ ≠ 0 := fun h0 => hc.1 (negPart_eq_zero.1 h0)
  have h3 : v⁺ ⬝[A] v⁻ ≤ 0 := by
    rw [form_apply]
    refine Finset.sum_nonpos fun i _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_nonpos fun j _ => ?_
    have p1 : 0 ≤ v⁺ i := posPart_nonneg v i
    have p2 : 0 ≤ v⁻ j := negPart_nonneg v j
    by_cases hij : i = j
    · subst hij
      have : v⁺ i = 0 ∨ v⁻ i = 0 := by
        rcases le_total 0 (v i) with h | h
        · right; rw [Pi.negPart_apply]; exact negPart_eq_zero.2 h
        · left; rw [Pi.posPart_apply]; exact posPart_eq_zero.2 h
      rcases this with h | h <;> simp [h]
    · rcases H.off i j hij with h | h <;> rw [h]
      · simp
      · have := mul_nonneg p1 p2
        rw [neg_one_mul, mul_neg]; exact neg_nonpos.2 this
  have h4 := H.two_le h1
  have h5 := H.two_le h2
  have h6 : v ⬝[A] v = v⁺ ⬝[A] v⁺ + v⁻ ⬝[A] v⁻ - 2 * (v⁺ ⬝[A] v⁻) := by
    conv_lhs => rw [← posPart_sub_negPart v]
    simp only [map_sub, LinearMap.sub_apply]; rw [H.comm v⁻ v⁺]; ring
  omega

theorem root (l : List I) (j : I) : act A l (e j) ⬝[A] act A l (e j) = 2 := by
  rw [H.act_form, e_dot, mul_e, H.diag]

/-- `s_i` changes the sign of no positive root except `α_i`. -/
theorem eq_of_s {v : I → ℤ} (h : v ⬝[A] v = 2) {i : I} (h0 : 0 ≤ v) (h1 : ¬0 ≤ s A i v) : v = e i := by
  have h2 := (H.sign (v := s A i v) (by rw [H.s_form, h])).resolve_left h1
  have h3 : v = v i • e i := by
    funext j
    by_cases hj : j = i
    · subst hj; simp [e]
    · have a1 := h2 j
      have a2 := h0 j
      simp only [s_apply, Pi.sub_apply, Pi.smul_apply, e, Pi.single_apply, hj, if_false, smul_zero, sub_zero, Pi.zero_apply] at a1 a2 ⊢
      omega
  have h4 : v i * v i = 1 := by
    rw [h3, map_smul, map_smul, LinearMap.smul_apply, e_dot, mul_e, H.diag, smul_eq_mul, smul_eq_mul] at h
    have : v i * v i * 2 = 2 := by rw [mul_assoc]; exact h
    omega
  have h5 : v i = 1 := by have := h0 i; simp only [Pi.zero_apply] at this; clear h1 h2; nlinarith
  rw [h3, h5, one_smul]

/-! ### Exchange -/

omit [Fintype I] H in
theorem e_nonneg (j : I) : 0 ≤ e j := by
  intro i; by_cases h : i = j <;> simp [e, Pi.single_apply, h]

theorem conj {l : List I} {i j : I} (h : act A l (e j) = e i) : s A i ∘ₗ act A l = act A l ∘ₗ s A j := by
  refine LinearMap.ext fun v => ?_
  have : op A (act A l v) i = op A v j := by rw [← e_dot, ← h, H.act_form, e_dot]
  rw [LinearMap.comp_apply, LinearMap.comp_apply, s_apply, s_apply, this, map_sub, map_smul, h]

/-- **Exchange.** -/
theorem exch (l : List I) (j : I) (h : ¬0 ≤ act A l (e j)) :
    ∃ l', l'.length + 1 = l.length ∧ act A l' = act A l ∘ₗ s A j := by
  induction l with
  | nil => exact absurd (e_nonneg j) h
  | cons i l ih =>
    by_cases h1 : 0 ≤ act A l (e j)
    · have h2 := H.eq_of_s (H.root l j) h1 h
      refine ⟨l, rfl, ?_⟩
      rw [act_cons, LinearMap.comp_assoc, ← H.conj h2, ← LinearMap.comp_assoc, H.s_s]; rfl
    · obtain ⟨l', h2, h3⟩ := ih h1
      exact ⟨i :: l', by simp [h2], by rw [act_cons, h3, act_cons]; rfl⟩

theorem s_e (j : I) : s A j (e j) = -e j := by rw [s_apply, mul_e, H.diag]; module

theorem red_snoc {l : List I} {j : I} : Red A (l ++ [j]) ↔ Red A l ∧ 0 ≤ act A l (e j) := by
  constructor
  · intro h
    refine ⟨h.left, ?_⟩
    by_contra h1
    obtain ⟨l', h2, h3⟩ := H.exch l j h1
    have := h l' (by rw [h3, act_snoc])
    simp at this; omega
  · rintro ⟨h, h1⟩ l' h2
    by_contra h3
    have h4 : act A l' (e j) = -act A l (e j) := by rw [h2, act_snoc, LinearMap.comp_apply, H.s_e, map_neg]
    have h5 : ¬0 ≤ act A l' (e j) := by
      intro h6
      rw [h4] at h6
      have h7 : act A l (e j) = 0 := le_antisymm (neg_nonneg.1 h6) h1
      have := H.root l j
      rw [h7] at this; simp at this
    obtain ⟨m, h6, h7⟩ := H.exch l' j h5
    have := h m (by rw [h7, h2, act_snoc, LinearMap.comp_assoc, H.s_s]; rfl)
    simp at h3; omega

/-- A reduced word that sends `α_j` to a negative root can be changed to end in `j`. -/
theorem descend {l : List I} (hl : Red A l) {j : I} (h : ¬0 ≤ act A l (e j)) :
    ∃ l', Red A (l' ++ [j]) ∧ act A (l' ++ [j]) = act A l ∧ (l' ++ [j]).length = l.length := by
  obtain ⟨l', h1, h2⟩ := H.exch l j h
  have h3 : act A (l' ++ [j]) = act A l := by rw [act_snoc, h2, LinearMap.comp_assoc, H.s_s]; rfl
  have h4 : (l' ++ [j]).length = l.length := by simp [h1]
  exact ⟨l', hl.congr h3 h4, h3, h4⟩

theorem nonneg_iff_not {l : List I} {j : I} : ¬0 ≤ act A l (e j) ↔ 0 ≤ -act A l (e j) := by
  constructor
  · intro h; exact neg_nonneg.2 ((H.sign (H.root l j)).resolve_left h)
  · intro h h1
    have h2 : act A l (e j) = 0 := le_antisymm (neg_nonneg.1 h) h1
    have := H.root l j
    rw [h2] at this; simp at this

/-! ### Rank two -/

set_option linter.unusedSectionVars false in
theorem s_zero {i j : I} (h : A i j = 0) : s A i (e j) = e j := by rw [s_apply, mul_e, h]; module
set_option linter.unusedSectionVars false in
theorem s_one {i j : I} (h : A i j = -1) : s A i (e j) = e j + e i := by rw [s_apply, mul_e, h]; module
theorem ss_one {i j : I} (h : A i j = -1) : s A i (s A j (e i)) = e j := by
  rw [H.s_one ((H.symm j i).trans h), map_add, H.s_e, H.s_one h]; abel
theorem s_comm {i j : I} (h : A i j = 0) : s A i ∘ₗ s A j = s A j ∘ₗ s A i :=
  H.conj (l := [j]) (j := i) (H.s_zero ((H.symm j i).trans h))
theorem s_braid {i j : I} (h : A i j = -1) : s A i ∘ₗ s A j ∘ₗ s A i = s A j ∘ₗ s A i ∘ₗ s A j := by
  have := H.conj (l := [i, j]) (i := j) (j := i) (H.ss_one h)
  exact this.symm

theorem Move.act {l m : List I} (h : Move A l m) : act A l = act A m ∧ l.length = m.length := by
  cases h with
  | two u v i j hij h =>
    refine ⟨?_, by simp⟩
    rw [act_append, act_append, act_append, act_append]
    congr 2; exact H.s_comm h
  | three u v i j h =>
    refine ⟨?_, by simp⟩
    rw [act_append, act_append, act_append, act_append]
    congr 2; exact H.s_braid h

theorem _root_.QuantumWeight.PBWCrystal.Weyl.Braid.act {l m : List I} (h : Braid A l m) :
    act A l = act A m ∧ l.length = m.length := by
  induction h with
  | refl => exact ⟨rfl, rfl⟩
  | tail _ h ih => exact ⟨ih.1.trans (Move.act H h).1, ih.2.trans (Move.act H h).2⟩

/-- **Matsumoto's theorem** in simply laced finite type: reduced words of the same element are related by braid moves. -/
theorem matsumoto {l m : List I} (hl : Red A l) (hm : Red A m) (h : act A l = act A m) : Braid A l m := by
  induction hn : l.length using Nat.strong_induction_on generalizing l m with
  | _ n ih =>
  have hlen : l.length = m.length := le_antisymm (hl m h.symm) (hm l h)
  rcases l.eq_nil_or_concat with rfl | ⟨u, a, rfl⟩
  · have : m = [] := List.eq_nil_of_length_eq_zero (by simpa using hlen.symm)
    subst this; exact .refl
  rcases m.eq_nil_or_concat with rfl | ⟨v, b, rfl⟩
  · simp at hlen
  simp only [List.concat_eq_append] at *
  have hlu : u.length + 1 = n := by simpa using hn
  have hlv : v.length + 1 = n := by rw [← hn, hlen]; simp
  have cancel : ∀ x y : List I, ∀ c, act A (x ++ [c]) = act A (y ++ [c]) → act A x = act A y := by
    intro x y c h
    have := congrArg (· ∘ₗ s A c) h
    simpa only [act_snoc, LinearMap.comp_assoc, H.s_s, LinearMap.comp_id] using this
  by_cases hab : a = b
  · subst hab
    exact (ih u.length (by omega) hl.left hm.left (cancel _ _ _ h) rfl).snoc a
  -- the element sends both simple roots to negative roots
  have wa : 0 ≤ act A u (e a) := (H.red_snoc.1 hl).2
  have wb : 0 ≤ act A v (e b) := (H.red_snoc.1 hm).2
  have hu : act A u = act A (v ++ [b]) ∘ₗ s A a := by
    rw [← h, act_snoc, LinearMap.comp_assoc, H.s_s]; rfl
  have nb : act A (u ++ [a]) (e b) = -act A v (e b) := by
    rw [h, act_snoc, LinearMap.comp_apply, H.s_e, map_neg]
  have na : act A (u ++ [a]) (e a) = -act A u (e a) := by
    rw [act_snoc, LinearMap.comp_apply, H.s_e, map_neg]
  rcases H.off a b hab with h0 | h0
  · have h1 : ¬0 ≤ act A u (e b) := by
      rw [H.nonneg_iff_not]
      have : act A u (e b) = act A (u ++ [a]) (e b) := by rw [act_snoc, LinearMap.comp_apply, H.s_zero h0]
      rw [this, nb, neg_neg]; exact wb
    obtain ⟨x, x1, x2, x3⟩ := H.descend hl.left h1
    have r1 := (ih u.length (by omega) hl.left x1 x2.symm rfl).snoc a
    have r2 : Move A (x ++ [b] ++ [a]) (x ++ [a] ++ [b]) := by
      simpa using Move.two (A := A) x [] b a (Ne.symm hab) ((H.symm b a).trans h0)
    have x4 : Red A (x ++ [b] ++ [a]) := hl.congr (r1.act H).1.symm (r1.act H).2.symm
    have x5 : Red A (x ++ [a] ++ [b]) := x4.congr (Move.act H r2).1.symm (Move.act H r2).2.symm
    have x6 : act A (x ++ [a]) = act A v :=
      cancel _ _ b (by rw [← (Move.act H r2).1, ← (r1.act H).1, h])
    have r3 := (ih (x ++ [a]).length (by simp at x3 ⊢; omega) x5.left hm.left x6 rfl).snoc b
    exact (r1.tail r2).trans r3
  · have h1 : ¬0 ≤ act A u (e b) := by
      rw [H.nonneg_iff_not]
      have : -act A u (e b) = act A v (e b) + act A u (e a) := by
        have h2 : act A (u ++ [a]) (e b) = act A u (e b) + act A u (e a) := by
          rw [act_snoc, LinearMap.comp_apply, H.s_one h0, map_add]
        have h3 := nb.symm.trans h2
        rw [← neg_eq_iff_eq_neg.2 h3.symm]; abel
      rw [this]; exact add_nonneg wb wa
    obtain ⟨y, y1, y2, y3⟩ := H.descend hl.left h1
    have h2 : ¬0 ≤ act A y (e a) := by
      rw [H.nonneg_iff_not]
      have : act A y (e a) = -act A v (e b) := by
        rw [← nb, act_snoc, ← y2, act_snoc, LinearMap.comp_apply, LinearMap.comp_apply,
          H.ss_one ((H.symm b a).trans h0)]
      rw [this, neg_neg]; exact wb
    obtain ⟨x, x1, x2, x3⟩ := H.descend y1.left h2
    have z1 : Red A (x ++ [a] ++ [b]) := y1.congr (by rw [act_snoc, x2, act_snoc]) (by simpa using x3)
    have z2 : act A (x ++ [a] ++ [b]) = act A u := by rw [act_snoc, x2, ← act_snoc, y2]
    have r1 := (ih u.length (by omega) hl.left z1 z2.symm rfl).snoc a
    have r2 : Move A (x ++ [a] ++ [b] ++ [a]) (x ++ [b] ++ [a] ++ [b]) := by
      simpa using Move.three (A := A) x [] a b h0
    have x4 : Red A (x ++ [a] ++ [b] ++ [a]) := hl.congr (r1.act H).1.symm (r1.act H).2.symm
    have x5 : Red A (x ++ [b] ++ [a] ++ [b]) := x4.congr (Move.act H r2).1.symm (Move.act H r2).2.symm
    have x6 : act A (x ++ [b] ++ [a]) = act A v :=
      cancel _ _ b (by rw [← (Move.act H r2).1, ← (r1.act H).1, h])
    have r3 := (ih (x ++ [b] ++ [a]).length (by simp at x3 y3 ⊢; omega) x5.left hm.left x6 rfl).snoc b
    exact (r1.tail r2).trans r3

/-! ### The longest element -/

/-- There are finitely many roots. -/
theorem finite_roots : {v : I → ℤ | v ⬝[A] v = 2}.Finite := by
  -- `D_i α_i` lies in the image of `A` for some `D_i ≠ 0`, because `|I| + 1` vectors of `ℤ^I` are dependent
  have hd : ∀ i, ∃ (D : ℤ) (u : I → ℤ), D ≠ 0 ∧ op A u = D • e i := by
    intro i
    have h1 : ¬LinearIndependent ℤ (fun o : Option I => o.elim (e i) fun j => op A (e j)) := fun h => by
      have := h.fintype_card_le_finrank
      simp at this
    obtain ⟨g, h2, h3⟩ := Fintype.not_linearIndependent_iff.1 h1
    rw [Fintype.sum_option] at h2
    have h4 : op A (∑ j, g (some j) • e j) = -g none • e i := by
      rw [map_sum, neg_smul, eq_neg_iff_add_eq_zero, add_comm]
      simpa only [map_smul, Option.elim] using h2
    refine ⟨-g none, _, fun h5 => ?_, h4⟩
    rw [h5, zero_smul] at h4
    have h6 : (∑ j, g (some j) • e j) = 0 := by
      by_contra h7
      have := H.pos _ h7
      change 0 < ∑ j, _ * op A _ j at this
      rw [h4] at this
      simp at this
    obtain ⟨o, ho⟩ := h3
    refine ho ?_
    cases o with
    | none => omega
    | some j => have := congrFun h6 j; simpa [e, Finset.sum_apply, Pi.single_apply] using this
  -- Cauchy–Schwarz for an integral form
  have cs : ∀ v w : I → ℤ, (v ⬝[A] w) ^ 2 ≤ (v ⬝[A] v) * (w ⬝[A] w) := by
    intro v w
    by_cases hw : w = 0
    · subst hw; simp
    have h1 := H.pos w hw
    have h2 : 0 ≤ ((w ⬝[A] w) • v - (v ⬝[A] w) • w) ⬝[A] ((w ⬝[A] w) • v - (v ⬝[A] w) • w) := by
      by_cases h : (w ⬝[A] w) • v - (v ⬝[A] w) • w = 0
      · rw [h]; simp
      · exact (H.pos _ h).le
    simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul,
      H.comm w v] at h2
    by_contra h3
    nlinarith
  choose D u hD hu' using hd
  have hu : ∀ i v, v ⬝[A] u i = D i * v i := by
    intro i v
    change ∑ j, v j * op A (u i) j = _
    rw [hu']
    simp [e, Pi.single_apply, mul_comm]
  let N : I → ℤ := fun i => 2 * (u i ⬝[A] u i)
  refine (Set.finite_Icc (-N) N).subset fun v hv => ?_
  have hv' : v ⬝[A] v = 2 := hv
  have key : ∀ i, v i ^ 2 ≤ N i := by
    intro i
    have h1 := cs v (u i)
    rw [hu, hv'] at h1
    have h2 : 0 < D i ^ 2 := lt_of_le_of_ne (sq_nonneg _) (pow_ne_zero 2 (hD i)).symm
    calc v i ^ 2 ≤ D i ^ 2 * v i ^ 2 := by nlinarith [sq_nonneg (v i)]
      _ ≤ _ := by rw [← mul_pow]; exact h1
  constructor
  · intro i; have := key i; simp only [Pi.neg_apply]; nlinarith [sq_nonneg (v i + 1)]
  · intro i; exact (Int.le_self_sq (v i)).trans (key i)

/-- The lengths of reduced words are bounded. -/
theorem bounded : ∃ N, ∀ l, Red A l → l.length ≤ N := by
  have hfin : (Set.range (act A)).Finite := by
    have h1 : (Set.pi Set.univ fun _ : I => {v : I → ℤ | v ⬝[A] v = 2}).Finite :=
      Set.Finite.pi fun _ => H.finite_roots
    refine Set.Finite.of_finite_image (f := fun T j => T (e j)) (h1.subset ?_) ?_
    · rintro _ ⟨_, ⟨l, rfl⟩, rfl⟩ j -
      exact H.root l j
    · intro T _ T' _ h
      refine LinearMap.pi_ext' fun j => LinearMap.ext_ring ?_
      exact congrFun h j
  choose g hg using fun T : Set.range (act A) => T.2
  haveI := hfin.to_subtype
  haveI := Fintype.ofFinite (Set.range (act A))
  refine ⟨Finset.univ.sup fun T => (g T).length, fun l hl => ?_⟩
  exact (hl _ (hg ⟨_, l, rfl⟩)).trans (Finset.le_sup (f := fun T => (g T).length) (Finset.mem_univ _))

/-- **Every reduced word is the beginning of a reduced word of the longest element.** -/
theorem exists_long {u : List I} (hu : Red A u) : ∃ m, Long A (u ++ m) := by
  obtain ⟨N, hN⟩ := H.bounded
  induction hk : N - u.length generalizing u with
  | zero =>
    refine ⟨[], by simpa using hu, fun j hj => ?_⟩
    rw [List.append_nil] at hj
    have := hN _ (H.red_snoc.2 ⟨hu, hj⟩)
    simp at this; omega
  | succ k ih =>
    by_cases h : ∀ j, ¬0 ≤ act A u (e j)
    · exact ⟨[], by simpa using hu, by simpa using h⟩
    · push_neg at h
      obtain ⟨j, hj⟩ := h
      obtain ⟨m, hm⟩ := ih (H.red_snoc.2 ⟨hu, hj⟩) (by simp; omega)
      exact ⟨j :: m, by simpa using hm⟩

/-- A long word sends every nonzero nonnegative vector to a vector that is not nonnegative. -/
theorem long_neg {l : List I} (hl : Long A l) {v : I → ℤ} (hv : 0 ≤ v) : act A l v ≤ 0 := by
  have : v = ∑ i, v i • e i := by
    funext j; simp [e, Finset.sum_apply, Pi.single_apply]
  rw [this, map_sum]
  refine Finset.sum_nonpos fun i _ => ?_
  rw [map_smul]
  exact smul_nonpos_of_nonneg_of_nonpos (hv i) ((H.sign (H.root l i)).resolve_left (hl.2 i))

/-- Words with the same shortest length; the element of a long word `l` followed by the inverse of `m` is shorter by the
length of `m`. -/
theorem long_mul {l : List I} (hl : Long A l) (m : List I) (hm : Red A m) :
    ∃ x, x.length + m.length = l.length ∧ act A x = act A l ∘ₗ act A m.reverse := by
  induction m with
  | nil => exact ⟨l, rfl, rfl⟩
  | cons j m ih =>
    obtain ⟨x, h1, h2⟩ := ih (Red.right (l := [j]) hm)
    have h3 : Red A (m.reverse ++ [j]) := by simpa using H.red_reverse hm
    have h4 := (H.red_snoc.1 h3).2
    have h5 : ¬0 ≤ act A x (e j) := by
      intro h
      rw [h2, LinearMap.comp_apply] at h
      have h6 : act A l (act A m.reverse (e j)) = 0 := le_antisymm (H.long_neg hl h4) h
      have h7 := H.act_form l (act A m.reverse (e j)) (act A m.reverse (e j))
      rw [h6, H.root] at h7; simp at h7
    obtain ⟨y, h6, h7⟩ := H.exch x j h5
    refine ⟨y, by simp; omega, ?_⟩
    rw [h7, h2, List.reverse_cons, act_snoc]; rfl

/-- **The longest element is unique.** -/
theorem long_unique {l m : List I} (hl : Long A l) (hm : Long A m) : act A l = act A m := by
  obtain ⟨x, h1, h2⟩ := H.long_mul hl m hm.1
  obtain ⟨y, h3, -⟩ := H.long_mul hm l hl.1
  have : x = [] := List.eq_nil_of_length_eq_zero (by omega)
  subst this
  have h4 := H.act_reverse m.reverse
  rw [List.reverse_reverse] at h4
  calc act A l = act A l ∘ₗ (act A m.reverse ∘ₗ act A m) := by rw [h4]; rfl
    _ = (act A l ∘ₗ act A m.reverse) ∘ₗ act A m := rfl
    _ = _ := by rw [← h2]; rfl

theorem long_braid {l m : List I} (hl : Long A l) (hm : Long A m) : Braid A l m :=
  H.matsumoto hl.1 hm.1 (H.long_unique hl hm)

theorem _root_.QuantumWeight.PBWCrystal.Weyl.Long.congr {l m : List I} (hl : Long A l) (h : Braid A l m) : Long A m := by
  obtain ⟨h1, h2⟩ := h.act H
  exact ⟨hl.1.congr h1.symm h2.symm, fun j => by rw [← h1]; exact hl.2 j⟩

end FinADE

end QuantumWeight.PBWCrystal.Weyl
