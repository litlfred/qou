import MathlibExt.QCommutationWord
import MathlibExt.PairPatternWords
import Mathlib.Tactic.LinearCombination

/-!
# The weight of a word of pair pattern

Letters `x (i, ε)` commute up to scalars, `x (i, ε) x (j, ε') = c ε' ε j i • x (j, ε') x (i, ε)` for
`i ≠ j`, where the coefficients satisfy the consistency conditions

* (A) `c ε ε' i j * c ε' ε j i = 1`,
* (B) `c ⋆ ⋆ i j * c 1 1 i j = 1` and `c ⋆ 1 i j * c 1 ⋆ i j = 1`.

On a word of pair pattern `V` a functional that factors over naturally ordered products takes the
value `pairWeight c V ε i * ∏ φ (x x)`, one covariance for each pair (`map_word_pairWeight`), as soon
as the covariance vanishes except in the form `φ (x 1 * x ⋆)`. The weight is the product of the
coefficients that arise when the second element of each pair is moved left to the first.

If all coefficients are signs that do not depend on `ε`, the covariances may be arbitrary
(`map_word_sign`), because then two letters with the same label commute with every such pair.

-- Ref: [blitvic2012-clt] §3, eqs. (A), (B), (28) (arXiv:1205.4003v1, pp. 7–10)
-/

namespace PairPatternWords

open PairPartitionWeight

variable {m : ℕ} {R : Type*} [CommRing R]

/-- **Eq. (28)**, the product of commutation coefficients of the word with labels `i` and signs `ε`:
for each crossing `w < w' < V w < V w'` the factor of `V w` and `w'`, for each nesting
`w < w' < V w' < V w` the factors of `V w` and `V w'` and of `V w` and `w'`. -/
def pairWeight (c : Bool → Bool → ℕ → ℕ → R) (V : Equiv.Perm (Fin m)) (ε : Fin m → Bool)
    (i : Fin m → ℕ) : R :=
  (∏ w, ∏ w', if w < w' ∧ w' < V w ∧ V w < V w' then
      c (ε (V w)) (ε w') (i (V w)) (i w') else 1) *
    ∏ w, ∏ w', if w < w' ∧ w' < V w' ∧ V w' < V w then
      c (ε (V w)) (ε (V w')) (i (V w)) (i (V w')) * c (ε (V w)) (ε w') (i (V w)) (i w') else 1

