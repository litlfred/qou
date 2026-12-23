/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.KLR.Algebra
import MathlibExt.KLR.Basis
import Mathlib.RingTheory.TwoSidedIdeal.Kernel
import Mathlib.RingTheory.TwoSidedIdeal.Operations
import Mathlib.RingTheory.Congruence.Basic

/-!
# The level-one algebra is a quotient of the Khovanov–Lauda–Rouquier algebra

The relations of `LevelOneKLR` are the relations `KLR.Relations` of the general algebra `R(S)` for
the quiver `x → x + 1` on `ℤ`, with `Q_{x,x+1}(u, v) = v - u`, together with the cyclotomic
relations. So there is a homomorphism `R(S) → LevelOneKLRAlgebra k α`, where `S` is the set of words
with the letters `α`, and it is onto. The cyclotomic relations are the only new ones: a homomorphism
from `R(S)` factors through `LevelOneKLRAlgebra k α` exactly when it respects them, so the kernel of
`toLevelOne` is the two-sided ideal that they generate.
-/

set_option autoImplicit false

namespace MathlibExt.KLR

variable (k : Type*) [CommRing k]

/-- The polynomials of the quiver `x → x + 1`: `Q_{x,x+1} = v - u`, `Q_{x+1,x} = u - v`,
`Q_{x,x} = 0`, and `1` for letters at distance at least two. -/
noncomputable def quiverQ (x z : ℤ) : ℕ × ℕ →₀ k :=
  if x = z then 0
  else if z = x + 1 then .single (0, 1) 1 - .single (1, 0) 1
  else if x = z + 1 then .single (1, 0) 1 - .single (0, 1) 1
  else .single (0, 0) 1

section Eval

variable {k} {A : Type*} [Ring A] [Algebra k A]

theorem eval₂_sub (f g : ℕ × ℕ →₀ k) (u v : A) : eval₂ (f - g) u v = eval₂ f u v - eval₂ g u v :=
  Finsupp.sum_sub_index fun _ _ _ => sub_smul _ _ _

theorem eval₂_single (p : ℕ × ℕ) (u v : A) : eval₂ (.single p (1 : k)) u v = u ^ p.1 * v ^ p.2 := by
  simp [eval₂]

theorem divDiff_sub (f g : ℕ × ℕ →₀ k) (u v w : A) :
    divDiff (f - g) u v w = divDiff f u v w - divDiff g u v w :=
  Finsupp.sum_sub_index fun _ _ _ => sub_smul _ _ _

theorem divDiff_single (p : ℕ × ℕ) (u v w : A) : divDiff (.single p (1 : k)) u v w
    = (∑ s ∈ Finset.range p.1, u ^ s * w ^ (p.1 - 1 - s)) * v ^ p.2 := by
  simp [divDiff]

end Eval

variable {n : ℕ}

/-- A word around two neighbouring places, and the word with these letters exchanged. -/
theorem ofFn_split (w : Fin n → ℤ) (r : ℕ) (hr : r + 1 < n) : ∃ u v : List ℤ, u.length = r ∧
    List.ofFn w = u ++ w ⟨r, Nat.lt_of_succ_lt hr⟩ :: w ⟨r + 1, hr⟩ :: v ∧
    List.ofFn (swapAt r hr w) = u ++ w ⟨r + 1, hr⟩ :: w ⟨r, Nat.lt_of_succ_lt hr⟩ :: v := by
  have hl : ((List.ofFn w).take r).length = r := by simp; omega
  refine ⟨(List.ofFn w).take r, (List.ofFn w).drop (r + 2), hl, ?_, ?_⟩
  · conv_lhs => rw [← List.take_append_drop r (List.ofFn w)]
    rw [List.drop_eq_getElem_cons (by simp; omega), List.drop_eq_getElem_cons (by simp; omega)]
    simp
  · refine List.ext_getElem (by simp; omega) fun m h1 h2 => ?_
    rw [List.getElem_ofFn]
    rcases lt_trichotomy m r with h | rfl | h
    · rw [List.getElem_append_left (by omega), List.getElem_take, List.getElem_ofFn]
      exact congrArg w (Equiv.swap_apply_of_ne_of_ne (by simp; omega) (by simp; omega))
    · rw [List.getElem_append_right (by omega)]
      simp [swapAt, hl]
    · rw [List.getElem_append_right (by omega)]
      obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt h
      rcases d with _ | d
      · simp [swapAt, hl]
      · have : r + (d + 1) + 1 - ((List.ofFn w).take r).length = d + 2 := by omega
        simp only [this, List.getElem_cons_succ, List.getElem_drop, List.getElem_ofFn]
        refine congrArg w ((Equiv.swap_apply_of_ne_of_ne (by simp; omega) (by simp)).trans ?_)
        exact Fin.ext (by simp; omega)

