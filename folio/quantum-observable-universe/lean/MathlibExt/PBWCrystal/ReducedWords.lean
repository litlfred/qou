import MathlibExt.UqMinus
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
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Logic.Relation

/-!
# Reduced words in finite type

Let `C = (a_{ij})` be a Cartan matrix with symmetrizers `d_i`, and suppose that the form `(v, w) = ∑ v_i d_i a_{ij} w_j` is positive
definite (`PosDef`). The simple reflection `s_i(v) = v − (∑_j a_{ij} v_j) α_i` acts on `ℤ^I`, and a word `(i₁, …, i_r)` acts by
`s_{i₁} ⋯ s_{i_r}` (`act`). The word is reduced if no shorter word acts in the same way (`Red`).

* `sign`: every root has all coordinates `≥ 0` or all `≤ 0`. A root `v` of norm `2d` satisfies `d ∣ v_j d_j` for all `j` (`IsRoot`), and
  so do its positive and negative parts `v⁺`, `v⁻`. A vector with this property has norm in `2dℤ`. If both parts were nonzero, then
  `(v, v) = (v⁺, v⁺) + (v⁻, v⁻) − 2(v⁺, v⁻) ≥ 2d + 2d`.
* `exch` (exchange): if `w(α_j)` is not positive, `w s_j` has a word that is one letter shorter.
* `red_snoc`: `l ++ [j]` is reduced exactly when `l` is reduced and `l(α_j) ≥ 0`.
* `matsumoto` (Matsumoto, Tits): two reduced words of the same element are related by the braid moves of length 2, 3, 4 and 6 (`Move`).
  If a reduced word sends `α_a` and `α_b` to negative roots, an alternating word in `a`, `b` can be split off at its end (`strip`).
* `exists_long`: every reduced word is the beginning of a word of the longest element (`Long`), and `long_unique`: all these
  words act in the same way.

-- Ref: Humphreys, *Reflection groups and Coxeter groups*, §1.4–1.8, §2.9; Matsumoto 1964; Tits 1969
-/

namespace QuantumWeight.PBWCrystal.Weyl

open Finset

variable {I : Type*} [Fintype I]

/-- The linear map `v ↦ (∑_j a_{ij} v_j)_i`. -/
def op (C : SymmCartan I) : Module.End ℤ (I → ℤ) := LinearMap.pi fun i => ∑ j, C.A i j • LinearMap.proj j

theorem op_apply (C : SymmCartan I) (v : I → ℤ) (i : I) : op C v i = ∑ j, C.A i j * v j := by simp [op]

/-- The bilinear form `(v, w) = ∑ v_i d_i a_{ij} w_j`. -/
def form (C : SymmCartan I) : (I → ℤ) →ₗ[ℤ] (I → ℤ) →ₗ[ℤ] ℤ :=
  LinearMap.mk₂ ℤ (fun v w => ∑ i, v i * (C.d i * op C w i)) (fun _ _ _ => by simp [add_mul, sum_add_distrib])
    (fun _ _ _ => by simp [mul_sum, mul_assoc]) (fun _ _ _ => by simp [mul_add, sum_add_distrib])
    fun _ _ _ => by simp only [map_smul, Pi.smul_apply, smul_eq_mul, mul_sum, mul_left_comm]

@[inherit_doc] scoped notation:72 v:73 " ⬝[" C "] " w:73 => form C v w

theorem form_apply (C : SymmCartan I) (v w : I → ℤ) : v ⬝[C] w = ∑ i, v i * (C.d i * op C w i) := rfl

/-- The form of the Cartan matrix is positive definite: `C` has finite type. -/
def PosDef (C : SymmCartan I) : Prop := ∀ v : I → ℤ, v ≠ 0 → 0 < v ⬝[C] v

variable [DecidableEq I]

/-- The simple root `α_i`. -/
abbrev e (i : I) : I → ℤ := Pi.single i 1

variable (C : SymmCartan I)

/-- The simple reflection. -/
def s (i : I) : (I → ℤ) →ₗ[ℤ] (I → ℤ) where
  toFun v := v - op C v i • e i
  map_add' v w := by rw [map_add, Pi.add_apply]; module
  map_smul' c v := by rw [map_smul, Pi.smul_apply, RingHom.id_apply, smul_eq_mul]; module

theorem s_apply (i : I) (v : I → ℤ) : s C i v = v - op C v i • e i := rfl

/-- The action of a word. -/
def act : List I → (I → ℤ) →ₗ[ℤ] (I → ℤ)
  | [] => LinearMap.id
  | i :: l => s C i ∘ₗ act l

@[simp] theorem act_nil : act C [] = LinearMap.id := rfl
theorem act_cons (i : I) (l : List I) : act C (i :: l) = s C i ∘ₗ act C l := rfl
theorem act_append (l m : List I) : act C (l ++ m) = act C l ∘ₗ act C m := by
  induction l with
  | nil => rfl
  | cons i l ih => rw [List.cons_append, act_cons, ih, act_cons]; rfl
theorem act_snoc (l : List I) (j : I) : act C (l ++ [j]) = act C l ∘ₗ s C j := by rw [act_append]; rfl

/-- No shorter word acts in the same way. -/
def Red (l : List I) : Prop := ∀ l', act C l' = act C l → l.length ≤ l'.length

/-- A reduced word that no letter can extend. -/
def Long (l : List I) : Prop := Red C l ∧ ∀ j, ¬0 ≤ act C l (e j)

