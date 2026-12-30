import QOU.StandardModel.CkmCouplingLinePositivity
import Mathlib.Data.Finset.Card
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# The two traces of a fifth root of unity in an ordered ring

An ordered ring contains no fifth root of unity except `1`. The traces `ζ + ζ⁴` and `ζ² + ζ³` can lie
in an ordered ring `K` while `ζ` lies in a commutative ring `S` that contains `K`. In this setting
exactly one trace is positive, and a ring endomorphism with `ζ ↦ ζ²` exchanges them.

The second half counts lines: the labelled strands, the class of the exponent and its sign mark one
line over `ℤ/5`, and two of the three data leave two lines.
-/

set_option autoImplicit false

namespace QOU.StandardModel.CkmCouplingLinePositivity

/-- **The traces of a fifth root of unity.** Let `K` be an ordered commutative ring inside a
commutative ring `S`, let `ζ` in `S` be a root of `1 + x + x² + x³ + x⁴`, and let `a, b` in `K` be the
two traces. Then `a + b = -1`, `a b = -1`, exactly one of them is positive, `φ = 1 + a` is a root of
`x² = x + 1` with `a φ = 1`, and `a` is positive exactly when `φ` is. -/
theorem traces_in_ordered_ring {K S : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    [CommRing S] (i : K →+* S) (hi : Function.Injective i) (ζ : S) (h5 : ζ ^ 5 = 1)
    (hsum : 1 + ζ + ζ ^ 2 + ζ ^ 3 + ζ ^ 4 = 0) (a b : K) (ha : i a = ζ + ζ ^ 4)
    (hb : i b = ζ ^ 2 + ζ ^ 3) :
    (a + b = -1 ∧ a * b = -1) ∧ ((0 < a ∧ ¬ 0 < b) ∨ (0 < b ∧ ¬ 0 < a)) ∧
      ((1 + a) ^ 2 = (1 + a) + 1 ∧ a * (1 + a) = 1 ∧ (0 < a ↔ 0 < 1 + a)) := by
  have h1 : a + b = -1 := hi (by rw [map_add, ha, hb, map_neg, map_one]; exact trace_sum ζ hsum)
  have h2 : a * b = -1 := hi (by rw [map_mul, ha, hb, map_neg, map_one]; exact trace_prod ζ h5 hsum)
  have h3 : a * (1 + a) = 1 := by linear_combination -h2 + a * h1
  refine ⟨⟨h1, h2⟩, ?_, by linear_combination h3, h3, fun h => by linarith, fun h => ?_⟩
  · rcases exactly_one_trace_positive a b h2 with ⟨h, h'⟩ | ⟨h, h'⟩
    · exact Or.inl ⟨h, h'.not_gt⟩
    · exact Or.inr ⟨h, h'.not_gt⟩
  · by_contra hn
    have := mul_nonpos_of_nonpos_of_nonneg (not_lt.1 hn) h.le
    rw [h3] at this
    exact absurd one_pos this.not_gt

/-- A ring endomorphism with `ζ ↦ ζ²` exchanges the two traces. -/
theorem trace_swap {S : Type*} [CommRing S] (ζ : S) (h5 : ζ ^ 5 = 1) (σ : S →+* S)
    (hσ : σ ζ = ζ ^ 2) :
    σ (ζ + ζ ^ 4) = ζ ^ 2 + ζ ^ 3 ∧ σ (ζ ^ 2 + ζ ^ 3) = ζ + ζ ^ 4 := by
  rw [map_add, map_add, map_pow, map_pow, map_pow, hσ, (trace_galois_swap ζ h5).1,
    (trace_galois_swap ζ h5).2, add_comm (ζ ^ 4)]
  exact ⟨rfl, rfl⟩

/-- `c` acts on the line of charge `e` by `ζ^e`, so `c^t` acts on it by `ζ^(t e)`. -/
theorem pow_charge {S : Type*} [CommRing S] (ζ : S) (h5 : ζ ^ 5 = 1) (t e : ZMod 5) :
    (ζ ^ e.val) ^ t.val = ζ ^ (t * e).val := by
  rw [← pow_mul, ZMod.val_mul, mul_comm, ← pow_mod_orderOf, ← pow_mod_orderOf ζ (_ % 5),
    Nat.mod_mod_of_dvd _ (orderOf_dvd_of_pow_eq_one h5)]

/-- **Which data mark one line.** Strands `u ≠ d` determine one offset `t ≠ 0`. The class
representative `p ∈ {1, 2}` and the sign `o = ±1` then mark the one line `e` with `t e = o p`.
Swapping the strands and reversing the sign together mark the same line, and each alone marks `-e`.
Without one of the data there are two lines, and doubling the exponent moves the line through all four
lines. -/
theorem line_data :
    (∀ u d : ZMod 5, u ≠ d → ∃ t : ZMod 5, (t ≠ 0 ∧ u + t = d) ∧ ∀ t', u + t' = d → t' = t) ∧
    (∀ t p o : ZMod 5, t ≠ 0 → (p = 1 ∨ p = 2) → (o = 1 ∨ o = -1) →
      ∃ e : ZMod 5, (e ≠ 0 ∧ t * e = o * p) ∧ (∀ e', t * e' = o * p → e' = e) ∧
        (∀ e', -t * e' = -o * p ↔ e' = e) ∧ (∀ e', -t * e' = o * p ↔ e' = -e) ∧
        (∀ e', t * e' = -o * p ↔ e' = -e) ∧ -e ≠ e) ∧
    (∀ t o : ZMod 5, t ≠ 0 → (o = 1 ∨ o = -1) →
      (Finset.univ.filter fun e : ZMod 5 => t * e = o * 1 ∨ t * e = o * 2).card = 2) ∧
    (∀ t p : ZMod 5, t ≠ 0 → (p = 1 ∨ p = 2) →
      (Finset.univ.filter fun e : ZMod 5 => t * e = 1 * p ∨ t * e = -1 * p).card = 2) ∧
    (∀ t p o : ZMod 5, t ≠ 0 → (p = 1 ∨ p = 2) → (o = 1 ∨ o = -1) →
      (Finset.univ.filter fun e : ZMod 5 => t * e = o * p ∨ -t * e = o * p).card = 2) ∧
    (∀ t j e : ZMod 5, t ≠ 0 → j ≠ 0 → t * e = j → ∀ e', t * e' = 2 * j → e' ≠ e) ∧
    ∀ t j : ZMod 5, t ≠ 0 → j ≠ 0 → ∀ e : ZMod 5, e ≠ 0 →
      t * e = j ∨ t * e = 2 * j ∨ t * e = 4 * j ∨ t * e = 3 * j := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

end QOU.StandardModel.CkmCouplingLinePositivity
