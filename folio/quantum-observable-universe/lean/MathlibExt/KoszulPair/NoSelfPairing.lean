import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Three letters leave no pairing of a quantum strand with itself

On the letters `x i`, `i < k`, over a commutative ring, let the crossing be

`x i ⊗ x j ↦ r • x j ⊗ x i + (if i < j) r (q - q⁻¹) • x i ⊗ x j`, and `x i ⊗ x i ↦ r q • x i ⊗ x i`,

the crossing of quantum `SU(k)` with any unit scale `r`. Let `c = ∑ c a b • x a ⊗ x b` be a state that a strand can
be carried across (`PassesUnder`), as naturality of the crossing asks of every state.

* `sq_sub_one_mul`: for `k ≥ 3`, `(q² - 1) c a b = 0`. A letter that does not occur in `x a ⊗ x b` is carried across
  with the factor `r²`, and one that occurs with `r² q` or `r² q²`.
* `sq_eq_one_of_nondegenerate`: if `c` has an inverse matrix, as the snake identities ask, then `q² = 1`.

So for `q² ≠ 1` and `k ≥ 3` the strand has no pairing with itself. No number is inverted besides `q` and `r`.
-/

set_option autoImplicit false

namespace MathlibExt.KoszulPair

open Finset

variable {R : Type*} [CommRing R] {k : ℕ} (q r : Rˣ)

/-- The coefficient of `x a ⊗ x b` in the crossing of `x i ⊗ x j`. -/
def crossing (i j a b : Fin k) : R :=
  (if a = j ∧ b = i then (if i = j then r * q else r : R) else 0) +
    if a = i ∧ b = j ∧ i < j then (r * (q - (q⁻¹ : Rˣ)) : R) else 0

/-- **A strand passes under the state `c`**: the crossings with its two strands carry `x i ⊗ c` to `c ⊗ x i`. -/
def PassesUnder (c : Fin k → Fin k → R) : Prop := ∀ i a b e,
  ∑ s, ∑ t, ∑ u, c s t * crossing q r i s a u * crossing q r u t b e = if e = i then c a b else 0

variable {q r} {c : Fin k → Fin k → R}

/-- A letter that does not occur. -/
theorem PassesUnder.of_ne (h : PassesUnder q r c) {i a b : Fin k} (ha : i ≠ a) (hb : i ≠ b) :
    (r : R) ^ 2 * c a b = c a b := by
  have := h i a b i
  rw [ite_eq_left rfl, sum_eq_single a (fun s _ hs => ?_) (by simp), sum_eq_single b (fun t _ ht => ?_) (by simp),
    sum_eq_single i (fun u _ hu => ?_) (by simp)] at this
  · simp [crossing, ha, hb, ha.symm, hb.symm] at this
    linear_combination this
  · simp [crossing, hu, ha.symm]
  · refine sum_eq_zero fun u _ => ?_
    by_cases hu : u = i
    · subst hu; simp [crossing, ht.symm, hb.symm]
    · simp [crossing, hu, ha.symm]
  · exact sum_eq_zero fun t _ => sum_eq_zero fun u _ => by simp [crossing, hs.symm, ha.symm]

/-- The first letter of two different ones. -/
theorem PassesUnder.of_eq_left (h : PassesUnder q r c) {a b : Fin k} (hab : a ≠ b) :
    (r : R) ^ 2 * q * c a b = c a b := by
  have := h a a b a
  rw [ite_eq_left rfl, sum_eq_single a (fun s _ hs => ?_) (by simp), sum_eq_single b (fun t _ ht => ?_) (by simp),
    sum_eq_single a (fun u _ hu => ?_) (by simp)] at this
  · simp [crossing, hab, hab.symm] at this
    linear_combination this
  · simp [crossing, hu]
  · refine sum_eq_zero fun u _ => ?_
    by_cases hu : u = a
    · subst hu; simp [crossing, ht.symm, hab.symm]
    · simp [crossing, hu]
  · refine sum_eq_zero fun t _ => sum_eq_zero fun u _ => ?_
    by_cases hu : a = u
    · subst hu; simp [crossing, hs.symm]
    · by_cases hus : u = s ∧ a < s
      · obtain ⟨rfl, hl⟩ := hus
        have : ¬ (b = u ∧ a = t ∧ u < t) := by rintro ⟨-, rfl, h'⟩; exact lt_asymm hl h'
        simp [crossing, hu, this]
      · simp [crossing, hs.symm, hus]

/-- One letter twice. -/
theorem PassesUnder.of_eq (h : PassesUnder q r c) (a : Fin k) : (r : R) ^ 2 * q ^ 2 * c a a = c a a := by
  have := h a a a a
  rw [ite_eq_left rfl, sum_eq_single a (fun s _ hs => ?_) (by simp), sum_eq_single a (fun t _ ht => ?_) (by simp),
    sum_eq_single a (fun u _ hu => ?_) (by simp)] at this
  · simp [crossing] at this
    linear_combination this
  · simp [crossing, hu]
  · refine sum_eq_zero fun u _ => ?_
    by_cases hu : u = a
    · subst hu; simp [crossing, ht.symm]
    · simp [crossing, hu]
  · refine sum_eq_zero fun t _ => sum_eq_zero fun u _ => ?_
    by_cases hu : a = u
    · subst hu; simp [crossing, hs.symm]
    · simp [crossing, hu]

/-- **From three letters on**, `q² - 1` annihilates every state that a strand passes under. -/
theorem PassesUnder.sq_sub_one_mul (h : PassesUnder q r c) (hk : 3 ≤ k) (a b : Fin k) :
    ((q : R) ^ 2 - 1) * c a b = 0 := by
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ({a, b} : Finset (Fin k)) := by
    by_contra hn
    push Not at hn
    have h1 := (card_le_card fun i _ => hn i : (univ : Finset (Fin k)).card ≤ _).trans (card_le_two (a := a) (b := b))
    rw [card_univ, Fintype.card_fin] at h1
    omega
  rw [mem_insert, mem_singleton, not_or] at hi
  have h0 := h.of_ne hi.1 hi.2
  by_cases hab : a = b
  · subst hab
    linear_combination h.of_eq a - (q : R) ^ 2 * h0
  · linear_combination (q + 1 : R) * (h.of_eq_left hab - (q : R) * h0)

/-- **No pairing**: a state with an inverse matrix needs `q² = 1`. -/
theorem PassesUnder.sq_eq_one_of_nondegenerate (h : PassesUnder q r c) (hk : 3 ≤ k) {E : Fin k → Fin k → R}
    {a : Fin k} (hE : ∑ b, c a b * E b a = 1) : (q : R) ^ 2 = 1 := by
  have h1 : ((q : R) ^ 2 - 1) * ∑ b, c a b * E b a = 0 := by
    rw [mul_sum]
    exact sum_eq_zero fun b _ => by rw [← mul_assoc, h.sq_sub_one_mul hk, zero_mul]
  rw [hE, mul_one] at h1
  exact sub_eq_zero.1 h1

end MathlibExt.KoszulPair
