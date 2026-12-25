import Mathlib.Tactic
import QOU.Nuclear.PauliLadderSymmetry

/-!
# The Pauli ladder as the lowest term of a closed antisymmetric state

Bean `qou-h1e0`. Audit `docs/audits/2026-12-18-pauli-ladder-vacuum-scalar.md`.

Under Convention D each site carries a hole and a particle, and a particle on level `j` carries the weight
`t^j` with `t = q²` (`rem:exclusion-forces-convention-d`). Closing the antisymmetric state of `n` particles of one
label on the levels `0, …, m−1` gives the vacuum scalar `∑_{|S| = n} t^{∑S}`, the Gaussian binomial
`t^{n(n−1)/2}·[m choose n]_t`. Its lowest power of `t` is the ground filling, and that exponent is the Pauli ladder.

* `two_mul_sum_ge` (proved): every set `S` of `n` distinct levels has `2·∑S ≥ n(n−1)`. Exclusion alone forces it.
* `two_mul_sum_range` (proved): the ground filling `{0, …, n−1}` attains it.
* `ladder_from_two_labels` (proved): two spin labels sharing each level, `2m` particles filling `m` levels twice,
  have exponent `2·∑_{j<m} j = m(m−1)`, which is the corpus `ladderEven 1 m` (`PauliLadderSymmetry`).

So the corpus Pauli ladder is the lowest exponent of a vacuum-ring element fixed by exclusion; only the level
spacing `d` (`FermiSpacing`) stays a premise. Natural numbers and a commutative ring; no measured value.
-/

namespace QOU.Nuclear.PauliLadderVacuumScalar

open Finset

/-- **Exclusion floor.** `n` distinct levels sum to at least `n(n−1)/2`, written `n(n−1) ≤ 2·∑S`. -/
theorem two_mul_sum_ge : ∀ (S : Finset ℕ), S.card * (S.card - 1) ≤ 2 * ∑ i ∈ S, i := by
  intro S
  induction S using Finset.induction_on_max with
  | empty => simp
  | insert a S hlt ih =>
    have ha : a ∉ S := fun h => lt_irrefl a (hlt a h)
    rw [card_insert_of_notMem ha, sum_insert ha]
    -- `a` exceeds every element of `S`, so `a ≥ |S|`.
    have hcard : S.card ≤ a := by
      have hsub : S ⊆ range a := fun x hx => mem_range.mpr (hlt x hx)
      simpa using card_le_card hsub
    rcases Nat.eq_zero_or_pos S.card with h0 | hpos
    · simp [h0]
    · have : (S.card + 1) * S.card = S.card * (S.card - 1) + 2 * S.card := by
        cases h : S.card with
        | zero => omega
        | succ k => simp; ring
      simp only [Nat.add_sub_cancel]
      nlinarith [ih, this]

/-- The ground filling `{0, …, n−1}` attains the floor: `2·∑_{j<n} j = n(n−1)`. -/
theorem two_mul_sum_range (n : ℕ) : 2 * ∑ i ∈ range n, i = n * (n - 1) := by
  rw [mul_comm, Finset.sum_range_id_mul_two]

/-- Two spin labels per level: `2m` particles on `m` levels, each level filled twice, have exponent
`2·∑_{j<m} j = m(m−1)`, the corpus ladder `ladderEven` at spacing `1`. -/
theorem ladder_from_two_labels {R : Type*} [CommRing R] (m : ℕ) :
    ((2 * ∑ i ∈ range m, i : ℕ) : R) = QOU.Nuclear.PauliLadderSymmetry.ladderEven (1 : R) (m : R) := by
  rw [two_mul_sum_range]
  unfold QOU.Nuclear.PauliLadderSymmetry.ladderEven
  rcases Nat.eq_zero_or_pos m with h | h
  · subst h; simp
  · push_cast [Nat.cast_sub h]; ring

end QOU.Nuclear.PauliLadderVacuumScalar