omit [Fintype I] [DecidableEq I] in
/-- One braid move. The words are written so that `i` is the long end of a double or triple bond. -/
inductive Move : List I → List I → Prop
  | two (u v : List I) (i j : I) (hij : i ≠ j) (h : C.A i j = 0) : Move (u ++ [i, j] ++ v) (u ++ [j, i] ++ v)
  | three (u v : List I) (i j : I) (h : C.A i j = -1) (h' : C.A j i = -1) : Move (u ++ [i, j, i] ++ v) (u ++ [j, i, j] ++ v)
  | four (u v : List I) (i j : I) (h : C.A i j = -1) (h' : C.A j i = -2) : Move (u ++ [i, j, i, j] ++ v) (u ++ [j, i, j, i] ++ v)
  | four' (u v : List I) (i j : I) (h : C.A i j = -1) (h' : C.A j i = -2) : Move (u ++ [j, i, j, i] ++ v) (u ++ [i, j, i, j] ++ v)
  | six (u v : List I) (i j : I) (h : C.A i j = -1) (h' : C.A j i = -3) :
      Move (u ++ [i, j, i, j, i, j] ++ v) (u ++ [j, i, j, i, j, i] ++ v)
  | six' (u v : List I) (i j : I) (h : C.A i j = -1) (h' : C.A j i = -3) :
      Move (u ++ [j, i, j, i, j, i] ++ v) (u ++ [i, j, i, j, i, j] ++ v)

/-- A sequence of braid moves. -/
abbrev Braid : List I → List I → Prop := Relation.ReflTransGen (Move C)

variable {C}

omit [Fintype I] [DecidableEq I] in
/-- Moves inside a longer word. -/
theorem Move.context {l m : List I} (h : Move C l m) (a b : List I) : Move C (a ++ l ++ b) (a ++ m ++ b) := by
  cases h with
  | two u v i j hij h => simpa using Move.two (a ++ u) (v ++ b) i j hij h
  | three u v i j h h' => simpa using Move.three (a ++ u) (v ++ b) i j h h'
  | four u v i j h h' => simpa using Move.four (a ++ u) (v ++ b) i j h h'
  | four' u v i j h h' => simpa using Move.four' (a ++ u) (v ++ b) i j h h'
  | six u v i j h h' => simpa using Move.six (a ++ u) (v ++ b) i j h h'
  | six' u v i j h h' => simpa using Move.six' (a ++ u) (v ++ b) i j h h'
omit [Fintype I] [DecidableEq I] in
theorem Braid.snoc {l m : List I} (h : Braid C l m) (x : I) : Braid C (l ++ [x]) (m ++ [x]) :=
  Relation.ReflTransGen.lift (· ++ [x]) (fun _ _ h => h.context [] [x]) h

theorem Red.left {l m : List I} (h : Red C (l ++ m)) : Red C l := fun l' h' => by
  have := h (l' ++ m) (by rw [act_append, act_append, h']); simpa using this
theorem Red.right {l m : List I} (h : Red C (l ++ m)) : Red C m := fun l' h' => by
  have := h (l ++ l') (by rw [act_append, act_append, h']); simpa using this
theorem Red.congr {l m : List I} (h : Red C l) (ha : act C m = act C l) (hl : m.length = l.length) : Red C m :=
  fun l' h' => hl ▸ h l' (h'.trans ha)
theorem red_nil : Red C ([] : List I) := fun _ _ => Nat.zero_le _
theorem exists_red (l : List I) : ∃ l', Red C l' ∧ act C l' = act C l := by
  induction hn : l.length using Nat.strong_induction_on generalizing l with
  | _ n ih =>
    by_cases h : Red C l
    · exact ⟨l, h, rfl⟩
    · rw [Red] at h; push_neg at h
      obtain ⟨m, h1, h2⟩ := h
      obtain ⟨l', h3, h4⟩ := ih _ (hn ▸ h2) m rfl
      exact ⟨l', h3, h4.trans h1⟩

namespace PosDef

omit [Fintype I] [DecidableEq I] in
theorem d_pos' (i : I) : (0 : ℤ) < C.d i := by exact_mod_cast C.d_pos i

omit [DecidableEq I] in
theorem comm (v w : I → ℤ) : v ⬝[C] w = w ⬝[C] v := by
  simp only [form_apply, op_apply, mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by linear_combination (v j * w i) * C.symm j i

theorem mul_e (i j : I) : op C (e j) i = C.A i j := by simp [op_apply, e, Pi.single_apply]
theorem e_dot (i : I) (w : I → ℤ) : e i ⬝[C] w = C.d i * op C w i := by simp [form_apply, e, Pi.single_apply]
theorem dot_e (i : I) (w : I → ℤ) : w ⬝[C] e i = C.d i * op C w i := by rw [comm, e_dot]

theorem s_form (i : I) (v w : I → ℤ) : s C i v ⬝[C] s C i w = v ⬝[C] w := by
  simp only [s_apply, map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, dot_e, e_dot, mul_e, C.diag, smul_eq_mul]
  ring

theorem act_form (l : List I) (v w : I → ℤ) : act C l v ⬝[C] act C l w = v ⬝[C] w := by
  induction l with
  | nil => rfl
  | cons i l ih => rw [act_cons, LinearMap.comp_apply, LinearMap.comp_apply, s_form, ih]

theorem s_s (i : I) : s C i ∘ₗ s C i = LinearMap.id := by
  refine LinearMap.ext fun v => ?_
  simp only [LinearMap.comp_apply, s_apply, map_sub, map_smul, mul_e, C.diag, LinearMap.id_apply]
  module

theorem act_reverse (l : List I) : act C l ∘ₗ act C l.reverse = LinearMap.id := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    rw [List.reverse_cons, act_snoc, act_cons]
    calc _ = s C i ∘ₗ (act C l ∘ₗ act C l.reverse) ∘ₗ s C i := rfl
      _ = _ := by rw [ih]; exact s_s i

theorem act_reverse_eq {l m : List I} (h : act C l = act C m) : act C l.reverse = act C m.reverse := by
  have h1 := act_reverse (C := C) l
  have h2 := act_reverse (C := C) m.reverse
  rw [List.reverse_reverse] at h2
  calc act C l.reverse = (act C m.reverse ∘ₗ act C m) ∘ₗ act C l.reverse := by rw [h2]; rfl
    _ = act C m.reverse ∘ₗ (act C l ∘ₗ act C l.reverse) := by rw [h]; rfl
    _ = _ := by rw [h1]; rfl

theorem red_reverse {l : List I} (h : Red C l) : Red C l.reverse := fun m hm => by
  have := h m.reverse (by rw [act_reverse_eq hm, List.reverse_reverse])
  simpa using this

/-! ### Signs of roots -/

/-- The properties of a root of norm `2d` that are used. -/
structure IsRoot (C : SymmCartan I) (d : ℕ) (v : I → ℤ) : Prop where
  pos : 0 < d
  norm : v ⬝[C] v = 2 * d
  dvd : ∀ j, (d : ℤ) ∣ v j * C.d j

omit [DecidableEq I] in
theorem IsRoot.ne {d : ℕ} {v : I → ℤ} (h : IsRoot C d v) : v ≠ 0 := by
  rintro rfl
  have := h.norm
  have := h.pos
  simp at *; omega

omit [DecidableEq I] in
theorem dvd_op {d : ℕ} {v : I → ℤ} (h : ∀ j, (d : ℤ) ∣ v j * C.d j) (i : I) : (d : ℤ) ∣ C.d i * op C v i := by
  rw [op_apply, mul_sum]
  refine Finset.dvd_sum fun j _ => ?_
  have : (C.d i : ℤ) * (C.A i j * v j) = v j * C.d j * C.A j i := by linear_combination v j * C.symm i j
  rw [this]; exact (h j).mul_right _

theorem root (l : List I) (j : I) : IsRoot C (C.d j) (act C l (e j)) where
  pos := C.d_pos j
  norm := by rw [act_form, e_dot, mul_e, C.diag]; ring
  dvd := by
    induction l with
    | nil =>
      intro k
      by_cases h : k = j
      · subst h; exact dvd_mul_left _ _
      · simp [e, h]
    | cons i l ih =>
      intro k
      rw [act_cons, LinearMap.comp_apply, s_apply, Pi.sub_apply, sub_mul]
      refine dvd_sub (ih k) ?_
      by_cases h : k = i
      · subst h
        have := dvd_op ih k
        simpa [e, mul_comm] using this
      · simp [e, h]

/-- The norm of a vector with `d ∣ v_j d_j` is a multiple of `2d`. -/
theorem even {d : ℕ} (v : I → ℤ) (h : ∀ j, (d : ℤ) ∣ v j * C.d j) : (2 * d : ℤ) ∣ v ⬝[C] v := by
  have key : ∀ s : Finset I, (2 * d : ℤ) ∣ (∑ i ∈ s, v i • e i) ⬝[C] (∑ i ∈ s, v i • e i) := by
    intro s
    induction s using Finset.induction_on with
    | empty => simp
    | insert i s hi ih =>
      rw [sum_insert hi]
      set w := ∑ i ∈ s, v i • e i with hw
      have h1 : (v i • e i + w) ⬝[C] (v i • e i + w) = v i * v i * (C.d i * 2) + 2 * (v i * (C.d i * op C w i)) + w ⬝[C] w := by
        simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, comm w (e i), e_dot, mul_e, C.diag, smul_eq_mul]; ring
      have h2 : (d : ℤ) ∣ C.d i * op C w i := by
        refine dvd_op (fun j => ?_) i
        by_cases hj : j ∈ s
        · have : w j = v j := by simp [hw, e, Finset.sum_apply, Pi.single_apply, hj]
          rw [this]; exact h j
        · have : w j = 0 := by simp [hw, e, Finset.sum_apply, Pi.single_apply, hj]
          rw [this]; simp
      rw [h1]
      refine dvd_add (dvd_add ?_ (mul_dvd_mul_left 2 (h2.mul_left _))) ih
      obtain ⟨c, hc⟩ := h i
      exact ⟨v i * c, by linear_combination 2 * v i * hc⟩
  have : v = ∑ i, v i • e i := by
    funext j; simp [e, Finset.sum_apply, Pi.single_apply]
  rw [this]; exact key univ

