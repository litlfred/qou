import QOU.Nuclear.WignerCoefficientFromChannelSplit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# `QOU.Nuclear.EvenPairCount` — the number of even pairs, exactly

`WignerCoefficientFromChannelSplit` gives `4 N_even = A(A - 1) - 2c(λ)` and reads off
`N_even ≤ 3A²/16 + O(A)`. The spin–isospin shape has at most four rows `a ≥ b ≥ c ≥ d ≥ 0`, so the count
is a polynomial in the rows and nothing needs estimating:

    16 N_even = 3A(A + 4) - D(λ),
    D(λ) = ∑_{i<j} (λ_i - λ_j)² + 4(3(a - d) + (b - c)).

* `even_count_exact`: this identity, over any commutative ring.
* `defect_nonneg`, `defect_eq_zero_iff`: `D ≥ 0`, with equality exactly for four equal rows. So
  `N_even ≤ 3A(A + 4)/16`, attained only there.
* `defect_two_pairs`: for the rows `(m + T, m + T, m, m)`, `D = 4T(T + 4)`, the supermultiplet Casimir.
* `contact_energy_exact`: the contact energy with this count,
  `(3A(A + 4) - D)(4E - zAΣ) = 3Aκ_W (4S(S + 1) - 4T(T + 1))`, for every shape.
-/

namespace QOU.Nuclear.EvenPairCount

section Ring

variable {R : Type*} [CommRing R]

/-- Twice the content sum of the shape with rows `a, b, c, d`: `∑ λ_k (λ_k - 2k + 1)`. -/
def twiceContent (a b c d : R) : R :=
  a * (a - 1) + b * (b - 3) + c * (c - 5) + d * (d - 7)

/-- The defect of a shape from four equal rows. -/
def defect (a b c d : R) : R :=
  (a - b) ^ 2 + (a - c) ^ 2 + (a - d) ^ 2 + (b - c) ^ 2 + (b - d) ^ 2 + (c - d) ^ 2
    + 4 * (3 * (a - d) + (b - c))

/-- **Exact count.** `16 N_even = 3A(A + 4) - D(λ)`. -/
theorem even_count_exact (a b c d A N : R) (hA : A = a + b + c + d)
    (hN : 4 * N = A * (A - 1) - twiceContent a b c d) :
    16 * N = 3 * A * (A + 4) - defect a b c d := by
  subst hA
  simp only [twiceContent, defect] at *
  linear_combination 4 * hN

/-- Two rows longer by `T`: the defect is four times `T(T + 4)`. -/
theorem defect_two_pairs (m T : R) : defect (m + T) (m + T) m m = 4 * (T * (T + 4)) := by
  simp only [defect]; ring

/-- **The contact energy for every shape.** With `3κ_W = 2zΔ`, `S2 = 4S(S+1)`, `T2 = 4T(T+1)`:
`(3A(A + 4) - D)(4E - zAΣ) = 3Aκ_W (S2 - T2)`. -/
theorem contact_energy_exact (a b c d A N S2 T2 z Sig Del kW E : R) (hA : A = a + b + c + d)
    (hN : 4 * N = A * (A - 1) - twiceContent a b c d)
    (hE : 32 * N * E = 8 * z * A * Sig * N + z * A * Del * (S2 - T2))
    (hk : 3 * kW = 2 * z * Del) :
    (3 * A * (A + 4) - defect a b c d) * (4 * E - z * A * Sig) = 3 * A * kW * (S2 - T2) := by
  rw [← even_count_exact a b c d A N hA hN]
  linear_combination 2 * hE - A * (S2 - T2) * hk

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {a b c d : R}

theorem defect_nonneg (hab : b ≤ a) (hbc : c ≤ b) (hcd : d ≤ c) : 0 ≤ defect a b c d := by
  have h1 : 0 ≤ a - d := by linarith
  have h2 : 0 ≤ b - c := by linarith
  unfold defect; positivity

/-- The defect vanishes exactly for four equal rows. -/
theorem defect_eq_zero_iff (hab : b ≤ a) (hbc : c ≤ b) (hcd : d ≤ c) :
    defect a b c d = 0 ↔ a = b ∧ b = c ∧ c = d := by
  constructor
  · intro h
    have h2 : 0 ≤ b - c := by linarith
    have h3 : a - d ≤ 0 := by
      unfold defect at h
      nlinarith [sq_nonneg (a - b), sq_nonneg (a - c), sq_nonneg (a - d), sq_nonneg (b - c),
        sq_nonneg (b - d), sq_nonneg (c - d)]
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩
    simp [defect]

/-- `16 N_even ≤ 3A(A + 4)`. -/
theorem even_count_le (hab : b ≤ a) (hbc : c ≤ b) (hcd : d ≤ c) {A N : R}
    (hA : A = a + b + c + d) (hN : 4 * N = A * (A - 1) - twiceContent a b c d) :
    16 * N ≤ 3 * A * (A + 4) := by
  have := even_count_exact a b c d A N hA hN
  have := defect_nonneg hab hbc hcd
  linarith

end Ordered

end QOU.Nuclear.EvenPairCount