/-- Under (A) and (B) the inversion factors multiply to `pairWeight`. -/
theorem inversion_prod_eq_pairWeight {c : Bool → Bool → ℕ → ℕ → R}
    (hA : ∀ ε ε' i j, i ≠ j → c ε ε' i j * c ε' ε j i = 1)
    (hB1 : ∀ i j, i ≠ j → c true true i j * c false false i j = 1)
    (hB2 : ∀ i j, i ≠ j → c true false i j * c false true i j = 1)
    {V : Equiv.Perm (Fin m)} (hV : IsPairPartition V) {i : Fin m → ℕ} (hi : HasPattern V i)
    {ε : Fin m → Bool} (hε : ∀ w, w < V w → ε w = false ∧ ε (V w) = true) :
    (∏ k, ∏ l, if k < l ∧ i l < i k then c (ε l) (ε k) (i l) (i k) else 1) = pairWeight c V ε i := by
  have s1 {a b : ℕ} (h : a ≠ b) : c true false a b = c true false b a := by
    linear_combination c true false b a * hA true false a b h - c true false a b * hB2 b a h.symm
  have s2 {a b : ℕ} (h : a ≠ b) : c false false a b = c true true b a := by
    linear_combination c true true b a * hB1 a b h - c false false a b * hA true true a b h
  rw [inversion_prod_eq c (fun a b h => hB1 a b h.ne) (fun a b h => hB2 a b h.ne) hV i ε hi hε,
    pairWeight, ← Finset.prod_mul_distrib]
  unfold openers
  rw [Finset.prod_filter]
  refine Finset.prod_congr rfl fun w _ => ?_
  rw [← Finset.prod_mul_distrib]
  by_cases hw : w < V w
  swap
  · rw [if_neg hw]
    refine (Finset.prod_eq_one fun w' _ => ?_).symm
    rw [if_neg fun h => hw (h.1.trans h.2.1), if_neg fun h => hw (h.1.trans (h.2.1.trans h.2.2)),
      one_mul]
  rw [if_pos hw, Finset.prod_filter]
  refine Finset.prod_congr rfl fun w' _ => ?_
  by_cases hw' : w' < V w'
  swap
  · rw [if_neg hw', if_neg fun h => hw' (h.2.1.trans h.2.2), if_neg fun h => hw' h.2.1, one_mul]
  rw [if_pos hw']
  by_cases hww : w < w'
  swap
  · rw [if_neg hww, if_neg fun h => hww h.1, if_neg fun h => hww h.1, one_mul]
  rw [if_pos hww]
  have iV (k : Fin m) : i (V k) = i k := (hi k (V k)).2 (Or.inr rfl)
  rw [iV, iV, (hε w hw).2, (hε w' hw').1, (hε w' hw').2]
  unfold weight
  rcases lt_trichotomy (V w) w' with h | h | h
  · rw [if_pos h, if_neg fun h' => lt_asymm h h'.2.1,
      if_neg fun h' => lt_asymm (h.trans hw') h'.2.2, one_mul]
  · rw [← h, (hV w).2] at hw'
    exact absurd hw' (lt_asymm hw)
  have hne : i w ≠ i w' := fun e => by
    rcases (hi w w').1 e.symm with h' | h'
    · exact hww.ne' h'
    · exact h.ne h'
  rw [if_neg (lt_asymm h)]
  rcases lt_trichotomy (V w) (V w') with d | d | d
  · rw [if_pos d, if_pos ⟨hww, h, d⟩, if_neg fun h' => lt_asymm d h'.2.2, mul_one]
    rcases lt_or_gt_of_ne hne with e | e
    · rw [min_eq_left e.le, max_eq_right e.le]
    · rw [min_eq_right e.le, max_eq_left e.le, s1 hne]
  · exact absurd (V.injective d) hww.ne
  · rw [if_neg (lt_asymm d),
      if_neg (show ¬ (w < w' ∧ w' < V w ∧ V w < V w') from fun h' => lt_asymm d h'.2.2),
      if_pos (show w < w' ∧ w' < V w' ∧ V w' < V w from ⟨hww, hw', d⟩), one_mul]
    split_ifs with e
    · rfl
    · rw [s1 hne, s2 hne.symm]

variable {A : Type*} [Ring A] [Algebra R A] {φ : A →ₗ[R] R} {x : ℕ × Bool → A}
  {c : Bool → Bool → ℕ → ℕ → R}

/-- The covariances do not depend on the labels. -/
theorem prod_covariance (hcov : ∀ i ε ε', φ (x (i, ε) * x (i, ε')) = φ (x (0, ε) * x (0, ε')))
    {V : Equiv.Perm (Fin m)} {i : Fin m → ℕ} (hi : HasPattern V i) (ε : Fin m → Bool) :
    ∏ w ∈ (Finset.univ : Finset (Fin m)).filter (fun w => w < V w),
        φ (x (i w, ε w) * x (i (V w), ε (V w)))
      = ∏ w ∈ (Finset.univ : Finset (Fin m)).filter (fun w => w < V w),
        φ (x (0, ε w) * x (0, ε (V w))) :=
  Finset.prod_congr rfl fun w _ => by rw [(hi w (V w)).2 (Or.inr rfl)]; exact hcov _ _ _

/-- The value on a word of pair pattern, for coefficients with (A) and (B). -/
theorem map_word_pairWeight
    (hc : ∀ a p : ℕ × Bool, p.1 < a.1 → x a * x p = c p.2 a.2 p.1 a.1 • (x p * x a)) (h1 : φ 1 = 1)
    (hf : QCommutationWord.Factors φ x)
    (hcov : ∀ i ε ε', φ (x (i, ε) * x (i, ε')) = φ (x (0, ε) * x (0, ε')))
    (h0 : ∀ ε ε', ¬ (ε = false ∧ ε' = true) → φ (x (0, ε) * x (0, ε')) = 0)
    (hA : ∀ ε ε' i j, i ≠ j → c ε ε' i j * c ε' ε j i = 1)
    (hB1 : ∀ i j, i ≠ j → c true true i j * c false false i j = 1)
    (hB2 : ∀ i j, i ≠ j → c true false i j * c false true i j = 1)
    {V : Equiv.Perm (Fin m)} (hV : IsPairPartition V) {i : Fin m → ℕ} (hi : HasPattern V i)
    (ε : Fin m → Bool) :
    φ (List.ofFn fun l => x (i l, ε l)).prod
      = pairWeight c V ε i * ∏ w ∈ (Finset.univ : Finset (Fin m)).filter (fun w => w < V w),
          φ (x (0, ε w) * x (0, ε (V w))) := by
  rw [QCommutationWord.map_ofFn_pair hc h1 hf (fun l => (i l, ε l)) V hV hi,
    prod_covariance hcov hi]
  by_cases hε : ∀ w, w < V w → ε w = false ∧ ε (V w) = true
  · rw [← inversion_prod_eq_pairWeight hA hB1 hB2 hV hi hε]
  · push_neg at hε
    obtain ⟨w, hw, hne⟩ := hε
    rw [Finset.prod_eq_zero (Finset.mem_filter.2 ⟨Finset.mem_univ w, hw⟩)
      (h0 _ _ fun h => hne h.1 h.2), mul_zero, mul_zero]

/-- The value on a word of pair pattern, for coefficients that do not depend on `ε`: the inversion
factors do not depend on `ε`, so they may be computed for the word `1 ⋯ ⋆` on each pair. -/
theorem map_word_sign {s : ℕ → ℕ → R}
    (hc : ∀ a p : ℕ × Bool, p.1 < a.1 → x a * x p = s p.1 a.1 • (x p * x a)) (h1 : φ 1 = 1)
    (hf : QCommutationWord.Factors φ x)
    (hcov : ∀ i ε ε', φ (x (i, ε) * x (i, ε')) = φ (x (0, ε) * x (0, ε')))
    {V : Equiv.Perm (Fin m)} (hV : IsPairPartition V) {i : Fin m → ℕ} (hi : HasPattern V i)
    (ε : Fin m → Bool) :
    φ (List.ofFn fun l => x (i l, ε l)).prod
      = (∏ k, ∏ l, if k < l ∧ i l < i k then s (i l) (i k) else 1) *
        ∏ w ∈ (Finset.univ : Finset (Fin m)).filter (fun w => w < V w),
          φ (x (0, ε w) * x (0, ε (V w))) := by
  rw [QCommutationWord.map_ofFn_pair (c := fun p a => s p.1 a.1) hc h1 hf (fun l => (i l, ε l)) V hV
    hi, prod_covariance hcov hi]

end PairPatternWords
