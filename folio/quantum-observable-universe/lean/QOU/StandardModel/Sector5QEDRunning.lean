/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import QOU.StandardModel.JointVolumeFormBox

/-!
# Sector-5 1-Loop QED Charge-Sum Coefficients and Multiplicative RG Step Bound (`[CommRing R]`)

Pure ring-first (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
zero `ℝ`/`ℂ`, zero `[Field]`, zero `Matrix`, zero `sorry`, zero empirical literals) formalisation
of the two algebraic pillars behind Gap #1 Mechanism 1A (running `α(μ_k)` on the finite
`q₀`-filtration ladder via Sector 5's 16 Weyl states `Λ^{even}(V ⊕ W*)`):

1. **Cleared `324×` Squared-Charge Sums from `Joint5DCharges` (`Λ⁵(V ⊕ W*) ≅ 1`):**
   - `one_gen_charge_sq_sum_cleared`: `3 Q_u² + 3 Q_d² + Q_e² + Q_ν² = 8/3`
     (unconditional `2×`-cleared over any `[CommRing R]`, and exact `= 864` when `2` is regular).
   - `light_quarks_charge_sq_sum_cleared`: `3 Q_u² + 6 Q_d² = 2`
     (unconditional `4×`-cleared over any `[CommRing R]`, and exact `= 648` when `2` is regular).
   - `five_flavor_charge_sq_sum_cleared`: `3 Q_e² + 6 Q_u² + 9 Q_d² = 20/3`
     (unconditional `4×`-cleared over any `[CommRing R]`, and exact `= 2160` when `2` is regular).
2. **Exact Algebraic Multiplicative `K`-Step RG Quadratic Lower Bound (`mult_rg_step_ge_quad_bound`):**
   Over any strictly ordered commutative ring, for every `0 ≤ δ` and `K : ℕ`:
   `2 * (1 + K * δ) + (K * (K - 1)) * δ² ≤ 2 * (1 + δ)^K`,
   specialising at `K = 44` to `1 + 44 δ + 946 δ² ≤ (1 + δ)^44` (`mult_rg_44_step_quad_bound`).

-- Ref: [sirlin1978] A. Sirlin, Current algebra formulation of radiative corrections in gauge theories, Rev. Mod. Phys. 50 (1978) 573.
-- Ref: [marciano-sirlin2006] W. J. Marciano and A. Sirlin, Improved calculation of electroweak radiative corrections, Phys. Rev. Lett. 96 (2006) 032002.
-/

set_option autoImplicit false

namespace QOU.StandardModel.Sector5QEDRunning

open QOU.StandardModel.JointVolumeFormBox (Joint5DCharges)

section ChargeSums

variable {R : Type*} [CommRing R]

/-- Unconditional `2×`-cleared one-generation squared-charge sum over any `[CommRing R]`:
`2 * (3 (18 Q_u)² + 3 (18 Q_d)² + (18 Q_e)² + (18 Q_ν)²) = 2 * 864` (`= 2 * (8/3) * 324`). -/
theorem two_mul_one_gen_charge_sq_sum (ch : Joint5DCharges R) :
    2 * (3 * ch.qu18 ^ 2 + 3 * ch.qd18 ^ 2 + ch.qe18 ^ 2 + ch.qnu18 ^ 2) = 2 * 864 := by
  have hy := ch.two_mul_yV18
  linear_combination
    6 * (ch.qu18 + ch.yV18 + 9) * ch.qu_def +
    6 * (ch.qd18 + ch.yV18 - 9) * ch.qd_def +
    2 * (ch.qe18 - 18) * ch.qe_def +
    2 * ch.qnu18 * ch.qnu_def +
    3 * (2 * ch.yV18 + 6) * hy

/-- **One-generation Sector-5 squared-charge sum (`one_gen_charge_sq_sum_cleared`):**
Whenever `2` is non-zero-divisor in `R`, `3 Q_u² + 3 Q_d² + Q_e² + Q_ν² = 8/3`
(in `324×`-cleared units: `= 864`). -/
theorem one_gen_charge_sq_sum_cleared (ch : Joint5DCharges R)
    (h2 : ∀ x : R, 2 * x = 0 → x = 0) :
    3 * ch.qu18 ^ 2 + 3 * ch.qd18 ^ 2 + ch.qe18 ^ 2 + ch.qnu18 ^ 2 = 864 := by
  have h := two_mul_one_gen_charge_sq_sum ch
  have hdiff : 2 * ((3 * ch.qu18 ^ 2 + 3 * ch.qd18 ^ 2 + ch.qe18 ^ 2 + ch.qnu18 ^ 2) - 864) = 0 := by
    linear_combination h
  exact sub_eq_zero.mp (h2 _ hdiff)

/-- Unconditional `4×`-cleared light-quark `(u, d, s)` squared-charge sum over any `[CommRing R]`:
`4 * (3 (18 Q_u)² + 6 (18 Q_d)²) = 4 * 648` (`= 4 * 2 * 324`). -/
theorem four_mul_light_quarks_charge_sq_sum (ch : Joint5DCharges R) :
    4 * (3 * ch.qu18 ^ 2 + 6 * ch.qd18 ^ 2) = 4 * 648 := by
  have hy := ch.two_mul_yV18
  linear_combination
    12 * (ch.qu18 + ch.yV18 + 9) * ch.qu_def +
    24 * (ch.qd18 + ch.yV18 - 9) * ch.qd_def +
    (18 * ch.yV18 - 54) * hy