theorem ofFn_split₃ (w : Fin n → ℤ) (r : ℕ) (hr : r + 2 < n) : ∃ u v : List ℤ, u.length = r ∧
    List.ofFn w = u ++ w ⟨r, by omega⟩ :: w ⟨r + 1, by omega⟩ :: w ⟨r + 2, hr⟩ :: v := by
  refine ⟨(List.ofFn w).take r, (List.ofFn w).drop (r + 3), by simp; omega, ?_⟩
  conv_lhs => rw [← List.take_append_drop r (List.ofFn w)]
  rw [List.drop_eq_getElem_cons (by simp; omega), List.drop_eq_getElem_cons (by simp; omega),
    List.drop_eq_getElem_cons (by simp; omega)]
  simp

/-- The words with the letters `α`, as functions. -/
def words (n : ℕ) (α : Multiset ℤ) : Finset (Fin n → ℤ) :=
  α.lists.toFinset.image fun i r => i.getD r 0

theorem getD_ofFn (w : Fin n → ℤ) : (fun r : Fin n => (List.ofFn w).getD r 0) = w := by
  funext r; simp

theorem ofFn_getD {i : List ℤ} (h : i.length = n) :
    List.ofFn (fun r : Fin n => i.getD r 0) = i := by
  subst h; exact List.ext_getElem (by simp) fun m h1 h2 => by simp

theorem mem_words {α : Multiset ℤ} (hα : Multiset.card α = n) (w : Fin n → ℤ) :
    w ∈ words n α ↔ (List.ofFn w : Multiset ℤ) = α := by
  rw [words, Finset.mem_image]
  constructor
  · rintro ⟨i, hi, rfl⟩
    rw [Multiset.mem_toFinset, Multiset.mem_lists_iff] at hi
    rw [ofFn_getD (by rw [← hα, hi]; simp)]
    exact hi.symm
  · exact fun h => ⟨List.ofFn w, by rw [Multiset.mem_toFinset, Multiset.mem_lists_iff]; exact h.symm,
      getD_ofFn w⟩

variable {A : Type*} [Ring A] [Algebra k A] {α : Multiset ℤ}

