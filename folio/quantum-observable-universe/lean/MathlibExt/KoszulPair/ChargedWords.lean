import Mathlib.Algebra.Group.Int.Units
import Mathlib.Algebra.Order.Antidiag.Prod
import Mathlib.Data.Finset.NatAntidiagonal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Words in two letters with charges, and a charged axis

* `keep_le_one`: if two letters have different charges, at most one word of each length, up to order, has total charge
  zero. `keep_opposite` and `keep_neutral` are the two cases that occur for a doublet.
* `clock_sign`: a change of clock that treats particle and antiparticle alike is a sign.
* `anchor_ne_one`: if the full turn of a line with itself is not a root of unity, a charged axis never makes a charged
  letter neutral.
-/

set_option autoImplicit false

namespace MathlibExt.KoszulPair

open Finset

variable {R : Type*} [CommRing R]

/-! ### Dressing that keeps the charge

Two letters have the integer charges `a` and `b`. A word with `i` of the first and `j` of the second has the charge
`i a + j b`. -/

/-- The words of length `n` whose letters have total charge `0`, by their numbers of letters. -/
def keep (a b : ℤ) (n : ℕ) : Finset (ℕ × ℕ) := (antidiagonal n).filter fun p => (p.1 : ℤ) * a + p.2 * b = 0

/-- Without the condition there are `n + 1` words, the coefficients of `1 / (1 - s)²`. -/
theorem all_words (n : ℕ) : (antidiagonal n).card = n + 1 := Nat.card_antidiagonal n

/-- **Keeping the charge leaves at most one word of each length**, whenever the two letters have different charges. -/
theorem keep_le_one {a b : ℤ} (hab : a ≠ b) (n : ℕ) : (keep a b n).card ≤ 1 := by
  refine card_le_one.mpr fun p hp r hr => ?_
  simp only [keep, mem_filter, mem_antidiagonal] at hp hr
  have h1 : (p.1 : ℤ) + p.2 = n := by exact_mod_cast hp.1
  have h2 : (r.1 : ℤ) + r.2 = n := by exact_mod_cast hr.1
  have h3 : ((p.1 : ℤ) - r.1) * (a - b) = 0 := by linear_combination hp.2 - hr.2 - b * h1 + b * h2
  have h4 : (p.1 : ℤ) = r.1 := by
    rcases mul_eq_zero.mp h3 with h | h
    · linarith
    · exact absurd (sub_eq_zero.mp h) hab
  have h5 : p.1 = r.1 := by exact_mod_cast h4
  exact Prod.ext h5 (by omega)

/-- Opposite charges: one word in even length, none in odd length, the coefficients of `1 / (1 - s²)`. -/
theorem keep_opposite {a : ℤ} (ha : a ≠ 0) (n : ℕ) : (keep a (-a) n).card = if Even n then 1 else 0 := by
  have hm : ∀ p : ℕ × ℕ, p ∈ keep a (-a) n ↔ p.1 + p.2 = n ∧ p.1 = p.2 := fun p => by
    simp only [keep, mem_filter, mem_antidiagonal]
    refine and_congr_right fun _ => ⟨fun h => ?_, fun h => by rw [h]; ring⟩
    have h3 : ((p.1 : ℤ) - p.2) * a = 0 := by linear_combination h
    rcases mul_eq_zero.mp h3 with h | h
    · exact_mod_cast sub_eq_zero.mp h
    · exact absurd h ha
  split_ifs with hn
  · obtain ⟨k, rfl⟩ := hn
    exact card_eq_one.mpr ⟨(k, k), Finset.ext fun p => by
      rw [hm, mem_singleton, Prod.ext_iff]; simp only; omega⟩
  · refine card_eq_zero.mpr (eq_empty_of_forall_notMem fun p hp => hn ?_)
    have := (hm p).mp hp
    exact ⟨p.1, by omega⟩

/-- One neutral letter and one charged letter: one word of each length, the coefficients of `1 / (1 - s)`. -/
theorem keep_neutral {a : ℤ} (ha : a ≠ 0) (n : ℕ) : (keep a 0 n).card = 1 := by
  refine card_eq_one.mpr ⟨(0, n), Finset.ext fun p => ?_⟩
  simp only [keep, mem_filter, mem_antidiagonal, mem_singleton, Prod.ext_iff]
  constructor
  · rintro ⟨h1, h2⟩
    have h3 : (p.1 : ℤ) = 0 := by simpa [ha] using h2
    have h4 : p.1 = 0 := by exact_mod_cast h3
    omega
  · rintro ⟨h1, h2⟩
    simp [h1, h2]

/-! ### The anchor as a point of `G_m`

`lam` is the double braiding of a line `L` with itself. If `L` is elementary, it is not a root of unity. -/

/-- **The clock keeps only a sign.** A change of clock multiplies the time of charge `n` by `c ^ n`. If particle and
antiparticle keep equal times, then `c² = 1`. -/
theorem clock_sign {c : Rˣ} (h : ∀ n : ℤ, c ^ n = c ^ (-n)) : c ^ 2 = 1 := by
  have h1 := h 1
  rw [zpow_one, zpow_neg_one] at h1
  calc c ^ 2 = c * c := pow_two c
    _ = c * c⁻¹ := by rw [← h1]
    _ = 1 := mul_inv_cancel c

/-- **A charged anchor never makes a charged letter neutral.** The letter has the charge `n`, the anchor `m`, and `e`
is a root of unity from the exchange of `L` with the strand (`e ^ k = 1` by its volume form). -/
theorem anchor_ne_one {lam e : Rˣ} (hlam : ∀ j : ℕ, 0 < j → lam ^ j ≠ 1) {k : ℕ} (hk : 0 < k) (he : e ^ k = 1)
    {m n : ℤ} (hm : m ≠ 0) (hn : n ≠ 0) : e * lam ^ (m * n) ≠ 1 := by
  intro h
  have h1 : lam ^ (m * n * (k : ℤ)) = 1 := by
    have h2 : (e * lam ^ (m * n)) ^ k = 1 := by rw [h, one_pow]
    rwa [mul_pow, he, one_mul, ← zpow_natCast, ← zpow_mul] at h2
  have h3 : m * n * (k : ℤ) ≠ 0 := mul_ne_zero (mul_ne_zero hm hn) (by exact_mod_cast hk.ne')
  refine hlam (m * n * (k : ℤ)).natAbs (Int.natAbs_pos.mpr h3) ?_
  rcases Int.natAbs_eq (m * n * (k : ℤ)) with h4 | h4
  · rw [h4, zpow_natCast] at h1; exact h1
  · rw [h4, zpow_neg, zpow_natCast, inv_eq_one] at h1; exact h1

end MathlibExt.KoszulPair
