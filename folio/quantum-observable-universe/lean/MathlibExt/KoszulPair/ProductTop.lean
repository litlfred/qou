import MathlibExt.KoszulPair.QuantumCrossing
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.List.Sort
import Mathlib.Data.Finset.Sort
import Mathlib.Order.Prod.Lex.Basic
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Data.Set.Finite.List
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# The top degree of the exterior states of a product of two strands

* `word_mem_sorted`: let `x a` be elements of an algebra, for `a` in a finite linear order. If `x a * x b` with `b ≤ a`
  is always a combination of products `x c * x d` with `c < a`, then every word is a combination of strictly
  increasing words of the same length.
* `word_eq_zero`: so words longer than the number of letters are zero.
* `word_top`: a word with as many letters as there are is a multiple of the increasing one.
* `ProductRelations`: the exterior relations of the states `x (i, j)` of a product of strands with `k` and `l` states.
* `ProductRelations.of_crossings`: they follow from `σ' = -σ⁻¹` for the two quantum crossings, if `q + q⁻¹` is a unit.
* `ProductRelations.top`: no nonzero word has more than `k * l` letters. `ProductRelations.top_state`: those
  with `k * l` letters are multiples
  of one.

That the one top state is not zero is not proved here.
-/

set_option autoImplicit false

namespace MathlibExt.KoszulPair.ProductTop

open Submodule

section Words

variable {R A α : Type*} [CommRing R] [Ring A] [Algebra R A] [LinearOrder α]

/-- The product of the letters of a word. -/
def word (x : α → A) (w : List α) : A := (w.map x).prod

/-- The combinations of strictly increasing words of length `n`. -/
def sorted (R : Type*) [CommRing R] [Algebra R A] (x : α → A) (n : ℕ) : Submodule R A :=
  span R {y | ∃ w : List α, w.length = n ∧ w.Pairwise (· < ·) ∧ word x w = y}

