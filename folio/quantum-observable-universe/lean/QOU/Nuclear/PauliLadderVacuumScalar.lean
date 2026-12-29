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

/-- The ground filling is the only one that attains the floor. -/
theorem eq_range_of_two_mul_sum_eq :
    ∀ S : Finset ℕ, 2 * ∑ i ∈ S, i = S.card * (S.card - 1) → S = range S.card := by
  intro S
  induction S using Finset.induction_on_max with
  | empty => simp
  | insert a S hlt ih =>
    intro h
    have ha : a ∉ S := fun h => lt_irrefl a (hlt a h)
    rw [card_insert_of_notMem ha, sum_insert ha, Nat.add_sub_cancel] at h
    have hcard : S.card ≤ a := by
      have hsub : S ⊆ range a := fun x hx => mem_range.mpr (hlt x hx)
      simpa using card_le_card hsub
    have hfl := two_mul_sum_ge S
    have e : (S.card + 1) * S.card = S.card * (S.card - 1) + 2 * S.card := by
      cases h : S.card with
      | zero => omega
      | succ k => simp; ring
    have ha' : a = S.card := by omega
    have hS := ih (by omega)
    rw [card_insert_of_notMem ha, range_add_one, ← hS, ← ha']

/-- The fillings of `n` levels with total level `k`: finitely many, all inside `{0, …, k}`. -/
def fillings (n k : ℕ) : Finset (Finset ℕ) :=
  ((range (k + 1)).powersetCard n).filter fun S => ∑ i ∈ S, i = k

theorem mem_fillings {n k : ℕ} {S : Finset ℕ} : S ∈ fillings n k ↔ S.card = n ∧ ∑ i ∈ S, i = k := by
  unfold fillings
  rw [mem_filter, mem_powersetCard]
  refine ⟨fun h => ⟨h.1.2, h.2⟩, fun h => ⟨⟨fun i hi => ?_, h.1⟩, h.2⟩⟩
  have := single_le_sum (f := fun i : ℕ => i) (fun _ _ => Nat.zero_le _) hi
  simp only [h.2] at this
  exact mem_range.mpr (by omega)

/-- **Every item of the Pauli-ladder page.** (1) `n` distinct levels have `n(n-1) ≤ 2 ∑ S`, with
equality exactly at the ground filling. (2) So in the state `∑_{|S| = n} t^{∑ S}`, whose
coefficient at `t^k` is the number of fillings with total level `k`, every power below
`n(n-1)/2` is absent and `t^{n(n-1)/2}` has coefficient `1`. (3) With two spin labels on each
level, `2m` particles have exponent at least `m(m-1)`, attained by filling each of the first `m`
levels twice, and this is the ladder energy at unit spacing. -/
theorem pauli_ladder_every_item :
    (∀ S : Finset ℕ, S.card * (S.card - 1) ≤ 2 * ∑ i ∈ S, i ∧
      (2 * ∑ i ∈ S, i = S.card * (S.card - 1) ↔ S = range S.card)) ∧
    (∀ n k : ℕ, (∀ S : Finset ℕ, S ∈ fillings n k ↔ S.card = n ∧ ∑ i ∈ S, i = k) ∧
      (k < n * (n - 1) / 2 → (fillings n k).card = 0) ∧
      (fillings n (n * (n - 1) / 2)).card = 1) ∧
    (∀ m : ℕ, (∀ S T : Finset ℕ, S.card + T.card = 2 * m →
        m * (m - 1) ≤ ∑ i ∈ S, i + ∑ i ∈ T, i) ∧
      (range m).card + (range m).card = 2 * m ∧
      ∑ i ∈ range m, i + ∑ i ∈ range m, i = m * (m - 1)) ∧
    ∀ (R : Type*) [CommRing R] (m : ℕ),
      ((m * (m - 1) : ℕ) : R) = QOU.Nuclear.PauliLadderSymmetry.ladderEven (1 : R) (m : R) := by
  refine ⟨fun S => ⟨two_mul_sum_ge S, eq_range_of_two_mul_sum_eq S, fun h => ?_⟩,
    fun n k => ⟨fun S => mem_fillings, fun hk => ?_, ?_⟩, fun m => ⟨fun S T h => ?_, ?_, ?_⟩,
    fun R _ m => ?_⟩
  · have := two_mul_sum_range S.card
    rwa [← h] at this
  · rw [card_eq_zero, eq_empty_iff_forall_notMem]
    intro S hS
    obtain ⟨h1, h2⟩ := mem_fillings.mp hS
    have := two_mul_sum_ge S
    rw [h1, h2] at this
    omega
  · have hr := two_mul_sum_range n
    rw [card_eq_one]
    refine ⟨range n, ext fun S => ?_⟩
    rw [mem_fillings, mem_singleton]
    constructor
    · rintro ⟨h1, h2⟩
      have := eq_range_of_two_mul_sum_eq S (by rw [h1, h2]; omega)
      rwa [h1] at this
    · rintro rfl
      exact ⟨card_range n, by omega⟩
  · have hS := two_mul_sum_ge S
    have hT := two_mul_sum_ge T
    have e : ∀ x : ℕ, x * (x - 1) + x = x * x := fun x => by
      cases x with
      | zero => rfl
      | succ k => simp; ring
    have e1 := e S.card
    have e2 := e T.card
    have e3 := e m
    have hsq : 2 * (m * m) ≤ S.card * S.card + T.card * T.card := by
      zify at h ⊢
      nlinarith [sq_nonneg ((S.card : ℤ) - T.card)]
    omega
  · rw [card_range]; ring
  · rw [← two_mul, two_mul_sum_range]
  · rw [← two_mul_sum_range m]; exact ladder_from_two_labels m

end QOU.Nuclear.PauliLadderVacuumScalar
