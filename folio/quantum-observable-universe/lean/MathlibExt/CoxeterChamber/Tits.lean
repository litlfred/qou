import Mathlib.Tactic.Module
import Mathlib.GroupTheory.Coxeter.Length
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Tits' theorem on the action of a Coxeter group on its chambers

A Coxeter group `W` acts on a set `X`, and `l i : X → K` are functions with values in an ordered
commutative ring such that `l i (s i x) = -l i x` and `l i (s j x) = l i x + c i j * l j x`. Write
`cheb c k` for the polynomials with `cheb c 0 = 0`, `cheb c 1 = 1` and
`cheb c (k + 2) = c * cheb c (k + 1) - cheb c k`. The only condition on the coefficients is
`0 ≤ cheb (c i j) k` for `k ≤ M i j`; for `c = 2 cos (π / m)` these are the numbers
`sin (k π / m) / sin (π / m)`. The chamber is the set where every `l i` is non-negative.

* `nonneg_of_not_isRightDescent`: if `w s i` is longer than `w` and `x` lies in the chamber, then
  `l i (w⁻¹ x)` is non-negative.
* `smul_eq_and_mem_closure`: if `x` and `w x` both lie in the chamber, then `w x = x`, and `w` is a
  product of simple reflections whose walls contain `x`.

The usual statement for a representation is the case where `X` is the dual of the space of the
representation, and `l i` is the evaluation at the `i`-th simple root.

## References

* N. Bourbaki, *Groupes et algèbres de Lie*, chapter V, §4, no. 4. [bourbaki1968]

-- Ref: [bourbaki1968] N. Bourbaki, Groupes et algèbres de Lie, Chapitres IV, V et VI.
-/

set_option autoImplicit false

namespace MathlibExt.CoxeterChamber

open CoxeterSystem

/-- The rescaled Chebyshev polynomials of the second kind. -/
def cheb {K : Type*} [CommRing K] (c : K) : ℕ → K
  | 0 => 0
  | 1 => 1
  | (k + 2) => c * cheb c (k + 1) - cheb c k

variable {B W : Type*} [Group W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W)

/-- Every element is a shorter one, which `s` and `t` both lengthen, times an alternating word. -/
theorem exists_strip (n : ℕ) : ∀ (w : W) (s t : B), cs.length w = n → ¬cs.IsRightDescent w s →
    ∃ (v : W) (k : ℕ), w = v * cs.wordProd (alternatingWord s t k) ∧
      cs.length w = cs.length v + k ∧ ¬cs.IsRightDescent v s ∧ ¬cs.IsRightDescent v t ∧
      (cs.IsRightDescent w t → 0 < k) := by
  induction n with
  | zero =>
    intro w s t hw hs
    have : ¬cs.IsRightDescent w t := fun h => by rw [cs.isRightDescent_iff] at h; omega
    exact ⟨w, 0, by simp [alternatingWord], rfl, hs, this, fun h => absurd h this⟩
  | succ n ih =>
    intro w s t hw hs
    by_cases ht : cs.IsRightDescent w t
    · have h1 := cs.isRightDescent_iff.1 ht
      obtain ⟨v, k, hv, hl, h2, h3, -⟩ := ih (w * cs.simple t) t s (by omega)
        (cs.isRightDescent_iff_not_isRightDescent_mul.1 ht)
      refine ⟨v, k + 1, ?_, by omega, h3, h2, fun _ => k.succ_pos⟩
      rw [alternatingWord_succ, List.concat_eq_append, cs.wordProd_append, ← mul_assoc, ← hv,
        cs.wordProd_singleton, cs.simple_mul_simple_cancel_right]
    · exact ⟨w, 0, by simp [alternatingWord], rfl, hs, ht, fun h => absurd h ht⟩