/-- **The relations of `LevelOneKLR` are relations of the Khovanov–Lauda–Rouquier algebra.** -/
theorem BlockKLR.relations (s : BlockKLR A α) (hα : Multiset.card α = n) :
    Relations (quiverQ k) (words n α) (fun w => s.e (List.ofFn w)) s.y s.ψ where
  e_mul_self _ := s.e_mul_self _
  e_mul_ne _ _ h := s.e_mul_ne _ _ fun h' => h (List.ofFn_injective h')
  e_eq_zero w h := s.e_block _ fun h' => h ((mem_words hα w).2 h')
  sum_e := by
    rw [← s.sum_e]
    refine Finset.sum_bij' (fun w _ => List.ofFn w) (fun i _ r => i.getD r 0)
      (fun w hw => ?_) (fun i hi => Finset.mem_image_of_mem _ hi) (fun w _ => getD_ofFn w)
      (fun i hi => ofFn_getD ?_) fun _ _ => rfl
    · rw [Multiset.mem_toFinset, Multiset.mem_lists_iff]; exact ((mem_words hα w).1 hw).symm
    · rw [Multiset.mem_toFinset, Multiset.mem_lists_iff] at hi
      rw [← hα, hi]; simp
  y_comm _ _ _ _ := s.y_comm _ _
  y_e _ _ _ := s.y_e _ _
  ψ_e r hr w := by
    obtain ⟨u, v, rfl, h1, h2⟩ := ofFn_split w r hr
    rw [h1, h2]; exact s.ψ_e _ _ _ _
  ψ_y_far _ _ _ _ h1 h2 := s.ψ_y_far _ _ h1 h2
  ψ_ψ_far _ _ h _ := s.ψ_ψ_far _ _ h
  ψ_y_succ r hr w := by
    obtain ⟨u, v, rfl, h1, -⟩ := ofFn_split w r hr
    rw [h1, sub_mul]
    split_ifs with h
    · rw [← h, s.ψ_y_eq, add_mul, one_mul, add_sub_cancel_left]
    · rw [s.ψ_y_ne _ _ _ _ h, sub_self]
  y_succ_ψ r hr w := by
    obtain ⟨u, v, rfl, h1, -⟩ := ofFn_split w r hr
    rw [h1, sub_mul]
    split_ifs with h
    · rw [← h, s.y_ψ_eq, add_mul, one_mul, add_sub_cancel_left]
    · rw [s.y_ψ_ne _ _ _ _ h, sub_self]
  ψ_sq r hr w := by
    obtain ⟨u, v, rfl, h1, -⟩ := ofFn_split w r hr
    rw [h1, quiverQ]
    split_ifs with h h' h'
    · rw [← h, s.ψ_sq_eq, eval₂, Finsupp.sum_zero_index, zero_mul]
    · rw [h', s.ψ_sq_up, eval₂_sub, eval₂_single, eval₂_single]; simp
    · rw [h', s.ψ_sq_down, eval₂_sub, eval₂_single, eval₂_single]; simp
    · rw [s.ψ_sq_far _ _ _ _ h (by assumption) h', eval₂_single]; simp
  ψ_braid r hr w := by
    obtain ⟨u, v, rfl, h1⟩ := ofFn_split₃ w r hr
    rw [h1, sub_mul]
    split_ifs with h
    · rw [← h, quiverQ]
      split_ifs with h0 h' h'
      · rw [s.braid _ _ _ _ _ (by rintro ⟨-, h2 | h2⟩ <;> omega), sub_self, divDiff,
          Finsupp.sum_zero_index, zero_mul]
      · rw [h', s.braid_up, divDiff_sub, divDiff_single, divDiff_single, add_mul]; simp
      · rw [h', s.braid_down, divDiff_sub, divDiff_single, divDiff_single, sub_mul]; simp
      · rw [s.braid _ _ _ _ _ (by rintro ⟨-, h2 | h2⟩ <;> omega), sub_self, divDiff_single]; simp
    · rw [s.braid _ _ _ _ _ (fun h' => h h'.1), sub_self]

/-- The homomorphism from the Khovanov–Lauda–Rouquier algebra to its level-one quotient. -/
noncomputable def toLevelOne (hα : Multiset.card α = n) :
    KLRAlgebra (quiverQ k) (words n α) →ₐ[k] LevelOneKLRAlgebra k α :=
  KLRAlgebra.lift ((LevelOneKLRAlgebra.system k α).relations k hα)

/-- **The level-one algebra is a quotient of the Khovanov–Lauda–Rouquier algebra.** -/
theorem toLevelOne_surjective (hα : Multiset.card α = n) :
    Function.Surjective (toLevelOne k hα) := by
  rw [← AlgHom.range_eq_top, eq_top_iff, ← LevelOneKLRAlgebra.adjoin_eq_top, Algebra.adjoin_le_iff]
  rintro _ ((⟨i, rfl⟩ | ⟨r, rfl⟩) | ⟨r, rfl⟩)
  · by_cases hi : i.length = n
    · exact ⟨KLRAlgebra.e _ _ fun r => i.getD r 0, (KLRAlgebra.lift_e _ _).trans
        (congrArg (LevelOneKLRAlgebra.system k α).e (ofFn_getD hi))⟩
    · rw [(LevelOneKLRAlgebra.system k α).e_block i fun h => hi (by rw [← hα, ← h]; simp)]
      exact Subalgebra.zero_mem _
  · by_cases hr : r < n
    · exact ⟨KLRAlgebra.y _ _ r, KLRAlgebra.lift_y _ hr⟩
    · rw [(LevelOneKLRAlgebra.system k α).y_out r (by omega)]
      exact Subalgebra.zero_mem _
  · by_cases hr : r + 1 < n
    · exact ⟨KLRAlgebra.ψ _ _ r, KLRAlgebra.lift_ψ _ hr⟩
    · rw [(LevelOneKLRAlgebra.system k α).ψ_out r (by omega)]
      exact Subalgebra.zero_mem _

/-! ## The kernel -/

section Quotient

variable {e : (Fin n → ℤ) → A} {y ψ : ℕ → A}

/-- The idempotent of a list: that of the word if the list has length `n`, and `0` otherwise. -/
def listE (e : (Fin n → ℤ) → A) (i : List ℤ) : A :=
  if i.length = n then e fun r => i.getD r 0 else 0

omit [Algebra k A] in
theorem listE_ofFn (e : (Fin n → ℤ) → A) (w : Fin n → ℤ) : listE e (List.ofFn w) = e w := by
  rw [listE, if_pos (by simp), getD_ofFn]

omit [Algebra k A] in
/-- A list with two marked neighbouring letters is `0` for `listE`, or it is a word with these
letters. -/
theorem listE_split (e : (Fin n → ℤ) → A) (u : List ℤ) (x z : ℤ) (v : List ℤ) :
    (listE e (u ++ x :: z :: v) = 0 ∧ listE e (u ++ z :: x :: v) = 0) ∨
    ∃ (hr : u.length + 1 < n) (w : Fin n → ℤ), w ⟨u.length, Nat.lt_of_succ_lt hr⟩ = x ∧
      w ⟨u.length + 1, hr⟩ = z ∧ listE e (u ++ x :: z :: v) = e w ∧
      listE e (u ++ z :: x :: v) = e (swapAt u.length hr w) := by
  by_cases hl : (u ++ x :: z :: v).length = n
  · have hr : u.length + 1 < n := by rw [← hl]; simp
    refine .inr ⟨hr, fun r => (u ++ x :: z :: v).getD r 0, by simp, by simp, if_pos hl, ?_⟩
    obtain ⟨u', v', hu, h1, h2⟩ := ofFn_split (fun r : Fin n => (u ++ x :: z :: v).getD r 0) _ hr
    rw [ofFn_getD hl] at h1
    obtain ⟨rfl, h3⟩ := List.append_inj h1 hu.symm
    simp only [List.cons.injEq] at h3
    rw [← listE_ofFn e, h2, ← h3.1, ← h3.2.1, ← h3.2.2]
  · have hl' : (u ++ z :: x :: v).length ≠ n := fun h => hl (by simpa using h)
    exact .inl ⟨if_neg hl, if_neg hl'⟩

omit [Algebra k A] in
theorem listE_split₃ (e : (Fin n → ℤ) → A) (u : List ℤ) (x z t : ℤ) (v : List ℤ) :
    listE e (u ++ x :: z :: t :: v) = 0 ∨
    ∃ (hr : u.length + 2 < n) (w : Fin n → ℤ), w ⟨u.length, by omega⟩ = x ∧
      w ⟨u.length + 1, by omega⟩ = z ∧ w ⟨u.length + 2, hr⟩ = t ∧
      listE e (u ++ x :: z :: t :: v) = e w := by
  by_cases hl : (u ++ x :: z :: t :: v).length = n
  · have hr : u.length + 2 < n := by rw [← hl]; simp
    exact .inr ⟨hr, fun r => (u ++ x :: z :: t :: v).getD r 0, by simp, by simp, by simp,
      if_pos hl⟩
  · exact .inl (if_neg hl)

variable {k}

/-- **Elements with the relations of the Khovanov–Lauda–Rouquier algebra and the cyclotomic
relations** satisfy the relations of the level-one algebra. -/
def Relations.blockKLR (h : Relations (quiverQ k) (words n α) e y ψ) (hα : Multiset.card α = n)
    (hy : ∀ (h0 : 0 < n) (w : Fin n → ℤ), w ⟨0, h0⟩ = 0 → y 0 * e w = 0)
    (he : ∀ (h0 : 0 < n) (w : Fin n → ℤ), w ⟨0, h0⟩ ≠ 0 → e w = 0) : BlockKLR A α where
  e := listE e
  y r := if r < n then y r else 0
  ψ r := if r + 1 < n then ψ r else 0
  e_mul_self i := by
    unfold listE; split_ifs
    · exact h.e_mul_self _
    · exact mul_zero _
  e_mul_ne i j hij := by
    unfold listE; split_ifs with hi hj
    · refine h.e_mul_ne _ _ fun hw => hij ?_
      rw [← ofFn_getD hi, ← ofFn_getD hj, hw]
    all_goals simp
  y_comm r s := by
    split_ifs with hr hs
    · exact h.y_comm r s hr hs
    all_goals simp
  y_e r i := by
    unfold listE; split_ifs with hr
    · exact h.y_e r _ hr
    all_goals simp
  ψ_e u x z v := by
    rcases listE_split e u x z v with ⟨h1, h2⟩ | ⟨hr, w, -, -, h1, h2⟩
    · rw [h1, h2, mul_zero, zero_mul]
    · rw [h1, h2, if_pos hr, h.ψ_e _ hr]
  ψ_y_far r s h1 h2 := by
    split_ifs with hr hs
    · exact h.ψ_y_far r s hr hs h1 h2
    all_goals simp
  ψ_ψ_far r s h1 := by
    split_ifs with hr hs
    · exact h.ψ_ψ_far r s h1 hs
    all_goals simp
  ψ_y_ne u x z v hxz := by
    rcases listE_split e u x z v with ⟨h1, -⟩ | ⟨hr, w, hx, hz, h1, -⟩
    · simp [h1]
    · have := h.ψ_y_succ _ hr w
      rw [hx, hz, if_neg hxz, sub_mul, sub_eq_zero] at this
      rw [h1, if_pos hr, if_pos hr, if_pos (by omega), this]
  ψ_y_eq u x v := by
    rcases listE_split e u x x v with ⟨h1, -⟩ | ⟨hr, w, hx, hz, h1, -⟩
    · simp [h1]
    · have := h.ψ_y_succ _ hr w
      rw [hx, hz, if_pos rfl, sub_mul, sub_eq_iff_eq_add'] at this
      rw [h1, if_pos hr, if_pos hr, if_pos (by omega), this, add_mul, one_mul]
  y_ψ_ne u x z v hxz := by
    rcases listE_split e u x z v with ⟨h1, -⟩ | ⟨hr, w, hx, hz, h1, -⟩
    · simp [h1]
    · have := h.y_succ_ψ _ hr w
      rw [hx, hz, if_neg hxz, sub_mul, sub_eq_zero] at this
      rw [h1, if_pos hr, if_pos hr, if_pos (by omega), this]
  y_ψ_eq u x v := by
    rcases listE_split e u x x v with ⟨h1, -⟩ | ⟨hr, w, hx, hz, h1, -⟩
    · simp [h1]
    · have := h.y_succ_ψ _ hr w
      rw [hx, hz, if_pos rfl, sub_mul, sub_eq_iff_eq_add'] at this
      rw [h1, if_pos hr, if_pos hr, if_pos (by omega), this, add_mul, one_mul]
  ψ_sq_eq u x v := by
    rcases listE_split e u x x v with ⟨h1, -⟩ | ⟨hr, w, hx, hz, h1, -⟩
    · simp [h1]
    · rw [h1, if_pos hr, h.ψ_sq _ hr, hx, hz, quiverQ, if_pos rfl, eval₂, Finsupp.sum_zero_index,
        zero_mul]
  ψ_sq_far u x z v h1 h2 h3 := by
    rcases listE_split e u x z v with ⟨h4, -⟩ | ⟨hr, w, hx, hz, h4, -⟩
    · simp [h4]
    · rw [h4, if_pos hr, h.ψ_sq _ hr, hx, hz, quiverQ, if_neg h1, if_neg h2, if_neg h3,
        eval₂_single]
      simp
  ψ_sq_up u x v := by
    rcases listE_split e u x (x + 1) v with ⟨h4, -⟩ | ⟨hr, w, hx, hz, h4, -⟩
    · simp [h4]
    · rw [h4, if_pos hr, if_pos hr, if_pos (by omega), h.ψ_sq _ hr, hx, hz, quiverQ,
        if_neg (by omega), if_pos rfl, eval₂_sub, eval₂_single, eval₂_single]
      simp
  ψ_sq_down u x v := by
    rcases listE_split e u (x + 1) x v with ⟨h4, -⟩ | ⟨hr, w, hx, hz, h4, -⟩
    · simp [h4]
    · rw [h4, if_pos hr, if_pos hr, if_pos (by omega), h.ψ_sq _ hr, hx, hz, quiverQ,
        if_neg (by omega), if_neg (by omega), if_pos rfl, eval₂_sub, eval₂_single, eval₂_single]
      simp
  braid u x z t v h1 := by
    rcases listE_split₃ e u x z t v with h4 | ⟨hr, w, hx, hz, ht, h4⟩
    · simp [h4]
    · have := h.ψ_braid _ hr w
      rw [hx, hz, ht, sub_mul] at this
      rw [h4, if_pos (by omega), if_pos hr, eq_comm, ← sub_eq_zero, this]
      split_ifs with h2
      · rw [quiverQ]
        split_ifs with h3 h5 h5
        · rw [divDiff, Finsupp.sum_zero_index, zero_mul]
        · exact absurd ⟨h2, .inl h5⟩ h1
        · exact absurd ⟨h2, .inr h5⟩ h1
        · rw [divDiff_single]; simp
      · rfl
  braid_up u x v := by
    rcases listE_split₃ e u x (x + 1) x v with h4 | ⟨hr, w, hx, hz, ht, h4⟩
    · simp [h4]
    · have := h.ψ_braid _ hr w
      rw [hx, hz, ht, if_pos rfl, quiverQ, if_neg (by omega), if_pos rfl, divDiff_sub,
        divDiff_single, divDiff_single, sub_mul, sub_eq_iff_eq_add] at this
      rw [h4, if_pos (by omega), if_pos hr, add_mul, this]
      simp
  braid_down u x v := by
    rcases listE_split₃ e u (x + 1) x (x + 1) v with h4 | ⟨hr, w, hx, hz, ht, h4⟩
    · simp [h4]
    · have := h.ψ_braid _ hr w
      rw [hx, hz, ht, if_pos rfl, quiverQ, if_neg (by omega), if_neg (by omega), if_pos rfl,
        divDiff_sub, divDiff_single, divDiff_single, sub_mul, sub_eq_iff_eq_add] at this
      rw [h4, if_pos (by omega), if_pos hr, sub_mul, this]
      simp
  cyclotomic v := by
    unfold listE; split_ifs with h0 h1 h1
    · exact hy h0 _ (by simp)
    all_goals simp
  cyclotomic_ne x v hx := by
    unfold listE; split_ifs with h1
    · exact he (by rw [← h1]; simp) _ (by simpa using hx)
    · rfl
  e_block i hi := by
    unfold listE; split_ifs with h1
    · exact h.e_eq_zero _ fun h2 => hi (by rw [← (mem_words hα _).1 h2, ofFn_getD h1])
    · rfl
  y_out r hr := if_neg (by omega)
  ψ_out r hr := if_neg (by omega)
  sum_e := by
    rw [← h.sum_e]
    refine Finset.sum_bij' (fun i _ r => i.getD r 0) (fun w _ => List.ofFn w)
      (fun i hi => Finset.mem_image_of_mem _ hi) (fun w hw => ?_) (fun i hi => ofFn_getD ?_)
      (fun w _ => getD_ofFn w) fun i hi => if_pos ?_
    · rw [Multiset.mem_toFinset, Multiset.mem_lists_iff]; exact ((mem_words hα w).1 hw).symm
    all_goals
      rw [Multiset.mem_toFinset, Multiset.mem_lists_iff] at hi
      rw [← hα, hi]; simp

variable (k) in
/-- The cyclotomic relations: the first dot on a word that starts with `0`, and the idempotent of a
word that does not. -/
def cyclotomicSet (n : ℕ) (α : Multiset ℤ) : Set (KLRAlgebra (quiverQ k) (words n α)) :=
  {a | ∃ (h0 : 0 < n) (w : Fin n → ℤ), w ⟨0, h0⟩ = 0 ∧ a = KLRAlgebra.y _ _ 0 * KLRAlgebra.e _ _ w}
    ∪ {a | ∃ (h0 : 0 < n) (w : Fin n → ℤ), w ⟨0, h0⟩ ≠ 0 ∧ a = KLRAlgebra.e _ _ w}

/-- Two homomorphisms that agree on the generators are equal. -/
theorem hom_ext {Q : ℤ → ℤ → (ℕ × ℕ →₀ k)} {S : Finset (Fin n → ℤ)} {f g : KLRAlgebra Q S →ₐ[k] A}
    (h1 : ∀ w, f (KLRAlgebra.e Q S w) = g (KLRAlgebra.e Q S w))
    (h2 : ∀ r, r < n → f (KLRAlgebra.y Q S r) = g (KLRAlgebra.y Q S r))
    (h3 : ∀ r, r + 1 < n → f (KLRAlgebra.ψ Q S r) = g (KLRAlgebra.ψ Q S r)) : f = g := by
  refine RingQuot.ringQuot_ext' k _ _ (FreeAlgebra.hom_ext (funext fun x => ?_))
  cases x with
  | e w => exact h1 w
  | y r =>
    by_cases hr : r < n
    · exact h2 r hr
    · have : KLRAlgebra.mk Q S (FreeAlgebra.ι k (.y r)) = 0 := by
        simpa using KLRAlgebra.mk_rel (Rel.y_zero (Q := Q) (S := S) r (by omega))
      exact (congrArg f this).trans ((map_zero f).trans ((congrArg g this).trans (map_zero g)).symm)
  | ψ r =>
    by_cases hr : r + 1 < n
    · exact h3 r hr
    · have : KLRAlgebra.mk Q S (FreeAlgebra.ι k (.ψ r)) = 0 := by
        simpa using KLRAlgebra.mk_rel (Rel.ψ_zero (Q := Q) (S := S) r (by omega))
      exact (congrArg f this).trans ((map_zero f).trans ((congrArg g this).trans (map_zero g)).symm)

/-- A homomorphism from the Khovanov–Lauda–Rouquier algebra that kills the cyclotomic relations
factors through the level-one algebra. -/
theorem exists_factor (hα : Multiset.card α = n)
    (f : KLRAlgebra (quiverQ k) (words n α) →ₐ[k] A) (hf : ∀ a ∈ cyclotomicSet k n α, f a = 0) :
    ∃ g : LevelOneKLRAlgebra k α →ₐ[k] A, g.comp (toLevelOne k hα) = f := by
  have R := (KLRAlgebra.relations (quiverQ k) (words n α)).map (k := k) (Q := quiverQ k) f fun _ _ => by
    ext; simp
  let S := R.blockKLR hα
    (fun h0 w hw => by simpa using hf _ (.inl ⟨h0, w, hw, rfl⟩))
    (fun h0 w hw => by simpa using hf _ (.inr ⟨h0, w, hw, rfl⟩))
  refine ⟨LevelOneKLRAlgebra.lift S, hom_ext ?_ ?_ ?_⟩
  · intro w
    exact (congrArg _ (KLRAlgebra.lift_e _ w)).trans
      ((LevelOneKLRAlgebra.lift_e S _).trans (listE_ofFn (fun w => f (KLRAlgebra.e _ _ w)) w))
  · intro r hr
    exact (congrArg _ (KLRAlgebra.lift_y _ hr)).trans
      ((LevelOneKLRAlgebra.lift_y S r).trans (if_pos hr))
  · intro r hr
    exact (congrArg _ (KLRAlgebra.lift_ψ _ hr)).trans
      ((LevelOneKLRAlgebra.lift_ψ S r).trans (if_pos hr))

/-- **The level-one algebra is the cyclotomic quotient**: the kernel of the projection from the
Khovanov–Lauda–Rouquier algebra is the two-sided ideal generated by the cyclotomic relations. -/
theorem ker_toLevelOne (hα : Multiset.card α = n) :
    TwoSidedIdeal.ker (toLevelOne k hα) = TwoSidedIdeal.span (cyclotomicSet k n α) := by
  set I := TwoSidedIdeal.span (cyclotomicSet k n α) with hI
  have hmk : ∀ a, I.ringCon.mk' a = 0 ↔ a ∈ I := fun a => by
    rw [← TwoSidedIdeal.mem_ker, TwoSidedIdeal.ker_ringCon_mk']
  refine le_antisymm (fun a ha => ?_) (TwoSidedIdeal.span_le.2 ?_)
  · obtain ⟨g, hg⟩ := exists_factor hα (AlgHom.mk I.ringCon.mk' fun _ => rfl)
      fun a ha => (hmk a).2 (TwoSidedIdeal.subset_span ha)
    rw [← hmk]
    refine (DFunLike.congr_fun hg a).symm.trans ?_
    exact (congrArg g ((TwoSidedIdeal.mem_ker _).1 ha)).trans (map_zero g)
  · rintro _ (⟨h0, w, hw, rfl⟩ | ⟨h0, w, hw, rfl⟩) <;>
      refine (TwoSidedIdeal.mem_ker _).2 ?_
    · rw [map_mul]
      refine (congrArg₂ (· * ·) (KLRAlgebra.lift_y _ h0) (KLRAlgebra.lift_e _ w)).trans ?_
      obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero h0.ne'
      have := (LevelOneKLRAlgebra.system k α).cyclotomic (List.ofFn fun r => w r.succ)
      rwa [List.ofFn_succ, show w 0 = 0 from hw]
    · refine (KLRAlgebra.lift_e _ w).trans ?_
      obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero h0.ne'
      rw [List.ofFn_succ]
      exact (LevelOneKLRAlgebra.system k α).cyclotomic_ne _ _ hw

end Quotient

end MathlibExt.KLR