/-- **Light-quark triplet `(u, d, s)` squared-charge sum (`light_quarks_charge_sq_sum_cleared`):**
Whenever `2` is non-zero-divisor in `R`, `3 Q_u² + 3 Q_d² + 3 Q_s² = 2`
(in `324×`-cleared units: `= 648 = 2 * 324`). -/
theorem light_quarks_charge_sq_sum_cleared (ch : Joint5DCharges R)
    (h2 : ∀ x : R, 2 * x = 0 → x = 0) :
    3 * ch.qu18 ^ 2 + 6 * ch.qd18 ^ 2 = 648 := by
  have h := four_mul_light_quarks_charge_sq_sum ch
  have hdiff1 : 2 * (2 * ((3 * ch.qu18 ^ 2 + 6 * ch.qd18 ^ 2) - 648)) = 0 := by
    linear_combination h
  exact sub_eq_zero.mp (h2 _ (h2 _ hdiff1))

/-- Unconditional `4×`-cleared 5-flavor SM (`e, μ, τ; u, c; d, s, b`) squared-charge sum
over any `[CommRing R]`:
`4 * (3 (18 Q_e)² + 6 (18 Q_u)² + 9 (18 Q_d)²) = 4 * 2160` (`= 4 * (20/3) * 324`). -/
theorem four_mul_five_flavor_charge_sq_sum (ch : Joint5DCharges R) :
    4 * (3 * ch.qe18 ^ 2 + 6 * ch.qu18 ^ 2 + 9 * ch.qd18 ^ 2) = 4 * 2160 := by
  have hy := ch.two_mul_yV18
  linear_combination
    12 * (ch.qe18 - 18) * ch.qe_def +
    24 * (ch.qu18 + ch.yV18 + 9) * ch.qu_def +
    36 * (ch.qd18 + ch.yV18 - 9) * ch.qd_def +
    (30 * ch.yV18 - 18) * hy

/-- **Five-flavor SM squared-charge sum below `M_Z` (`five_flavor_charge_sq_sum_cleared`):**
Whenever `2` is non-zero-divisor in `R`, `3 Q_e² + 6 Q_u² + 9 Q_d² = 20/3`
(in `324×`-cleared units: `= 2160`, so `3 * 2160 = 20 * 324`). -/
theorem five_flavor_charge_sq_sum_cleared (ch : Joint5DCharges R)
    (h2 : ∀ x : R, 2 * x = 0 → x = 0) :
    3 * ch.qe18 ^ 2 + 6 * ch.qu18 ^ 2 + 9 * ch.qd18 ^ 2 = 2160 := by
  have h := four_mul_five_flavor_charge_sq_sum ch
  have hdiff1 : 2 * (2 * ((3 * ch.qe18 ^ 2 + 6 * ch.qu18 ^ 2 + 9 * ch.qd18 ^ 2) - 2160)) = 0 := by
    linear_combination h
  exact sub_eq_zero.mp (h2 _ (h2 _ hdiff1))

end ChargeSums

section MultiplicativeRG

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact Algebraic Multiplicative `K`-Step RG Quadratic Lower Bound
(`mult_rg_step_ge_quad_bound`):**
For every `0 ≤ δ` and every `K : ℕ` in any strictly ordered commutative ring (cleared by `2`,
zero division): `2 * (1 + K * δ) + (K * (K - 1)) * δ² ≤ 2 * (1 + δ)^K`. -/
theorem mult_rg_step_ge_quad_bound {δ : R} (hδ : 0 ≤ δ) (K : ℕ) :
    2 * (1 + (K : R) * δ) + ((K * (K - 1) : ℕ) : R) * δ ^ 2 ≤ 2 * (1 + δ) ^ K := by
  induction K with
  | zero =>
    simp
  | succ n ih =>
    have hstep : 0 ≤ 1 + δ := by linarith
    have hmul : (2 * (1 + (n : R) * δ) + ((n * (n - 1) : ℕ) : R) * δ ^ 2) * (1 + δ) ≤
        (2 * (1 + δ) ^ n) * (1 + δ) :=
      mul_le_mul_of_nonneg_right ih hstep
    have hcube : 0 ≤ ((n * (n - 1) : ℕ) : R) * δ ^ 3 :=
      mul_nonneg (Nat.cast_nonneg _) (pow_nonneg hδ 3)
    have hnat : (n + 1) * n = n * (n - 1) + 2 * n := by
      cases n with
      | zero => simp
      | succ m =>
        simp only [Nat.add_sub_cancel]
        ring
    have hcast : (((n + 1) * n : ℕ) : R) = ((n * (n - 1) : ℕ) : R) + 2 * (n : R) := by
      rw [hnat]
      push_cast
      ring
    have hexp : 2 * (1 + ((n + 1 : ℕ) : R) * δ) + ((((n + 1) * n : ℕ) : R)) * δ ^ 2 +
        ((n * (n - 1) : ℕ) : R) * δ ^ 3 =
        (2 * (1 + (n : R) * δ) + ((n * (n - 1) : ℕ) : R) * δ ^ 2) * (1 + δ) := by
      rw [hcast]
      push_cast
      ring
    have hpow : 2 * (1 + δ) ^ (n + 1) = (2 * (1 + δ) ^ n) * (1 + δ) := by
      rw [pow_succ]
      ring
    simp only [Nat.add_sub_cancel]
    linarith

/-- **44-Step `q₀`-Filtration Multiplicative Enhancement Bound (`mult_rg_44_step_quad_bound`):**
For every `0 ≤ δ`, `1 + 44 δ + 946 δ² ≤ (1 + δ)^44` (since `44 * 43 / 2 = 946`). -/
theorem mult_rg_44_step_quad_bound {δ : R} (hδ : 0 ≤ δ) :
    1 + 44 * δ + 946 * δ ^ 2 ≤ (1 + δ) ^ 44 := by
  have h := mult_rg_step_ge_quad_bound hδ 44
  norm_num at h
  linarith

end MultiplicativeRG

end QOU.StandardModel.Sector5QEDRunning