/-- A long alternating word ends in each shorter one. -/
theorem exists_append (s t : B) (a b : ℕ) : ∃ ω : List B, ω.length = b ∧
    alternatingWord s t (b + a) = ω ++ alternatingWord s t a := by
  induction b with
  | zero => exact ⟨[], rfl, by simp⟩
  | succ b ih =>
    obtain ⟨ω, h1, h2⟩ := ih
    exact ⟨(if Even (b + a) then t else s) :: ω, by rw [List.length_cons, h1], by
      rw [show b + 1 + a = (b + a) + 1 by omega, alternatingWord_succ', h2]; rfl⟩

/-- The alternating word in `exists_strip` is shorter than the order of `s t`. -/
theorem lt_of_strip {w v : W} {s t : B} {k : ℕ} (hw : w = v * cs.wordProd (alternatingWord s t k))
    (hl : cs.length w = cs.length v + k) (hs : ¬cs.IsRightDescent w s) (hM : M s t ≠ 0) :
    k < M s t := by
  by_contra! hk
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le' hk
  obtain ⟨ω, h1, h2⟩ := exists_append s t (M s t) d
  obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero hM
  have h3 := cs.prod_alternatingWord_eq_prod_alternatingWord_sub s t (M s t) (by omega)
  rw [show M s t * 2 - M s t = m + 1 by omega, alternatingWord_succ, List.concat_eq_append,
    cs.wordProd_append, cs.wordProd_singleton] at h3
  have h4 : w * cs.simple s =
      v * (cs.wordProd ω * cs.wordProd (alternatingWord s t m)) := by
    rw [hw, h2, cs.wordProd_append, h3]
    simp only [mul_assoc, cs.simple_mul_simple_self, mul_one]
  have h5 := cs.length_mul_le v (cs.wordProd ω * cs.wordProd (alternatingWord s t m))
  have h6 := cs.length_mul_le (cs.wordProd ω) (cs.wordProd (alternatingWord s t m))
  have h7 := cs.length_wordProd_le ω
  have h8 := cs.length_wordProd_le (alternatingWord s t m)
  rw [length_alternatingWord] at h8
  rw [cs.not_isRightDescent_iff, h4] at hs
  omega

variable {K X : Type*} [CommRing K] [MulAction W X] {l : B → X → K} {c : B → B → K}

/-- The value of `l s` after an alternating word in `s` and `t`. -/
theorem apply_alternatingWord (h0 : ∀ i x, l i (cs.simple i • x) = -l i x)
    (h1 : ∀ i j x, i ≠ j → l i (cs.simple j • x) = l i x + c i j * l j x) {s t : B} (hst : s ≠ t)
    (hc : c s t = c t s) (k : ℕ) : ∀ x, l s ((cs.wordProd (alternatingWord s t k))⁻¹ • x) =
      if Even k then cheb (c s t) (k + 1) * l s x + cheb (c s t) k * l t x
      else cheb (c s t) (k + 1) * l t x + cheb (c s t) k * l s x := by
  induction k with
  | zero => intro x; simp [alternatingWord, cheb]
  | succ k ih =>
    intro x
    rw [alternatingWord_succ', cs.wordProd_cons, mul_inv_rev, cs.inv_simple, mul_smul, ih]
    by_cases hk : Even k
    · have : ¬Even (k + 1) := by simpa [Nat.even_add_one] using hk
      rw [if_pos hk, if_neg this, if_pos hk, h0, h1 s t x hst]
      simp only [cheb]; ring
    · have : Even (k + 1) := by simpa [Nat.even_add_one] using hk
      rw [if_neg hk, if_pos this, if_neg hk, h0, h1 t s x hst.symm, ← hc]
      simp only [cheb]; ring

variable [PartialOrder K] [IsOrderedRing K]

/-- The induction for `nonneg_of_not_isRightDescent`. -/
theorem nonneg_aux (hM : ∀ i j, M i j ≠ 0) (h0 : ∀ i x, l i (cs.simple i • x) = -l i x)
    (h1 : ∀ i j x, i ≠ j → l i (cs.simple j • x) = l i x + c i j * l j x)
    (hc : ∀ i j, c i j = c j i) (hp : ∀ i j k, i ≠ j → k ≤ M i j → 0 ≤ cheb (c i j) k) {x : X}
    (hx : ∀ i, 0 ≤ l i x) (n : ℕ) : ∀ (w : W) (s : B), cs.length w = n → ¬cs.IsRightDescent w s →
      0 ≤ l s (w⁻¹ • x) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro w s hw hs
    by_cases h : w = 1
    · simpa [h] using hx s
    obtain ⟨t, ht⟩ := cs.exists_rightDescent_of_ne_one h
    have hst : s ≠ t := fun h => hs (h ▸ ht)
    obtain ⟨v, k, hv, hl, h2, h3, h4⟩ := exists_strip cs _ w s t rfl hs
    have hk := h4 ht
    have hkM := lt_of_strip cs hv hl hs (hM s t)
    have e2 := ih (cs.length v) (by omega) v s rfl h2
    have e3 := ih (cs.length v) (by omega) v t rfl h3
    have p1 := hp s t (k + 1) hst hkM
    have p2 := hp s t k hst hkM.le
    rw [hv, mul_inv_rev, mul_smul, apply_alternatingWord cs h0 h1 hst (hc s t)]
    split_ifs
    · exact add_nonneg (mul_nonneg p1 e2) (mul_nonneg p2 e3)
    · exact add_nonneg (mul_nonneg p1 e3) (mul_nonneg p2 e2)

/-- **Tits**: if `w s` is longer than `w`, then `w⁻¹` maps the chamber to the positive side of the
wall of `s`. -/
theorem nonneg_of_not_isRightDescent (hM : ∀ i j, M i j ≠ 0)
    (h0 : ∀ i x, l i (cs.simple i • x) = -l i x)
    (h1 : ∀ i j x, i ≠ j → l i (cs.simple j • x) = l i x + c i j * l j x)
    (hc : ∀ i j, c i j = c j i) (hp : ∀ i j k, i ≠ j → k ≤ M i j → 0 ≤ cheb (c i j) k) {x : X}
    (hx : ∀ i, 0 ≤ l i x) {w : W} {s : B} (hs : ¬cs.IsRightDescent w s) : 0 ≤ l s (w⁻¹ • x) :=
  nonneg_aux cs hM h0 h1 hc hp hx _ w s rfl hs

/-- The same for `w` itself, with left descents. -/
theorem nonneg_of_not_isLeftDescent (hM : ∀ i j, M i j ≠ 0)
    (h0 : ∀ i x, l i (cs.simple i • x) = -l i x)
    (h1 : ∀ i j x, i ≠ j → l i (cs.simple j • x) = l i x + c i j * l j x)
    (hc : ∀ i j, c i j = c j i) (hp : ∀ i j k, i ≠ j → k ≤ M i j → 0 ≤ cheb (c i j) k) {x : X}
    (hx : ∀ i, 0 ≤ l i x) {w : W} {s : B} (hs : ¬cs.IsLeftDescent w s) : 0 ≤ l s (w • x) := by
  have := nonneg_of_not_isRightDescent cs hM h0 h1 hc hp hx (w := w⁻¹) (s := s)
    (by rwa [cs.isRightDescent_inv_iff])
  rwa [inv_inv] at this

/-- **Tits**: the chamber is a strict fundamental domain, and the stabiliser of a point of the
chamber is generated by the reflections in the walls through it. -/
theorem smul_eq_and_mem_closure (hM : ∀ i j, M i j ≠ 0)
    (h0 : ∀ i x, l i (cs.simple i • x) = -l i x)
    (h1 : ∀ i j x, i ≠ j → l i (cs.simple j • x) = l i x + c i j * l j x)
    (hc : ∀ i j, c i j = c j i) (hp : ∀ i j k, i ≠ j → k ≤ M i j → 0 ≤ cheb (c i j) k)
    (hfix : ∀ i x, l i x = 0 → cs.simple i • x = x) {x : X} (hx : ∀ i, 0 ≤ l i x) (n : ℕ) :
    ∀ w : W, cs.length w = n → (∀ i, 0 ≤ l i (w • x)) →
      w • x = x ∧ w ∈ Subgroup.closure (cs.simple '' {i | l i x = 0}) := by
  induction n with
  | zero =>
    intro w hw _
    rw [cs.length_eq_zero_iff] at hw
    subst hw
    exact ⟨one_smul _ _, one_mem _⟩
  | succ n ih =>
    intro w hw hwx
    have hne : w ≠ 1 := by rintro rfl; simp at hw
    obtain ⟨s, hs⟩ := cs.exists_leftDescent_of_ne_one hne
    have hlen := cs.isLeftDescent_iff.1 hs
    have e1 := nonneg_of_not_isLeftDescent cs hM h0 h1 hc hp hx
      (cs.isLeftDescent_iff_not_isLeftDescent_mul.1 hs)
    have hw' : w = cs.simple s * (cs.simple s * w) := by rw [cs.simple_mul_simple_cancel_left]
    have e2 := hwx s
    rw [hw', mul_smul, h0] at e2
    have e3 : l s ((cs.simple s * w) • x) = 0 := le_antisymm (neg_nonneg.1 e2) e1
    have e4 : w • x = (cs.simple s * w) • x := by
      conv_lhs => rw [hw', mul_smul]
      exact hfix _ _ e3
    obtain ⟨e5, e6⟩ := ih (cs.simple s * w) (by omega) (by rwa [← e4])
    refine ⟨e4.trans e5, ?_⟩
    rw [e5] at e3
    rw [hw']
    exact mul_mem (Subgroup.subset_closure ⟨s, e3, rfl⟩) e6

/-- Powers of an element `a` with `a² = c a - 1`. -/
theorem pow_succ_eq {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {a : A} {c : R}
    (ha : a * a = c • a - 1) (k : ℕ) : a ^ (k + 1) = cheb c (k + 1) • a - cheb c k • 1 := by
  induction k with
  | zero => simp [cheb]
  | succ k ih =>
    rw [pow_succ, ih, sub_mul, smul_mul_assoc, ha, smul_mul_assoc, one_mul]
    simp only [cheb]
    module

end MathlibExt.CoxeterChamber