variable (H : PosDef C)
include H

theorem le_norm {d : ℕ} {v : I → ℤ} (hv : v ≠ 0) (h : ∀ j, (d : ℤ) ∣ v j * C.d j) : (2 * d : ℤ) ≤ v ⬝[C] v :=
  Int.le_of_dvd (H v hv) (even v h)

/-- **Every root is positive or negative.** -/
theorem sign {d : ℕ} {v : I → ℤ} (h : IsRoot C d v) : 0 ≤ v ∨ v ≤ 0 := by
  by_contra hc
  rw [not_or] at hc
  have h1 : v⁺ ≠ 0 := fun h0 => hc.2 (posPart_eq_zero.1 h0)
  have h2 : v⁻ ≠ 0 := fun h0 => hc.1 (negPart_eq_zero.1 h0)
  have parts : ∀ i, (v⁺ i = v i ∧ v⁻ i = 0) ∨ (v⁺ i = 0 ∧ v⁻ i = -v i) := fun i => by
    rw [Pi.negPart_apply, Pi.posPart_apply]
    rcases le_total 0 (v i) with h | h
    · exact .inl ⟨posPart_eq_self.2 h, negPart_eq_zero.2 h⟩
    · exact .inr ⟨posPart_eq_zero.2 h, negPart_eq_neg.2 h⟩
  have h3 : v⁺ ⬝[C] v⁻ ≤ 0 := by
    rw [form_apply]
    refine Finset.sum_nonpos fun i _ => ?_
    rw [op_apply, mul_sum, mul_sum]
    refine Finset.sum_nonpos fun j _ => ?_
    have p1 : 0 ≤ v⁺ i := posPart_nonneg v i
    have p2 : 0 ≤ v⁻ j := negPart_nonneg v j
    by_cases hij : i = j
    · subst hij
      rcases parts i with h | h
      · rw [h.2]; simp
      · rw [h.1]; simp
    · have h5 := mul_nonneg (mul_nonneg p1 p2) (mul_nonneg (d_pos' (C := C) i).le (neg_nonneg.2 (C.offDiag i j hij)))
      clear hc h1 h2; linarith
  have h4 := H.le_norm h1 fun j => by
    rcases parts j with h' | h'
    · rw [h'.1]; exact h.dvd j
    · rw [h'.1]; simp
  have h5 := H.le_norm h2 fun j => by
    rcases parts j with h' | h'
    · rw [h'.2]; simp
    · rw [h'.2, neg_mul]; exact (h.dvd j).neg_right
  have h6 : v ⬝[C] v = v⁺ ⬝[C] v⁺ + v⁻ ⬝[C] v⁻ - 2 * (v⁺ ⬝[C] v⁻) := by
    conv_lhs => rw [← posPart_sub_negPart v]
    simp only [map_sub, LinearMap.sub_apply]; rw [comm v⁻ v⁺]; ring
  have h7 := h.pos
  rw [h.norm] at h6
  clear hc h1 h2
  omega

omit H in
theorem IsRoot.s {d : ℕ} {v : I → ℤ} (h : IsRoot C d v) (i : I) : IsRoot C d (Weyl.s C i v) where
  pos := h.pos
  norm := by rw [s_form, h.norm]
  dvd k := by
    rw [s_apply, Pi.sub_apply, sub_mul]
    refine dvd_sub (h.dvd k) ?_
    by_cases hk : k = i
    · subst hk
      have := dvd_op h.dvd k
      simpa [e, mul_comm] using this
    · simp [e, hk]

/-- `s_i` changes the sign of no positive root except `α_i`. -/
theorem eq_of_s {d : ℕ} {v : I → ℤ} (h : IsRoot C d v) {i : I} (h0 : 0 ≤ v) (h1 : ¬0 ≤ s C i v) : v = e i := by
  have h2 := (H.sign (h.s i)).resolve_left h1
  have h3 : v = v i • e i := by
    funext j
    by_cases hj : j = i
    · subst hj; simp [e]
    · have a1 := h2 j
      have a2 := h0 j
      simp only [s_apply, Pi.sub_apply, Pi.smul_apply, e, Pi.single_apply, hj, if_false, smul_zero, sub_zero, Pi.zero_apply] at a1 a2 ⊢
      clear h1 h2
      omega
  have h4 : v i * (v i * C.d i) = d := by
    have := h.norm
    rw [h3, map_smul, map_smul, LinearMap.smul_apply, e_dot, mul_e, C.diag, smul_eq_mul, smul_eq_mul] at this
    clear h1 h2; linarith
  obtain ⟨c, hc⟩ := h.dvd i
  have hd : (0 : ℤ) < d := by exact_mod_cast h.pos
  have h5 : v i * c = 1 := by
    rw [hc] at h4
    exact mul_left_cancel₀ hd.ne' (by clear h1 h2; linarith)
  have h6 : v i = 1 := by
    rcases Int.eq_one_or_neg_one_of_mul_eq_one h5 with h6 | h6
    · exact h6
    · have := h0 i; rw [h6] at this; norm_num at this
  rw [h3, h6, one_smul]

/-! ### Exchange -/

omit [Fintype I] H in
theorem e_nonneg (j : I) : 0 ≤ e j := by
  intro i; by_cases h : i = j <;> simp [e, Pi.single_apply, h]

omit H in
theorem conj {l : List I} {i j : I} (h : act C l (e j) = e i) : s C i ∘ₗ act C l = act C l ∘ₗ s C j := by
  refine LinearMap.ext fun v => ?_
  have h1 : C.d i = C.d j := by
    have := (root (C := C) l j).norm
    rw [h, e_dot, mul_e, C.diag] at this
    omega
  have : op C (act C l v) i = op C v j := by
    have h2 := act_form (C := C) l (e j) v
    rw [h, e_dot, e_dot, h1] at h2
    exact mul_left_cancel₀ (d_pos' j).ne' h2
  rw [LinearMap.comp_apply, LinearMap.comp_apply, s_apply, s_apply, this, map_sub, map_smul, h]

/-- **Exchange.** -/
theorem exch (l : List I) (j : I) (h : ¬0 ≤ act C l (e j)) :
    ∃ l', l'.length + 1 = l.length ∧ act C l' = act C l ∘ₗ s C j := by
  induction l with
  | nil => exact absurd (e_nonneg j) h
  | cons i l ih =>
    by_cases h1 : 0 ≤ act C l (e j)
    · have h2 := H.eq_of_s (root l j) h1 h
      refine ⟨l, rfl, ?_⟩
      rw [act_cons, LinearMap.comp_assoc, ← conj h2, ← LinearMap.comp_assoc, s_s]; rfl
    · obtain ⟨l', h2, h3⟩ := ih h1
      exact ⟨i :: l', by simp [h2], by rw [act_cons, h3, act_cons]; rfl⟩

omit H in
theorem s_e (j : I) : s C j (e j) = -e j := by rw [s_apply, mul_e, C.diag]; module

theorem red_snoc {l : List I} {j : I} : Red C (l ++ [j]) ↔ Red C l ∧ 0 ≤ act C l (e j) := by
  constructor
  · intro h
    refine ⟨h.left, ?_⟩
    by_contra h1
    obtain ⟨l', h2, h3⟩ := H.exch l j h1
    have := h l' (by rw [h3, act_snoc])
    simp at this; omega
  · rintro ⟨h, h1⟩ l' h2
    by_contra h3
    have h4 : act C l' (e j) = -act C l (e j) := by rw [h2, act_snoc, LinearMap.comp_apply, s_e, map_neg]
    have h5 : ¬0 ≤ act C l' (e j) := by
      intro h6
      rw [h4] at h6
      have h7 : act C l (e j) = 0 := le_antisymm (neg_nonneg.1 h6) h1
      exact (root l j).ne h7
    obtain ⟨m, h6, h7⟩ := H.exch l' j h5
    have := h m (by rw [h7, h2, act_snoc, LinearMap.comp_assoc, s_s]; rfl)
    simp at h3; omega

/-- A reduced word that sends `α_j` to a negative root can be changed to end in `j`. -/
theorem descend {l : List I} (hl : Red C l) {j : I} (h : ¬0 ≤ act C l (e j)) :
    ∃ l', Red C (l' ++ [j]) ∧ act C (l' ++ [j]) = act C l ∧ (l' ++ [j]).length = l.length := by
  obtain ⟨l', h1, h2⟩ := H.exch l j h
  have h3 : act C (l' ++ [j]) = act C l := by rw [act_snoc, h2, LinearMap.comp_assoc, s_s]; rfl
  have h4 : (l' ++ [j]).length = l.length := by simp [h1]
  exact ⟨l', hl.congr h3 h4, h3, h4⟩

theorem nonneg_iff_not {l : List I} {j : I} : ¬0 ≤ act C l (e j) ↔ 0 ≤ -act C l (e j) := by
  constructor
  · intro h; exact neg_nonneg.2 ((H.sign (root l j)).resolve_left h)
  · intro h h1
    have h2 : act C l (e j) = 0 := le_antisymm (neg_nonneg.1 h) h1
    exact (root l j).ne h2

/-! ### Rank two -/

/-- The entries of two different vertices. -/
theorem entries {i j : I} (hij : i ≠ j) : (C.A i j = 0 ∧ C.A j i = 0) ∨ (C.A i j = -1 ∧ C.A j i = -1) ∨
    (C.A i j = -1 ∧ C.A j i = -2) ∨ (C.A i j = -2 ∧ C.A j i = -1) ∨ (C.A i j = -1 ∧ C.A j i = -3) ∨ (C.A i j = -3 ∧ C.A j i = -1) := by
  have ha := C.offDiag i j hij
  have hb := C.offDiag j i hij.symm
  have hd := d_pos' (C := C) i
  have hd' := d_pos' (C := C) j
  have hs := C.symm i j
  have h1 : (-C.A i j) • e i + (2 : ℤ) • e j ≠ 0 := by
    intro h0
    have := congrFun h0 j
    simp [e, hij.symm] at this
  have h2 := H _ h1
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, e_dot, mul_e, C.diag, smul_eq_mul] at h2
  have h3 : 0 < (C.d j : ℤ) * (4 - C.A i j * C.A j i) := by nlinarith
  have h4 : C.A i j * C.A j i < 4 := by
    have := (mul_pos_iff_of_pos_left hd').1 h3; omega
  have z1 : C.A i j = 0 → C.A j i = 0 := fun h => by
    rw [h, mul_zero] at hs; exact (mul_eq_zero.1 hs.symm).resolve_left hd'.ne'
  have z2 : C.A j i = 0 → C.A i j = 0 := fun h => by
    rw [h, mul_zero] at hs; exact (mul_eq_zero.1 hs).resolve_left hd.ne'
  generalize C.A i j = a at *
  generalize C.A j i = b at *
  rcases eq_or_lt_of_le ha with h | h
  · exact .inl ⟨h, z1 h⟩
  have h' : b < 0 := lt_of_le_of_ne hb fun h0 => h.ne (z2 h0)
  have : -3 ≤ a := by nlinarith
  have : -3 ≤ b := by nlinarith
  interval_cases a <;> interval_cases b <;> omega

omit H in
theorem s_ne (i j : I) : s C i (e j) = e j - C.A i j • e i := by rw [s_apply, mul_e]
omit H in
theorem s_zero {i j : I} (h : C.A i j = 0) : s C i (e j) = e j := by rw [s_ne, h]; module
omit H in
theorem s_one {i j : I} (h : C.A i j = -1) : s C i (e j) = e j + e i := by rw [s_ne, h]; module
omit H in
theorem s_two {i j : I} (h : C.A i j = -2) : s C i (e j) = e j + (2 : ℤ) • e i := by rw [s_ne, h]; module
omit H in
theorem s_three {i j : I} (h : C.A i j = -3) : s C i (e j) = e j + (3 : ℤ) • e i := by rw [s_ne, h]; module
omit H in
theorem ss_one {i j : I} (h : C.A i j = -1) (h' : C.A j i = -1) : s C i (s C j (e i)) = e j := by
  simp only [s_one h, s_one h', map_add, s_e]; abel

omit H in
set_option linter.unusedSimpArgs false in
/-- The two sides of a braid move act in the same way. -/
theorem _root_.QuantumWeight.PBWCrystal.Weyl.Move.act {l m : List I} (h : Move C l m) : Weyl.act C l = Weyl.act C m ∧ l.length = m.length := by
  have four : ∀ i j, C.A i j = -1 → C.A j i = -2 → Weyl.act C [i, j, i, j] = Weyl.act C [j, i, j, i] := fun i j h h' =>
    (conj (l := [j, i, j]) (j := i) (i := i) (by
      simp only [act_cons, act_nil, LinearMap.comp_apply, LinearMap.id_apply, s_one h, s_two h', map_add, map_smul, map_neg, s_e]; module))
  have six : ∀ i j, C.A i j = -1 → C.A j i = -3 → Weyl.act C [i, j, i, j, i, j] = Weyl.act C [j, i, j, i, j, i] := fun i j h h' =>
    (conj (l := [j, i, j, i, j]) (j := i) (i := i) (by
      simp only [act_cons, act_nil, LinearMap.comp_apply, LinearMap.id_apply, s_one h, s_three h', map_add, map_smul, map_neg, s_e]; module))
  cases h with
  | two u v i j hij h =>
    refine ⟨?_, by simp⟩
    rw [act_append, act_append, act_append, act_append]
    congr 2; exact conj (l := [j]) (j := i) (s_zero (by
      have := C.symm j i; rw [h, mul_zero] at this; exact (mul_eq_zero.1 this).resolve_left (d_pos' j).ne'))
  | three u v i j h h' =>
    refine ⟨?_, by simp⟩
    rw [act_append, act_append, act_append, act_append]
    congr 2; exact (conj (l := [i, j]) (i := j) (j := i) (ss_one h h')).symm
  | four u v i j h h' =>
    refine ⟨?_, by simp⟩
    rw [act_append, act_append, act_append, act_append]
    congr 2; exact four i j h h'
  | four' u v i j h h' =>
    refine ⟨?_, by simp⟩
    rw [act_append, act_append, act_append, act_append]
    congr 2; exact (four i j h h').symm
  | six u v i j h h' =>
    refine ⟨?_, by simp⟩
    rw [act_append, act_append, act_append, act_append]
    congr 2; exact six i j h h'
  | six' u v i j h h' =>
    refine ⟨?_, by simp⟩
    rw [act_append, act_append, act_append, act_append]
    congr 2; exact (six i j h h').symm

omit H in
theorem _root_.QuantumWeight.PBWCrystal.Weyl.Braid.act {l m : List I} (h : Braid C l m) :
    act C l = act C m ∧ l.length = m.length := by
  induction h with
  | refl => exact ⟨rfl, rfl⟩
  | tail _ h ih => exact ⟨ih.1.trans h.act.1, ih.2.trans h.act.2⟩

/-- Let `l` send `α_a` and `α_b` to negative roots, and let `y ++ t` be another reduced word of the same element, with `t` a word in `a`,
`b`. If `t⁻¹(α_c)` is a nonnegative combination of `α_a` and `α_b`, then `c` can be split off from `y`. -/
theorem strip {l y t : List I} {a b c : I} (na : act C l (e a) ≤ 0) (nb : act C l (e b) ≤ 0) (h1 : Red C (y ++ t))
    (h2 : act C (y ++ t) = act C l) {p r : ℤ} (hp : 0 ≤ p) (hr : 0 ≤ r) (h3 : act C t.reverse (e c) = p • e a + r • e b) :
    ∃ x, Red C (x ++ c :: t) ∧ act C (x ++ c :: t) = act C l ∧ (x ++ c :: t).length = (y ++ t).length := by
  have h4 : act C y = act C l ∘ₗ act C t.reverse := by
    rw [← h2, act_append, LinearMap.comp_assoc, act_reverse]; rfl
  have h5 : act C y (e c) ≤ 0 := by
    rw [h4, LinearMap.comp_apply, h3, map_add, map_smul, map_smul]
    exact add_nonpos (smul_nonpos_of_nonneg_of_nonpos hp na) (smul_nonpos_of_nonneg_of_nonpos hr nb)
  have h6 : ¬0 ≤ act C y (e c) := fun h => (root y c).ne (le_antisymm h5 h)
  obtain ⟨x, x1, x2, x3⟩ := H.descend h1.left h6
  have e1 : x ++ c :: t = x ++ [c] ++ t := by simp
  have h7 : act C (x ++ c :: t) = act C (y ++ t) := by rw [e1, act_append, x2, act_append]
  have h8 : (x ++ c :: t).length = (y ++ t).length := by rw [e1, List.length_append, x3, List.length_append]
  exact ⟨x, h1.congr h7 h8, h7.trans h2, h8⟩

set_option linter.unusedSimpArgs false in
/-- **Matsumoto's theorem** in finite type: reduced words of the same element are related by braid moves. -/
theorem matsumoto {l m : List I} (hl : Red C l) (hm : Red C m) (h : act C l = act C m) : Braid C l m := by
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
  have cancel : ∀ x y : List I, ∀ c, act C (x ++ [c]) = act C (y ++ [c]) → act C x = act C y := by
    intro x y c h
    have := congrArg (· ∘ₗ s C c) h
    simpa only [act_snoc, LinearMap.comp_assoc, s_s, LinearMap.comp_id] using this
  by_cases hab : a = b
  · subst hab
    exact (ih u.length (by omega) hl.left hm.left (cancel _ _ _ h) rfl).snoc a
  -- the element sends both simple roots to negative roots
  have na : act C (u ++ [a]) (e a) ≤ 0 := by
    rw [act_snoc, LinearMap.comp_apply, s_e, map_neg]; exact neg_nonpos.2 (H.red_snoc.1 hl).2
  have nb : act C (u ++ [a]) (e b) ≤ 0 := by
    rw [h, act_snoc, LinearMap.comp_apply, s_e, map_neg]; exact neg_nonpos.2 (H.red_snoc.1 hm).2
  -- it is enough to find a move between a word that ends in `a` and a word that ends in `b`
  have glue : ∀ x y : List I, Red C (x ++ [a]) → act C (x ++ [a]) = act C (u ++ [a]) → Move C (x ++ [a]) (y ++ [b]) →
      Braid C (u ++ [a]) (v ++ [b]) := by
    intro x y h1 h2 h3
    have h4 : Red C (y ++ [b]) := h1.congr h3.act.1.symm h3.act.2.symm
    have h5 : act C (y ++ [b]) = act C (v ++ [b]) := by rw [← h3.act.1, h2, h]
    have r1 := (ih u.length (by omega) hl.left h1.left (cancel _ _ a h2.symm) rfl).snoc a
    have h6 : (y ++ [b]).length = (v ++ [b]).length := le_antisymm (h4 _ h5.symm) (hm _ h5)
    have r2 := (ih y.length (by simp at h6; omega) h4.left hm.left (cancel _ _ b h5) rfl).snoc b
    exact (r1.tail h3).trans r2
  have hba : b ≠ a := Ne.symm hab
  -- the last letter `a` is already there; split off more letters
  have go : ∀ (t : List I) (y : List I) (c : I), Red C (y ++ t) → act C (y ++ t) = act C (u ++ [a]) → (∃ p r : ℤ, 0 ≤ p ∧ 0 ≤ r ∧
      act C t.reverse (e c) = p • e a + r • e b) → ∃ x, Red C (x ++ c :: t) ∧ act C (x ++ c :: t) = act C (u ++ [a]) := by
    rintro t y c h1 h2 ⟨p, r, hp, hr, h3⟩
    obtain ⟨x, x1, x2, -⟩ := H.strip na nb h1 h2 hp hr h3
    exact ⟨x, x1, x2⟩
  rcases H.entries hab with ⟨g, g'⟩ | ⟨g, g'⟩ | ⟨g, g'⟩ | ⟨g, g'⟩ | ⟨g, g'⟩ | ⟨g, g'⟩
  · obtain ⟨x, x1, x2⟩ := go [a] u b hl rfl ⟨0, 1, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, act_cons, act_nil, LinearMap.comp_apply, LinearMap.id_apply, s_zero g]; module⟩
    exact glue (x ++ [b]) (x ++ [a]) (by simpa using x1) (by simpa using x2) (by simpa using Move.two x [] b a hba g')
  · obtain ⟨x1, y1, z1⟩ := go [a] u b hl rfl ⟨1, 1, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, act_cons, act_nil, LinearMap.comp_apply,
        LinearMap.id_apply, s_one g, s_one g', map_add, map_smul, map_neg, s_e]; module⟩
    obtain ⟨x2, y2, z2⟩ := go [b, a] x1 a y1 z1 ⟨0, 1, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, act_cons, act_nil, LinearMap.comp_apply,
        LinearMap.id_apply, s_one g, s_one g', map_add, map_smul, map_neg, s_e]; module⟩
    exact glue (x2 ++ [a, b]) (x2 ++ [b, a]) (by simpa using y2) (by simpa using z2) (by simpa using Move.three x2 [] a b g g')
  · obtain ⟨x1, y1, z1⟩ := go [a] u b hl rfl ⟨1, 1, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, act_cons, act_nil, LinearMap.comp_apply,
        LinearMap.id_apply, s_one g, s_two g', map_add, map_smul, map_neg, s_e]; module⟩
    obtain ⟨x2, y2, z2⟩ := go [b, a] x1 a y1 z1 ⟨1, 2, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, act_cons, act_nil, LinearMap.comp_apply,
        LinearMap.id_apply, s_one g, s_two g', map_add, map_smul, map_neg, s_e]; module⟩
    obtain ⟨x3, y3, z3⟩ := go [a, b, a] x2 b y2 z2 ⟨0, 1, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, act_cons, act_nil, LinearMap.comp_apply,
        LinearMap.id_apply, s_one g, s_two g', map_add, map_smul, map_neg, s_e]; module⟩
    exact glue (x3 ++ [b, a, b]) (x3 ++ [a, b, a]) (by simpa using y3) (by simpa using z3) (by simpa using Move.four' x3 [] a b g g')
  · obtain ⟨x1, y1, z1⟩ := go [a] u b hl rfl ⟨2, 1, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, act_cons, act_nil, LinearMap.comp_apply,
        LinearMap.id_apply, s_two g, s_one g', map_add, map_smul, map_neg, s_e]; module⟩
    obtain ⟨x2, y2, z2⟩ := go [b, a] x1 a y1 z1 ⟨1, 1, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, act_cons, act_nil, LinearMap.comp_apply,
        LinearMap.id_apply, s_two g, s_one g', map_add, map_smul, map_neg, s_e]; module⟩
    obtain ⟨x3, y3, z3⟩ := go [a, b, a] x2 b y2 z2 ⟨0, 1, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, act_cons, act_nil, LinearMap.comp_apply,
        LinearMap.id_apply, s_two g, s_one g', map_add, map_smul, map_neg, s_e]; module⟩
    exact glue (x3 ++ [b, a, b]) (x3 ++ [a, b, a]) (by simpa using y3) (by simpa using z3) (by simpa using Move.four x3 [] b a g' g)
  · obtain ⟨x1, y1, z1⟩ := go [a] u b hl rfl ⟨1, 1, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, act_cons, act_nil, LinearMap.comp_apply,
        LinearMap.id_apply, s_one g, s_three g', map_add, map_smul, map_neg, s_e]; module⟩
    obtain ⟨x2, y2, z2⟩ := go [b, a] x1 a y1 z1 ⟨2, 3, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, act_cons, act_nil, LinearMap.comp_apply,
        LinearMap.id_apply, s_one g, s_three g', map_add, map_smul, map_neg, s_e]; module⟩
    obtain ⟨x3, y3, z3⟩ := go [a, b, a] x2 b y2 z2 ⟨1, 2, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, act_cons, act_nil, LinearMap.comp_apply,
        LinearMap.id_apply, s_one g, s_three g', map_add, map_smul, map_neg, s_e]; module⟩
    obtain ⟨x4, y4, z4⟩ := go [b, a, b, a] x3 a y3 z3 ⟨1, 3, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, act_cons, act_nil, LinearMap.comp_apply,
        LinearMap.id_apply, s_one g, s_three g', map_add, map_smul, map_neg, s_e]; module⟩
    obtain ⟨x5, y5, z5⟩ := go [a, b, a, b, a] x4 b y4 z4 ⟨0, 1, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, act_cons, act_nil, LinearMap.comp_apply,
        LinearMap.id_apply, s_one g, s_three g', map_add, map_smul, map_neg, s_e]; module⟩
    exact glue (x5 ++ [b, a, b, a, b]) (x5 ++ [a, b, a, b, a]) (by simpa using y5) (by simpa using z5) (by simpa using Move.six' x5 [] a b g g')
  · obtain ⟨x1, y1, z1⟩ := go [a] u b hl rfl ⟨3, 1, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, act_cons, act_nil, LinearMap.comp_apply,
        LinearMap.id_apply, s_three g, s_one g', map_add, map_smul, map_neg, s_e]; module⟩
    obtain ⟨x2, y2, z2⟩ := go [b, a] x1 a y1 z1 ⟨2, 1, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, act_cons, act_nil, LinearMap.comp_apply,
        LinearMap.id_apply, s_three g, s_one g', map_add, map_smul, map_neg, s_e]; module⟩
    obtain ⟨x3, y3, z3⟩ := go [a, b, a] x2 b y2 z2 ⟨3, 2, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, act_cons, act_nil, LinearMap.comp_apply,
        LinearMap.id_apply, s_three g, s_one g', map_add, map_smul, map_neg, s_e]; module⟩
    obtain ⟨x4, y4, z4⟩ := go [b, a, b, a] x3 a y3 z3 ⟨1, 1, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, act_cons, act_nil, LinearMap.comp_apply,
        LinearMap.id_apply, s_three g, s_one g', map_add, map_smul, map_neg, s_e]; module⟩
    obtain ⟨x5, y5, z5⟩ := go [a, b, a, b, a] x4 b y4 z4 ⟨0, 1, by norm_num, by norm_num, by
      simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append, act_cons, act_nil, LinearMap.comp_apply,
        LinearMap.id_apply, s_three g, s_one g', map_add, map_smul, map_neg, s_e]; module⟩
    exact glue (x5 ++ [b, a, b, a, b]) (x5 ++ [a, b, a, b, a]) (by simpa using y5) (by simpa using z5) (by simpa using Move.six x5 [] b a g' g)
/-! ### The longest element -/

/-- There are finitely many roots. -/
theorem finite_roots (n : ℤ) : {v : I → ℤ | v ⬝[C] v = n}.Finite := by
  -- `D_i α_i` lies in the image of `A` for some `D_i ≠ 0`, because `|I| + 1` vectors of `ℤ^I` are dependent
  have hd : ∀ i, ∃ (D : ℤ) (u : I → ℤ), D ≠ 0 ∧ op C u = D • e i := by
    intro i
    have h1 : ¬LinearIndependent ℤ (fun o : Option I => o.elim (e i) fun j => op C (e j)) := fun h => by
      have := h.fintype_card_le_finrank
      simp at this
    obtain ⟨g, h2, h3⟩ := Fintype.not_linearIndependent_iff.1 h1
    rw [Fintype.sum_option] at h2
    have h4 : op C (∑ j, g (some j) • e j) = -g none • e i := by
      rw [map_sum, neg_smul, eq_neg_iff_add_eq_zero, add_comm]
      simpa only [map_smul, Option.elim] using h2
    refine ⟨-g none, _, fun h5 => ?_, h4⟩
    rw [h5, zero_smul] at h4
    have h6 : (∑ j, g (some j) • e j) = 0 := by
      by_contra h7
      have := H _ h7
      rw [form_apply, h4] at this
      simp at this
    obtain ⟨o, ho⟩ := h3
    refine ho ?_
    cases o with
    | none => omega
    | some j => have := congrFun h6 j; simpa [e, Finset.sum_apply, Pi.single_apply] using this
  -- Cauchy–Schwarz for an integral form
  have cs : ∀ v w : I → ℤ, (v ⬝[C] w) ^ 2 ≤ (v ⬝[C] v) * (w ⬝[C] w) := by
    intro v w
    by_cases hw : w = 0
    · subst hw; simp
    have h1 := H w hw
    have h2 : 0 ≤ ((w ⬝[C] w) • v - (v ⬝[C] w) • w) ⬝[C] ((w ⬝[C] w) • v - (v ⬝[C] w) • w) := by
      by_cases h : (w ⬝[C] w) • v - (v ⬝[C] w) • w = 0
      · rw [h]; simp
      · exact (H _ h).le
    simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul,
      comm w v] at h2
    by_contra h3
    nlinarith
  choose D u hD hu' using hd
  have hu : ∀ i v, v ⬝[C] u i = C.d i * D i * v i := by
    intro i v
    rw [form_apply, hu']
    simp [e, Pi.single_apply]; ring
  let N : I → ℤ := fun i => n * (u i ⬝[C] u i)
  refine (Set.finite_Icc (-N) N).subset fun v hv => ?_
  have hv' : v ⬝[C] v = n := hv
  have key : ∀ i, v i ^ 2 ≤ N i := by
    intro i
    have h1 := cs v (u i)
    rw [hu, hv'] at h1
    have h2 : 0 < (C.d i * D i) ^ 2 := lt_of_le_of_ne (sq_nonneg _) (pow_ne_zero 2 (mul_ne_zero (d_pos' i).ne' (hD i))).symm
    calc v i ^ 2 ≤ (C.d i * D i) ^ 2 * v i ^ 2 := by nlinarith [sq_nonneg (v i)]
      _ ≤ _ := by rw [← mul_pow]; exact h1
  constructor
  · intro i; have := key i; simp only [Pi.neg_apply]; nlinarith [sq_nonneg (v i + 1)]
  · intro i; exact (Int.le_self_sq (v i)).trans (key i)

/-- The lengths of reduced words are bounded. -/
theorem bounded : ∃ N, ∀ l, Red C l → l.length ≤ N := by
  have hfin : (Set.range (act C)).Finite := by
    have h1 : (Set.pi Set.univ fun j : I => {v : I → ℤ | v ⬝[C] v = 2 * C.d j}).Finite :=
      Set.Finite.pi fun _ => H.finite_roots _
    refine Set.Finite.of_finite_image (f := fun T j => T (e j)) (h1.subset ?_) ?_
    · rintro _ ⟨_, ⟨l, rfl⟩, rfl⟩ j -
      exact (root l j).norm
    · intro T _ T' _ h
      refine LinearMap.pi_ext' fun j => LinearMap.ext_ring ?_
      exact congrFun h j
  choose g hg using fun T : Set.range (act C) => T.2
  haveI := hfin.to_subtype
  haveI := Fintype.ofFinite (Set.range (act C))
  refine ⟨Finset.univ.sup fun T => (g T).length, fun l hl => ?_⟩
  exact (hl _ (hg ⟨_, l, rfl⟩)).trans (Finset.le_sup (f := fun T => (g T).length) (Finset.mem_univ _))

/-- **Every reduced word is the beginning of a reduced word of the longest element.** -/
theorem exists_long {u : List I} (hu : Red C u) : ∃ m, Long C (u ++ m) := by
  obtain ⟨N, hN⟩ := H.bounded
  induction hk : N - u.length generalizing u with
  | zero =>
    refine ⟨[], by simpa using hu, fun j hj => ?_⟩
    rw [List.append_nil] at hj
    have := hN _ (H.red_snoc.2 ⟨hu, hj⟩)
    simp at this; omega
  | succ k ih =>
    by_cases h : ∀ j, ¬0 ≤ act C u (e j)
    · exact ⟨[], by simpa using hu, by simpa using h⟩
    · push_neg at h
      obtain ⟨j, hj⟩ := h
      obtain ⟨m, hm⟩ := ih (H.red_snoc.2 ⟨hu, hj⟩) (by simp; omega)
      exact ⟨j :: m, by simpa using hm⟩

/-- A long word sends every nonzero nonnegative vector to a vector that is not nonnegative. -/
theorem long_neg {l : List I} (hl : Long C l) {v : I → ℤ} (hv : 0 ≤ v) : act C l v ≤ 0 := by
  have : v = ∑ i, v i • e i := by
    funext j; simp [e, Finset.sum_apply, Pi.single_apply]
  rw [this, map_sum]
  refine Finset.sum_nonpos fun i _ => ?_
  rw [map_smul]
  exact smul_nonpos_of_nonneg_of_nonpos (hv i) ((H.sign (root l i)).resolve_left (hl.2 i))

/-- Words with the same shortest length; the element of a long word `l` followed by the inverse of `m` is shorter by the
length of `m`. -/
theorem long_mul {l : List I} (hl : Long C l) (m : List I) (hm : Red C m) :
    ∃ x, x.length + m.length = l.length ∧ act C x = act C l ∘ₗ act C m.reverse := by
  induction m with
  | nil => exact ⟨l, rfl, rfl⟩
  | cons j m ih =>
    obtain ⟨x, h1, h2⟩ := ih (Red.right (l := [j]) hm)
    have h3 : Red C (m.reverse ++ [j]) := by simpa using red_reverse hm
    have h4 := (H.red_snoc.1 h3).2
    have h5 : ¬0 ≤ act C x (e j) := by
      intro h
      rw [h2, LinearMap.comp_apply] at h
      have h6 : act C l (act C m.reverse (e j)) = 0 := le_antisymm (H.long_neg hl h4) h
      have h7 := (root (C := C) (l ++ m.reverse) j).ne
      rw [act_append] at h7; exact h7 h6
    obtain ⟨y, h6, h7⟩ := H.exch x j h5
    refine ⟨y, by simp; omega, ?_⟩
    rw [h7, h2, List.reverse_cons, act_snoc]; rfl

/-- **The longest element is unique.** -/
theorem long_unique {l m : List I} (hl : Long C l) (hm : Long C m) : act C l = act C m := by
  obtain ⟨x, h1, h2⟩ := H.long_mul hl m hm.1
  obtain ⟨y, h3, -⟩ := H.long_mul hm l hl.1
  have : x = [] := List.eq_nil_of_length_eq_zero (by omega)
  subst this
  have h4 := act_reverse (C := C) m.reverse
  rw [List.reverse_reverse] at h4
  calc act C l = act C l ∘ₗ (act C m.reverse ∘ₗ act C m) := by rw [h4]; rfl
    _ = (act C l ∘ₗ act C m.reverse) ∘ₗ act C m := rfl
    _ = _ := by rw [← h2]; rfl

theorem long_braid {l m : List I} (hl : Long C l) (hm : Long C m) : Braid C l m :=
  H.matsumoto hl.1 hm.1 (H.long_unique hl hm)

omit H in
theorem _root_.QuantumWeight.PBWCrystal.Weyl.Long.congr {l m : List I} (hl : Long C l) (h : Braid C l m) : Long C m := by
  obtain ⟨h1, h2⟩ := h.act
  exact ⟨hl.1.congr h1.symm h2.symm, fun j => by rw [← h1]; exact hl.2 j⟩

end PosDef

end QuantumWeight.PBWCrystal.Weyl
