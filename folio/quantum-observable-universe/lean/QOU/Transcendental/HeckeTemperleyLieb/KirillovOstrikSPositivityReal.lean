import QOU.BringsSurface.KirillovOstrikADE
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The one archimedean step of the Kirillov–Ostrik `S`-positivity test

`QOU/BringsSurface/KirillovOstrikADE.lean` §5 decides `S`-positivity of two-label candidates
`L_0 ⊕ L_j` combinatorially, through `sinSign M m`, a sign read off `m mod 2M`. This module has a
single theorem, the archimedean step, `kirillovOstrik_archimedean_step`:

1. `sinSign M m` **is** the sign of the real number `sin(πm/M)`: `sin(πm/M) = sinSign M m · c`
   for some `c > 0`;
2. consequently `PairPositive k j` is exactly the statement that the real `S`-matrix sums
   `S_{l0} + S_{lj} ∝ sin(πn/N) + sin(πn(j+1)/N)` are `≥ 0` for `n = 1, …, k+1`, `N = k + 2`
   (by sum-to-product, `sin(πn/N) + sin(πn(j+1)/N) = 2 sin(πn(j+2)/(2N)) cos(πnj/(2N))`).

The proof uses periodicity of `sin`, positivity on `(0, π)`, and sum-to-product. Everything else
in the Kirillov–Ostrik files is algebraic or combinatorial.
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.KirillovOstrikSPositivityReal

open Real QOU.BringsSurface.KirillovOstrikADE

/-- **The archimedean step.** (1) The combinatorial sign `sinSign M m` is the sign of
`sin(πm/M)`. (2) `PairPositive k j ↔ ∀ n ∈ [1, k+1], sin(πn/N) + sin(πn(j+1)/N) ≥ 0`. -/
theorem kirillovOstrik_archimedean_step :
    (∀ M m : ℕ, 0 < M → ∃ c : ℝ, 0 < c ∧ sin (π * m / M) = (sinSign M m : ℝ) * c) ∧
    (∀ k j : ℕ, PairPositive k j ↔ ∀ n ∈ Finset.Icc 1 (k + 1),
      0 ≤ sin (π * n / (k + 2 : ℕ)) + sin (π * (n * (j + 1) : ℕ) / (k + 2 : ℕ))) := by
  have key : ∀ M m : ℕ, 0 < M →
      ∃ c : ℝ, 0 < c ∧ sin (π * m / M) = (sinSign M m : ℝ) * c := by
    intro M m hM
    have hMr : (0 : ℝ) < M := by exact_mod_cast hM
    set r := m % (2 * M) with hr
    have hm : m = 2 * M * (m / (2 * M)) + r := (Nat.div_add_mod m (2 * M)).symm
    have hper : sin (π * m / M) = sin (π * r / M) := by
      have : π * (m : ℝ) / M = π * r / M + ((m / (2 * M) : ℕ) : ℝ) * (2 * π) := by
        conv_lhs => rw [hm]
        push_cast
        rw [div_add' _ _ _ hMr.ne', div_left_inj' hMr.ne']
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
        rw [ht, div_eq_iff hMr.ne']; push_cast; ring
      rw [this, sin_nat_mul_pi]; simp
    · rw [if_neg h0]
      have hr0 : r ≠ 0 := by intro h; apply h0; rw [← hrM, h, Nat.zero_mod]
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
        have hrM' : r ≠ M := by intro h; apply h0; rw [← hrM, h, Nat.mod_self]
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
            rw [Nat.cast_sub hgt.le, div_add' _ _ _ hMr.ne', div_left_inj' hMr.ne']; ring
          rw [this, sin_add_pi]; push_cast; ring
  refine ⟨key, fun k j => ?_⟩
  have hN : (0 : ℝ) < ((k + 2 : ℕ) : ℝ) := by positivity
  unfold PairPositive
  refine forall₂_congr fun n _ => ?_
  -- sum-to-product
  have hfac : sin (π * n / (k + 2 : ℕ)) + sin (π * (n * (j + 1) : ℕ) / (k + 2 : ℕ)) =
      2 * sin (π * (n * (j + 2) : ℕ) / (2 * (k + 2) : ℕ)) *
        sin (π * (n * j + (k + 2) : ℕ) / (2 * (k + 2) : ℕ)) := by
    rw [sin_add_sin]
    have e1 : (π * n / (k + 2 : ℕ) + π * (n * (j + 1) : ℕ) / (k + 2 : ℕ)) / 2 =
        π * (n * (j + 2) : ℕ) / (2 * (k + 2) : ℕ) := by
      push_cast; field_simp; ring
    have e2 : sin (π * (n * j + (k + 2) : ℕ) / (2 * (k + 2) : ℕ)) =
        cos ((π * n / (k + 2 : ℕ) - π * (n * (j + 1) : ℕ) / (k + 2 : ℕ)) / 2) := by
      rw [← cos_neg, ← sin_add_pi_div_two]
      congr 1
      push_cast; field_simp; ring
    rw [e1, e2]
  rw [hfac]
  obtain ⟨c1, hc1, h1⟩ := key (2 * (k + 2)) (n * (j + 2)) (by omega)
  obtain ⟨c2, hc2, h2⟩ := key (2 * (k + 2)) (n * j + (k + 2)) (by omega)
  rw [h1, h2]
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