/-- **Every word is a combination of strictly increasing words.** -/
theorem word_mem_sorted [Finite α] {x : α → A}
    (h : ∀ a b, b ≤ a → x a * x b ∈ span R {y | ∃ c d, c < a ∧ x c * x d = y}) (n : ℕ) (w : List α)
    (hw : w.length = n) : word x w ∈ sorted R x n := by
  have : Finite {w : List α // w.length = n} := (List.finite_length_eq α n).to_subtype
  have wf : WellFounded fun u v : {w : List α // w.length = n} => u.1 < v.1 :=
    Finite.wellFounded_of_trans_of_irrefl _
  refine wf.induction (C := fun u => word x u.1 ∈ sorted R x n) ⟨w, hw⟩ fun ⟨u, hu⟩ ih => ?_
  by_cases s : u.Pairwise (· < ·)
  · exact subset_span ⟨u, hu, s, rfl⟩
  rw [← List.isChain_iff_pairwise, List.isChain_iff_forall_rel_of_append_cons_cons] at s
  push Not at s
  obtain ⟨a, b, l₁, l₂, rfl, hab⟩ := s
  let f : A →ₗ[R] A := (LinearMap.mulRight R (word x l₂)) ∘ₗ (LinearMap.mulLeft R (word x l₁))
  have e : ∀ c d, f (x c * x d) = word x (l₁ ++ c :: d :: l₂) := fun c d => by
    simp [f, word, mul_assoc]
  have m : span R {y | ∃ c d, c < a ∧ x c * x d = y} ≤ (sorted R x n).comap f := span_le.2 (by
    rintro _ ⟨c, d, hc, rfl⟩
    change f (x c * x d) ∈ sorted R x n
    rw [e]
    exact ih ⟨l₁ ++ c :: d :: l₂, by simpa using hu⟩ (List.append_left_lt (List.Lex.rel hc)))
  rw [← e]
  exact m (h a b hab)

/-- Words longer than the alphabet vanish. -/
theorem word_eq_zero [Fintype α] {x : α → A}
    (h : ∀ a b, b ≤ a → x a * x b ∈ span R {y | ∃ c d, c < a ∧ x c * x d = y}) (w : List α)
    (hw : Fintype.card α < w.length) : word x w = 0 := by
  have m := word_mem_sorted h _ w rfl
  have z : sorted R x w.length = ⊥ := by
    refine (span_eq_bot).2 ?_
    rintro _ ⟨v, hv, s, rfl⟩
    have nd : v.Nodup := s.imp fun h => ne_of_lt h
    have := nd.length_le_card
    omega
  rwa [z, mem_bot] at m

/-- **There is at most one top state**: a word with as many letters as the alphabet is a multiple of the increasing
one. -/
theorem word_top [Fintype α] {x : α → A}
    (h : ∀ a b, b ≤ a → x a * x b ∈ span R {y | ∃ c d, c < a ∧ x c * x d = y}) (w : List α)
    (hw : w.length = Fintype.card α) :
    word x w ∈ span R {word x ((Finset.univ : Finset α).sort (· ≤ ·))} := by
  refine span_mono ?_ (word_mem_sorted h _ w hw)
  rintro _ ⟨v, hv, s, rfl⟩
  have nd : v.Nodup := s.imp fun h => ne_of_lt h
  have t : v.toFinset = Finset.univ := Finset.eq_univ_of_card _ (by rw [List.toFinset_card_of_nodup nd, hv])
  have : v = (Finset.univ : Finset α).sort (· ≤ ·) := by
    rw [← t]; exact (List.toFinset_sort (· ≤ ·) nd).2 (s.imp le_of_lt) |>.symm
  rw [← this]; rfl

end Words

/-- **The exterior relations of a product of two strands**, for the states `x (i, j)`. They are the relation
`σ' = -σ⁻¹` on the kinds of pairs of states (`ProductRelations.of_crossings`). -/
structure ProductRelations {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (q : Rˣ) {k l : ℕ}
    (x : Fin k ×ₗ Fin l → A) : Prop where
  square : ∀ i j, x (toLex (i, j)) * x (toLex (i, j)) = 0
  row : ∀ i j j', j < j' →
    x (toLex (i, j')) * x (toLex (i, j)) = -(q : R) • (x (toLex (i, j)) * x (toLex (i, j')))
  column : ∀ i i' j, i < i' →
    x (toLex (i', j)) * x (toLex (i, j)) = -(q : R) • (x (toLex (i, j)) * x (toLex (i', j)))
  diagonal : ∀ i i' j j', i < i' → j < j' →
    x (toLex (i', j')) * x (toLex (i, j)) = -(x (toLex (i, j)) * x (toLex (i', j')))
  antidiagonal : ∀ i i' j j', i < i' → j < j' →
    x (toLex (i', j)) * x (toLex (i, j')) =
      -(q - (q⁻¹ : Rˣ) : R) • (x (toLex (i, j)) * x (toLex (i', j'))) - x (toLex (i, j')) * x (toLex (i', j))

namespace ProductRelations

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {q : Rˣ} {k l : ℕ} {x : Fin k ×ₗ Fin l → A}

theorem reduce (H : ProductRelations q x) (a b : Fin k ×ₗ Fin l) (hab : b ≤ a) :
    x a * x b ∈ span R {y | ∃ c d, c < a ∧ x c * x d = y} := by
  obtain ⟨i', j', rfl⟩ : ∃ i j, a = toLex (i, j) := ⟨_, _, rfl⟩
  obtain ⟨i, j, rfl⟩ : ∃ i j, b = toLex (i, j) := ⟨_, _, rfl⟩
  have g : ∀ {c d}, c < toLex (i', j') → x c * x d ∈ span R {y | ∃ c d, c < toLex (i', j') ∧ x c * x d = y} :=
    fun hc => subset_span ⟨_, _, hc, rfl⟩
  rcases Prod.Lex.toLex_le_toLex.1 hab with hi | ⟨hi, hj⟩
  · have lt : ∀ m, toLex (i, m) < toLex (i', j') := fun m => Prod.Lex.toLex_lt_toLex.2 (.inl hi)
    rcases lt_trichotomy j j' with hj | hj | hj
    · rw [H.diagonal i i' j j' hi hj]; exact neg_mem (g (lt _))
    · subst hj; rw [H.column i i' j hi]; exact smul_mem _ _ (g (lt _))
    · rw [H.antidiagonal i i' j' j hi hj]; exact sub_mem (smul_mem _ _ (g (lt _))) (g (lt _))
  · dsimp only at hi hj
    subst hi
    rcases hj.lt_or_eq with hj | hj
    · rw [H.row i j j' hj]; exact smul_mem _ _ (g (Prod.Lex.toLex_lt_toLex.2 (.inr ⟨rfl, hj⟩)))
    · subst hj; rw [H.square]; exact zero_mem _

/-- **The relations come from the crossings.** Let both strands have the quantum crossing with parameter `q` and scale
`1`. If the products `x (i, j) * x (i', j')` satisfy `σ' + σ⁻¹ = 0`, where `σ⁻¹ = σ - (q - q⁻¹)`, and `q + q⁻¹` is a
unit, they satisfy the exterior relations. -/
theorem of_crossings (hu : IsUnit (q + (q⁻¹ : Rˣ) : R))
    (h : ∀ (i i' : Fin k) (j j' : Fin l),
      (∑ c, ∑ d, crossing q 1 j j' c d • (x (toLex (i, c)) * x (toLex (i', d)))) +
        ((∑ c, ∑ d, crossing q 1 i i' c d • (x (toLex (c, j)) * x (toLex (d, j')))) -
          (q - (q⁻¹ : Rˣ) : R) • (x (toLex (i, j)) * x (toLex (i', j')))) = 0) : ProductRelations q x := by
  have sc : ∀ {m : ℕ} (i j : Fin m) (f : Fin m → Fin m → A), ∑ a, ∑ b, crossing q 1 i j a b • f a b =
      (if i = j then (q : R) else 1) • f j i + if i < j then (q - (q⁻¹ : Rˣ) : R) • f i j else 0 := fun i j f => by
    simp only [crossing, add_smul, Finset.sum_add_distrib, ite_smul, zero_smul, ite_and, Finset.sum_ite_irrel,
      Finset.sum_const_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true, Units.val_one, _root_.one_mul]
  simp only [sc] at h
  refine ⟨fun i j => ?_, fun i j j' hj => ?_, fun i i' j hi => ?_, fun i i' j j' hi hj => ?_,
    fun i i' j j' hi hj => ?_⟩
  · have e := h i i j j
    simp only [ite_true, lt_irrefl, ite_false, add_zero] at e
    have e' : (q + (q⁻¹ : Rˣ) : R) • (x (toLex (i, j)) * x (toLex (i, j))) = 0 := by
      rw [← e]; module
    exact hu.smul_eq_zero.1 e'
  · have e := h i i j j'
    simp only [hj.ne, hj, ite_true, lt_irrefl, ite_false, add_zero] at e
    rw [← sub_eq_zero, ← e]; module
  · have e := h i i' j j
    simp only [hi.ne, hi, ite_true, lt_irrefl, ite_false, add_zero] at e
    rw [← sub_eq_zero, ← e]; module
  · have e := h i i' j' j
    simp only [hi.ne, hi, hj.ne', hj.not_gt, ite_true, ite_false, add_zero] at e
    rw [← sub_eq_zero, ← e]; module
  · have e := h i i' j j'
    simp only [hi.ne, hi, hj.ne, hj, ite_true, ite_false] at e
    rw [← sub_eq_zero, ← e]; module

theorem card_states : Fintype.card (Fin k ×ₗ Fin l) = k * l := by
  rw [Fintype.card_lex, Fintype.card_prod, Fintype.card_fin, Fintype.card_fin]

/-- **No exterior state of the product has more than `k * l` strands.** -/
theorem top (H : ProductRelations q x) (w : List (Fin k ×ₗ Fin l)) (hw : k * l < w.length) : word x w = 0 :=
  word_eq_zero H.reduce w (by rwa [card_states])

/-- **There is at most one exterior state of degree `k * l`**, up to a factor. -/
theorem top_state (H : ProductRelations q x) (w : List (Fin k ×ₗ Fin l)) (hw : w.length = k * l) :
    word x w ∈ span R {word x ((Finset.univ : Finset (Fin k ×ₗ Fin l)).sort (· ≤ ·))} :=
  word_top H.reduce w (by rw [hw, card_states])

end ProductRelations

end MathlibExt.KoszulPair.ProductTop
