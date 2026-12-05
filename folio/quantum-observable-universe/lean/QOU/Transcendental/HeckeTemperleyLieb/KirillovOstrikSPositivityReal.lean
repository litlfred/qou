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

end QOU.Transcendental.HeckeTemperleyLieb.KirillovOstrikSPositivityReal
