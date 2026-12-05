import QOU.BringsSurface.KirillovOstrikADE
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The one archimedean step of the Kirillov–Ostrik `S`-positivity test

`QOU/BringsSurface/KirillovOstrikADE.lean` §5 decides `S`-positivity of two-label candidates
`L_0 ⊕ L_j` combinatorially, through `sinSign M m`, a sign read off `m mod 2M`. This file is the
single analytic step: `sinSign M m` **is** the sign of the real number `sin(πm/M)`
(`sin_eq_sinSign_mul`), and hence `PairPositive k j` is exactly the statement that the real
`S`-matrix sums `S_{l0} + S_{lj} ∝ sin(πn/N) + sin(πn(j+1)/N)` are `≥ 0` for `n = 1, …, k+1`
(`pairPositive_iff_real`). The proof uses periodicity and positivity of `sin` on `(0, π)`, and
the sum-to-product formula. Nothing else in the Kirillov–Ostrik files uses `ℝ`.
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.KirillovOstrikSPositivityReal

open Real QOU.BringsSurface.KirillovOstrikADE

/-- `sin(πm/M) = sinSign M m · c` for some `c > 0`. -/
theorem sin_eq_sinSign_mul (M m : ℕ) (hM : 0 < M) :
    ∃ c : ℝ, 0 < c ∧ sin (π * m / M) = (sinSign M m : ℝ) * c := by
  have hMr : (0 : ℝ) < M := by exact_mod_cast hM
  set r := m % (2 * M) with hr
  have hm : m = 2 * M * (m / (2 * M)) + r := (Nat.div_add_mod m (2 * M)).symm
  have hper : sin (π * m / M) = sin (π * r / M) := by
    have : π * (m : ℝ) / M = π * r / M + ((m / (2 * M) : ℕ) : ℝ) * (2 * π) := by
      conv_lhs => rw [hm]
      push_cast
      field_simp
      ring
    rw [this, sin_add_nat_mul_two_pi]
  have hrlt : r < 2 * M := Nat.mod_lt _ (by omega)
  have hrM : r % M = m % M := by
    rw [hr, Nat.mod_mod_of_dvd m (Dvd.intro_left 2 rfl)]
  unfold sinSign
  by_cases h0 : m % M = 0
  · refine ⟨1, one_pos, ?_⟩
    rw [if_pos h0, hper]
    rw [← hrM] at h0
    obtain ⟨t, ht⟩ : M ∣ r := Nat.dvd_of_mod_eq_zero h0
    have : π * (r : ℝ) / M = (t : ℝ) * π := by
      rw [ht]; push_cast; field_simp
    rw [this, sin_nat_mul_pi]; simp
  · rw [if_neg h0]
    have hr0 : r ≠ 0 := by intro h; apply h0; rw [← hrM, h, Nat.zero_mod]
    have hrM' : r ≠ M := by intro h; apply h0; rw [← hrM, h, Nat.mod_self]
    by_cases hlt : r < M
    · rw [if_pos hlt]
      refine ⟨sin (π * r / M), ?_, by rw [hper]; push_cast; ring⟩
      apply sin_pos_of_pos_of_lt_pi
      · have : (0 : ℝ) < r := by exact_mod_cast Nat.pos_of_ne_zero hr0
        positivity
      · rw [div_lt_iff₀ hMr]
        have : (r : ℝ) < M := by exact_mod_cast hlt
        nlinarith [pi_pos]
    · rw [if_neg hlt]
      have hgt : M < r := by omega
      refine ⟨sin (π * ((r - M : ℕ) : ℝ) / M), ?_, ?_⟩
      · apply sin_pos_of_pos_of_lt_pi
        · have : (0 : ℝ) < ((r - M : ℕ) : ℝ) := by exact_mod_cast (by omega : 0 < r - M)
          positivity
        · rw [div_lt_iff₀ hMr]
          have : (((r - M : ℕ)) : ℝ) < M := by exact_mod_cast (by omega : r - M < M)
          nlinarith [pi_pos]
      · rw [hper]
        have : π * (r : ℝ) / M = π * ((r - M : ℕ) : ℝ) / M + π := by
          rw [Nat.cast_sub hgt.le]; field_simp; ring
        rw [this, sin_add_pi]; push_cast; ring

