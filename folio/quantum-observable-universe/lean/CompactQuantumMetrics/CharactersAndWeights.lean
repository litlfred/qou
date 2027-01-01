import CompactQuantumMetrics.OqSLCharacters
import MathlibExt.StrandWeights

/-!
# Characters and weights of charged strands

The statement of `prop:characters-and-weights` in one theorem. The parts are proved in `OqSLCharacters` and
`MathlibExt.StrandWeights`. The states of several charged strands are modelled by subsets, which is an assumption of the
proposition.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat

open Finset MathlibExt.ExteriorWeights MathlibExt.StrandWeights

/-- **Characters and weights of charged strands.** -/
theorem characters_and_weights {R : Type*} [CommRing R] (q : Rˣ) :
    -- 1. the characters are the diagonal tuples of product one, and convolution is the product
    ((q : R) ^ 2 - 1 ∈ nonZeroDivisors R → ∀ (n : ℕ) (χ : OqSL R q n →ₐ[R] R),
      ∃ (t : Fin n → R) (ht : ∏ i, t i = 1), χ = diagChar t ht) ∧
    (∀ (n : ℕ) (t : Fin n → R) (ht : ∏ i, t i = 1) (i j : Fin n),
      diagChar (q := q) t ht (slx R q n i j) = if i = j then t i else 0) ∧
    (∀ (n : ℕ) (t s : Fin n → R) (ht : ∏ i, t i = 1) (hs : ∏ i, s i = 1),
      (Algebra.TensorProduct.lift (diagChar (q := q) t ht) (diagChar s hs) fun _ _ => Commute.all _ _).comp
        (slComul R q n) = diagChar (fun i => t i * s i) (by rw [prod_mul_distrib, ht, hs, one_mul])) ∧
    (∀ χ ψ : OqSL R q 1 →ₐ[R] R, χ = ψ) ∧
    (∀ n, 2 ≤ n → Nontrivial R → (∃ (χ : OqSL R 1 n →ₐ[R] R) (i j : Fin n), i ≠ j ∧ χ (slx R 1 n i j) ≠ 0) ∧
      ∃ (χ : OqSL R (-1) n →ₐ[R] R) (i j : Fin n), i ≠ j ∧ χ (slx R (-1) n i j) ≠ 0) ∧
    -- 2. the action on the fundamental comodule
    (∀ (n : ℕ) (t : Fin n → R) (ht : ∏ i, t i = 1) (v : Fin n → R) (j : Fin n),
      ∑ i, v i * diagChar (q := q) t ht (slx R q n i j) = t j * v j) ∧
    -- 3. and 4. the weights of several charged strands
    ∀ (r : ℕ) (k : Fin r → ℕ) (x : Fin r → ℤ),
      (∀ s, (wt (single k x) s).2 = ∑ i, x i * level k s i) ∧
      ((∀ i, k i = 1 → x i ≠ 0) → ((evens (single k x)).map Neg.neg = odds (single k x) ↔
        Odd (∑ i, k i) ∧ ∑ i, (k i : ℤ) * x i = 0)) ∧
      (Even (∑ i, k i) → 0 < ∑ i, k i →
        ((evens (single k x)).map Neg.neg = evens (single k x) ↔ ∑ i, (k i : ℤ) * x i = 0) ∧
        ((odds (single k x)).map Neg.neg = odds (single k x) ↔ ∑ i, (k i : ℤ) * x i = 0)) ∧
      wt (single k x) ∅ = 0 ∧ wt (single k x) univ = (0, ∑ i, k i * x i) ∧
      (wt (single k x) univ = wt (single k x) ∅ ↔ ∑ i, (k i : ℤ) * x i = 0) := by
  refine ⟨fun hq n χ => ?_, fun n t ht i j => diagChar_slx .., fun n t s ht hs => diagChar_mul t s ht hs, char_unique_one,
    fun n hn _ => ⟨?_, ?_⟩, fun n t ht v j => diagChar_act t ht v j, fun r k x => ⟨charge_wt k x, even_dual_odd_iff k x,
    fun hN h0 => ⟨even_self_dual_iff k x hN, ?_⟩, wt_empty k x, wt_full k x, full_eq_empty_iff k x⟩⟩
  · exact ⟨_, prod_char hq χ, ((charEquiv n hq).left_inv χ).symm⟩
  · have h : (⟨0, by omega⟩ : Fin n) ≠ ⟨1, by omega⟩ := by simp
    obtain ⟨χ, hχ⟩ := exists_char_one (R := R) h
    exact ⟨χ, _, _, h, by rw [hχ]; exact one_ne_zero⟩
  · have h : (⟨0, by omega⟩ : Fin n) ≠ ⟨1, by omega⟩ := by simp
    obtain ⟨χ, hχ⟩ := exists_char_neg_one (R := R) (Equiv.swap (⟨0, by omega⟩ : Fin n) ⟨1, by omega⟩)
    exact ⟨χ, _, _, h, by rw [hχ, Equiv.swap_apply_left]; simp⟩
  · have : Nonempty (Single k) := Fintype.card_pos_iff.1 (by rwa [card_single])
    exact odd_self_dual_iff k x hN

end QOU.AlgebraicSubstrate.OqMat