/-- Sum-to-product for the two-label `S`-sum: with `N > 0`,
`sin(πn/N) + sin(πn(j+1)/N) = 2 · sin(πn(j+2)/(2N)) · sin(π(nj + N)/(2N))`
(the second factor is `cos(πnj/(2N))`). -/
theorem pair_sum_factor (N n j : ℕ) (hN : 0 < N) :
    sin (π * n / N) + sin (π * (n * (j + 1) : ℕ) / N) =
      2 * sin (π * (n * (j + 2) : ℕ) / (2 * N : ℕ)) *
        sin (π * (n * j + N : ℕ) / (2 * N : ℕ)) := by
  have hNr : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  rw [sin_add_sin]
  have e1 : (π * n / N + π * (n * (j + 1) : ℕ) / N) / 2 = π * (n * (j + 2) : ℕ) / (2 * N : ℕ) := by
    push_cast; field_simp; ring
  have e2 : sin (π * (n * j + N : ℕ) / (2 * N : ℕ)) =
      cos ((π * n / N - π * (n * (j + 1) : ℕ) / N) / 2) := by
    rw [← cos_neg, ← sin_add_pi_div_two]
    congr 1
    push_cast; field_simp; ring
  rw [e1, e2]

/-- **`PairPositive` is the real `S`-positivity of `L_0 ⊕ L_j`:** for `N = k + 2`,
`PairPositive k j ↔ ∀ n ∈ [1, k+1], sin(πn/N) + sin(πn(j+1)/N) ≥ 0`. -/
theorem pairPositive_iff_real (k j : ℕ) :
    PairPositive k j ↔ ∀ n ∈ Finset.Icc 1 (k + 1),
      0 ≤ sin (π * n / (k + 2 : ℕ)) + sin (π * (n * (j + 1) : ℕ) / (k + 2 : ℕ)) := by
  unfold PairPositive
  refine forall₂_congr fun n _ => ?_
  rw [pair_sum_factor (k + 2) n j (by omega)]
  obtain ⟨c1, hc1, h1⟩ := sin_eq_sinSign_mul (2 * (k + 2)) (n * (j + 2)) (by omega)
  obtain ⟨c2, hc2, h2⟩ := sin_eq_sinSign_mul (2 * (k + 2)) (n * j + (k + 2)) (by omega)
  have h1' : sin (π * ((n * (j + 2) : ℕ) : ℝ) / ((2 * (k + 2) : ℕ) : ℝ)) =
      (sinSign (2 * (k + 2)) (n * (j + 2)) : ℝ) * c1 := h1
  have h2' : sin (π * ((n * j + (k + 2) : ℕ) : ℝ) / ((2 * (k + 2) : ℕ) : ℝ)) =
      (sinSign (2 * (k + 2)) (n * j + (k + 2)) : ℝ) * c2 := h2
  rw [h1', h2']
  set s := sinSign (2 * (k + 2)) (n * (j + 2)) * sinSign (2 * (k + 2)) (n * j + (k + 2))
  have : 2 * ((sinSign (2 * (k + 2)) (n * (j + 2)) : ℝ) * c1) *
      ((sinSign (2 * (k + 2)) (n * j + (k + 2)) : ℝ) * c2) = (s : ℝ) * (2 * c1 * c2) := by
    simp only [s]; push_cast; ring
  rw [this]
  have hpos : 0 < 2 * c1 * c2 := by positivity
  constructor
  · intro hs; exact mul_nonneg (by exact_mod_cast hs) hpos.le
  · intro h
    by_contra hneg
    push_neg at hneg
    have : (s : ℝ) < 0 := by exact_mod_cast hneg
    nlinarith

/-! ## The `E₈` algebra at level 28 passes `S`-positivity; its three-label sub-objects fail

At `k = 28` (`N = 30`) the `E₈` row sum `Σ_{j ∈ {0,10,18,28}} sin(πn(j+1)/30)` factors twice by
sum-to-product into `4 sin(πn/2) cos(3πn/10) cos(πn/6)` (`e8_row_factor`), so its sign is the
product of three combinatorial signs, and it is `≥ 0` for `n = 1, …, 29` (`e8_row_nonneg`). The
three-label candidates `{0,10,18}`, `{0,10,28}`, `{0,18,28}` (all summands of integer weight) fail:
each is the `E₈` sum minus one term, taken at an `n` where the `E₈` sum vanishes and the missing
term is positive (`e8_drop10_neg`, `e8_drop18_neg`, `e8_drop28_neg`). With the two-label result at
`k = 28` (`pairAlgebraLabels 28 = {28}`, only `D₁₆`), this is the complete twist + `S`-positivity
classification at the icosahedral level: `L_0`, `D₁₆` and `E₈`. -/

/-- The `E₈` row sum at level 28. -/
noncomputable def e8Row (n : ℕ) : ℝ :=
  sin (π * n / 30) + sin (π * n * 11 / 30) + sin (π * n * 19 / 30) + sin (π * n * 29 / 30)

theorem e8_row_factor (n : ℕ) :
    e8Row n = 4 * sin (π * n / 2) * cos (π * n * 9 / 30) * cos (π * n / 6) := by
  unfold e8Row
  set x : ℝ := π * n / 30 with hx
  have h1 : sin (π * n / 30) + sin (π * n * 29 / 30) = 2 * sin (15 * x) * cos (14 * x) := by
    rw [sin_add_sin]
    rw [show (π * n / 30 + π * n * 29 / 30) / 2 = 15 * x by rw [hx]; ring,
      show (π * n / 30 - π * n * 29 / 30) / 2 = -(14 * x) by rw [hx]; ring, cos_neg]
  have h2 : sin (π * n * 11 / 30) + sin (π * n * 19 / 30) = 2 * sin (15 * x) * cos (4 * x) := by
    rw [sin_add_sin]
    rw [show (π * n * 11 / 30 + π * n * 19 / 30) / 2 = 15 * x by rw [hx]; ring,
      show (π * n * 11 / 30 - π * n * 19 / 30) / 2 = -(4 * x) by rw [hx]; ring, cos_neg]
  have h3 : cos (14 * x) + cos (4 * x) = 2 * cos (9 * x) * cos (5 * x) := by
    rw [cos_add_cos]
    rw [show (14 * x + 4 * x) / 2 = 9 * x by ring, show (14 * x - 4 * x) / 2 = 5 * x by ring]
  have e1 : sin (π * n / 2) = sin (15 * x) := by rw [hx]; ring_nf
  have e2 : cos (π * n * 9 / 30) = cos (9 * x) := by rw [hx]; ring_nf
  have e3 : cos (π * n / 6) = cos (5 * x) := by rw [hx]; ring_nf
  rw [e1, e2, e3]
  linear_combination h1 + h2 + 2 * sin (15 * x) * h3

/-- `sin(π m/60)`, `cos` written as a shifted `sin`: `cos(π m/60) = sin(π(m + 30)/60)`. -/
theorem cos_as_sin60 (m : ℕ) : cos (π * m / 60) = sin (π * ((m + 30 : ℕ) : ℝ) / 60) := by
  rw [← sin_add_pi_div_two]; congr 1; push_cast; ring

/-- **The `E₈` algebra passes `S`-positivity** at every `n = 1, …, 29`. -/
theorem e8_row_nonneg : ∀ n ∈ Finset.Icc 1 29, 0 ≤ e8Row n := by
  intro n hn
  have hsign : 0 ≤ sinSign 60 (30 * n) * sinSign 60 (18 * n + 30) * sinSign 60 (10 * n + 30) := by
    revert n; decide
  obtain ⟨c1, hc1, h1⟩ := sin_eq_sinSign_mul 60 (30 * n) (by norm_num)
  obtain ⟨c2, hc2, h2⟩ := sin_eq_sinSign_mul 60 (18 * n + 30) (by norm_num)
  obtain ⟨c3, hc3, h3⟩ := sin_eq_sinSign_mul 60 (10 * n + 30) (by norm_num)
  have a1 : sin (π * n / 2) = (sinSign 60 (30 * n) : ℝ) * c1 := by
    rw [← h1]; congr 1; push_cast; ring
  have a2 : cos (π * n * 9 / 30) = (sinSign 60 (18 * n + 30) : ℝ) * c2 := by
    rw [← h2, show π * (n : ℝ) * 9 / 30 = π * ((18 * n : ℕ) : ℝ) / 60 by push_cast; ring,
      cos_as_sin60]
    norm_num
  have a3 : cos (π * n / 6) = (sinSign 60 (10 * n + 30) : ℝ) * c3 := by
    rw [← h3, show π * (n : ℝ) / 6 = π * ((10 * n : ℕ) : ℝ) / 60 by push_cast; ring,
      cos_as_sin60]
    norm_num
  rw [e8_row_factor, a1, a2, a3]
  have hs : (0 : ℝ) ≤ ((sinSign 60 (30 * n) * sinSign 60 (18 * n + 30) *
      sinSign 60 (10 * n + 30) : ℤ) : ℝ) := by exact_mod_cast hsign
  push_cast at hs
  have : 4 * ((sinSign 60 (30 * n) : ℝ) * c1) * ((sinSign 60 (18 * n + 30) : ℝ) * c2) *
      ((sinSign 60 (10 * n + 30) : ℝ) * c3) = ((sinSign 60 (30 * n) : ℝ) *
      (sinSign 60 (18 * n + 30) : ℝ) * (sinSign 60 (10 * n + 30) : ℝ)) * (4 * c1 * c2 * c3) := by
    ring
  rw [this]
  exact mul_nonneg hs (by positivity)

/-- A positive `sinSign` gives a positive sine. -/
theorem sin_pos_of_sinSign (M m : ℕ) (hM : 0 < M) (h : sinSign M m = 1) :
    0 < sin (π * m / M) := by
  obtain ⟨c, hc, hs⟩ := sin_eq_sinSign_mul M m hM
  rw [hs, h]; simpa using hc

/-- `{0, 18, 28}` fails at `n = 2`: the `E₈` sum vanishes and the `L_{10}` term is positive. -/
theorem e8_drop10_neg :
    sin (π * (2 : ℕ) / 30) + sin (π * (2 : ℕ) * 19 / 30) + sin (π * (2 : ℕ) * 29 / 30) < 0 := by
  have h0 : e8Row 2 = 0 := by
    rw [e8_row_factor]
    have : π * ((2 : ℕ) : ℝ) / 2 = π := by push_cast; ring
    rw [this, sin_pi]; ring
  have hp : 0 < sin (π * (2 : ℕ) * 11 / 30) := by
    have := sin_pos_of_sinSign 60 44 (by norm_num) (by decide)
    convert this using 2; push_cast; ring
  unfold e8Row at h0
  linarith

/-- `{0, 10, 28}` fails at `n = 4`: the `E₈` sum vanishes and the `L_{18}` term is positive. -/
theorem e8_drop18_neg :
    sin (π * (4 : ℕ) / 30) + sin (π * (4 : ℕ) * 11 / 30) + sin (π * (4 : ℕ) * 29 / 30) < 0 := by
  have h0 : e8Row 4 = 0 := by
    rw [e8_row_factor]
    have : π * ((4 : ℕ) : ℝ) / 2 = (2 : ℕ) * π := by push_cast; ring
    rw [this, sin_nat_mul_pi]; ring
  have hp : 0 < sin (π * (4 : ℕ) * 19 / 30) := by
    have := sin_pos_of_sinSign 60 152 (by norm_num) (by decide)
    convert this using 2; push_cast; ring
  unfold e8Row at h0
  linarith

/-- `{0, 10, 18}` fails at `n = 3`: the `E₈` sum vanishes (`cos(π/2) = 0`) and the `L_{28}` term
is positive. -/
theorem e8_drop28_neg :
    sin (π * (3 : ℕ) / 30) + sin (π * (3 : ℕ) * 11 / 30) + sin (π * (3 : ℕ) * 19 / 30) < 0 := by
  have h0 : e8Row 3 = 0 := by
    rw [e8_row_factor]
    have : π * ((3 : ℕ) : ℝ) / 6 = π / 2 := by push_cast; ring
    rw [this, cos_pi_div_two]; ring
  have hp : 0 < sin (π * (3 : ℕ) * 29 / 30) := by
    have := sin_pos_of_sinSign 60 174 (by norm_num) (by decide)
    convert this using 2; push_cast; ring
  unfold e8Row at h0
  linarith

end QOU.Transcendental.HeckeTemperleyLieb.KirillovOstrikSPositivityReal
