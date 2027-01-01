/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.N5N26KoideEquipartitionAndMassDirectionBridge
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# The logarithm of the parameter-free Markov trace on the lepton ladder against the Koide relation

Preregistered: `computations/probes/n5_single_trace_rule/PREREGISTRATION-C2.md`, class C2.

The normalised Markov trace on two strands at the rank-two parameter has
`tr (σ ^ (2 g)) = ([3] q ^ (2 g) + q⁻¹ ^ (2 g)) / [2] ^ 2`. Cleared, with `x = q ^ 2`,
`xi = q⁻¹ ^ 2`: numerator `ladderNum g = [3] x ^ g + xi ^ g`, denominator `ladderDen = [3] + 1`.

1. `markov_weights_check`: the weights `[3]` and `1` over `[2] ^ 2` are normalised and give the
   rank-two Markov parameter, cleared.
2. `ladderNum_two_ge`: `[2]² x ≤ N₂`, with the exact defect `xi² (x³ - 1)(x² - 1)`.
3. `ladderNum_three_le`: `N₃ ≤ [2]² x³`.
4. `ladder_cube_bound`: `N₃ D² ≤ N₂³`, i.e. `t₃ ≤ t₂³`.
5. `no_log_readout_koide`: for every `ℓ` that is monotone on positives with `ℓ (a ^ 3) = 3 ℓ a`
   (a logarithm), the readouts `ℓ t₂`, `ℓ t₃` are not the second and third entries of an ordered
   positive Koide triple, for every `q ≥ 1`.

No value of `q` and no measured mass is used. `0 sorry`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.N5LogTraceRule

open QOU.StandardModel.N5N26KoideEquipartitionAndMassDirectionBridge

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- `[3] = q² + 1 + q⁻²`. -/
def qThree (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Cleared denominator `[2]² = [3] + 1`. -/
def ladderDen (q qi : R) : R := qThree q qi + 1

/-- Cleared numerator of `tr (σ ^ (2 g))`. -/
def ladderNum (q qi : R) (g : ℕ) : R := qThree q qi * (q ^ 2) ^ g + (qi ^ 2) ^ g

/-- The weights are normalised and reproduce the rank-two Markov parameter `q² / [2]`, cleared. -/
theorem markov_weights_check (q qi : R) (hq : q * qi = 1) :
    ladderDen q qi = (q + qi) ^ 2 ∧
      qThree q qi + 1 = ladderDen q qi ∧
      (q + qi) * (qThree q qi * q - 1 * qi) = ladderDen q qi * q ^ 2 := by
  refine ⟨?_, rfl, ?_⟩
  · unfold ladderDen qThree
    linear_combination -2 * hq
  · unfold ladderDen qThree
    linear_combination (q ^ 2 + qi ^ 2) * hq

omit [LinearOrder R] [IsStrictOrderedRing R] in
private theorem defect_aux (x xi : R) (hx : x * xi = 1) :
    (x + 1 + xi) * x ^ 2 + xi ^ 2 - ((x + 1 + xi) + 1) * x =
      xi ^ 2 * ((x ^ 3 - 1) * (x ^ 2 - 1)) := by
  linear_combination (-x ^ 3 * (x * xi + 1) + x + x * (x * xi + 1) + x * xi) * hx

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem sq_mul_sq_eq_one (q qi : R) (hq : q * qi = 1) : q ^ 2 * qi ^ 2 = 1 := by
  have : q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
  rw [this, hq, one_pow]

/-- Exact defect of the second rung: `N₂ - [2]² x = xi² (x³ - 1)(x² - 1)`. -/
theorem ladderNum_two_defect (q qi : R) (hq : q * qi = 1) :
    ladderNum q qi 2 - ladderDen q qi * q ^ 2 =
      (qi ^ 2) ^ 2 * (((q ^ 2) ^ 3 - 1) * ((q ^ 2) ^ 2 - 1)) := by
  have h := defect_aux (q ^ 2) (qi ^ 2) (sq_mul_sq_eq_one q qi hq)
  unfold ladderNum ladderDen qThree
  linear_combination h

/-- For `q ≥ 1`: `1 ≤ q²`, `0 < q⁻²`, `q⁻² ≤ 1`. -/
theorem sq_bounds (q qi : R) (hq : q * qi = 1) (hq1 : 1 ≤ q) :
    1 ≤ q ^ 2 ∧ 0 < qi ^ 2 ∧ qi ^ 2 ≤ 1 := by
  have hq0 : 0 < q := lt_of_lt_of_le zero_lt_one hq1
  have hqi0 : 0 < qi := by
    rcases lt_or_ge 0 qi with hpos | hneg
    · exact hpos
    · have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq0) hneg
      rw [hq] at this
      exact absurd this (not_le.mpr zero_lt_one)
  have hqi1 : qi ≤ 1 := by
    rcases le_or_gt qi 1 with hle | hgt
    · exact hle
    · have : 1 * 1 < q * qi := by nlinarith
      rw [hq] at this
      exact absurd this (by norm_num)
  refine ⟨by nlinarith, pow_pos hqi0 2, by nlinarith⟩

/-- Second rung from below: `[2]² x ≤ N₂` for `q ≥ 1`. -/
theorem ladderNum_two_ge (q qi : R) (hq : q * qi = 1) (hq1 : 1 ≤ q) :
    ladderDen q qi * q ^ 2 ≤ ladderNum q qi 2 := by
  obtain ⟨hx1, hxi0, _⟩ := sq_bounds q qi hq hq1
  have hd := ladderNum_two_defect q qi hq
  have h3 : 0 ≤ (q ^ 2) ^ 3 - 1 := by
    have : (1 : R) ≤ (q ^ 2) ^ 3 := one_le_pow₀ hx1
    linarith
  have h2 : 0 ≤ (q ^ 2) ^ 2 - 1 := by
    have : (1 : R) ≤ (q ^ 2) ^ 2 := one_le_pow₀ hx1
    linarith
  have : 0 ≤ (qi ^ 2) ^ 2 * (((q ^ 2) ^ 3 - 1) * ((q ^ 2) ^ 2 - 1)) :=
    mul_nonneg (le_of_lt (pow_pos hxi0 2)) (mul_nonneg h3 h2)
  linarith

/-- Third rung from above: `N₃ ≤ [2]² x³` for `q ≥ 1`. -/
theorem ladderNum_three_le (q qi : R) (hq : q * qi = 1) (hq1 : 1 ≤ q) :
    ladderNum q qi 3 ≤ ladderDen q qi * (q ^ 2) ^ 3 := by
  obtain ⟨hx1, hxi0, hxi1⟩ := sq_bounds q qi hq hq1
  have ha : (qi ^ 2) ^ 3 ≤ 1 := pow_le_one₀ (le_of_lt hxi0) hxi1
  have hb : (1 : R) ≤ (q ^ 2) ^ 3 := one_le_pow₀ hx1
  unfold ladderNum ladderDen
  nlinarith

/-- `0 < [2]²` for `q ≥ 1`. -/
theorem ladderDen_pos (q qi : R) (hq : q * qi = 1) (hq1 : 1 ≤ q) : 0 < ladderDen q qi := by
  obtain ⟨hx1, hxi0, _⟩ := sq_bounds q qi hq hq1
  unfold ladderDen qThree
  linarith

/-- **`t₃ ≤ t₂³`, cleared:** `N₃ D² ≤ N₂³` for `q ≥ 1`. -/
theorem ladder_cube_bound (q qi : R) (hq : q * qi = 1) (hq1 : 1 ≤ q) :
    ladderNum q qi 3 * ladderDen q qi ^ 2 ≤ ladderNum q qi 2 ^ 3 := by
  obtain ⟨hx1, _, _⟩ := sq_bounds q qi hq hq1
  have hD := ladderDen_pos q qi hq hq1
  have h2 := ladderNum_two_ge q qi hq hq1
  have h3 := ladderNum_three_le q qi hq hq1
  have hDx : 0 ≤ ladderDen q qi * q ^ 2 := mul_nonneg (le_of_lt hD) (by linarith)
  calc ladderNum q qi 3 * ladderDen q qi ^ 2
      ≤ ladderDen q qi * (q ^ 2) ^ 3 * ladderDen q qi ^ 2 :=
        mul_le_mul_of_nonneg_right h3 (le_of_lt (pow_pos hD 2))
    _ = (ladderDen q qi * q ^ 2) ^ 3 := by ring
    _ ≤ ladderNum q qi 2 ^ 3 := pow_le_pow_left₀ hDx h2 3

/-- **No logarithmic readout of the parameter-free Markov trace is Koide, for every `q ≥ 1`.**
Let `t₂, t₃` be the trace values (`D t_g = N_g`) and `ℓ` any map that is monotone on positives
with `ℓ (a ^ 3) = 3 ℓ a`. If `ℓ t₂ = sm ^ 2` and `ℓ t₃ = st ^ 2` with `0 < se < sm < st`, the Koide
defect of `(se, sm, st)` is not zero, whatever `se` is. -/
theorem no_log_readout_koide (q qi : R) (hq : q * qi = 1) (hq1 : 1 ≤ q)
    (t2 t3 : R) (ht2 : ladderDen q qi * t2 = ladderNum q qi 2)
    (ht3 : ladderDen q qi * t3 = ladderNum q qi 3)
    (ℓ : R → R) (hmono : ∀ a b : R, 0 < a → a ≤ b → ℓ a ≤ ℓ b)
    (hcube : ∀ a : R, 0 < a → ℓ (a ^ 3) = 3 * ℓ a)
    {se sm st : R} (hse : 0 < se) (hsem : se < sm) (hmt : sm < st)
    (h2 : ℓ t2 = sm ^ 2) (h3 : ℓ t3 = st ^ 2) :
    koideDefect3 se sm st ≠ 0 := by
  intro hk
  obtain ⟨hx1, hxi0, _⟩ := sq_bounds q qi hq hq1
  have hD := ladderDen_pos q qi hq hq1
  have hN3 : 0 < ladderNum q qi 3 := by
    unfold ladderNum qThree
    have : 0 < (q ^ 2) ^ 3 := pow_pos (by linarith) 3
    have : 0 < (qi ^ 2) ^ 3 := pow_pos hxi0 3
    nlinarith
  have ht3pos : 0 < t3 := by
    rcases lt_or_ge 0 t3 with hpos | hneg
    · exact hpos
    · have : ladderDen q qi * t3 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hD) hneg
      rw [ht3] at this
      exact absurd this (not_le.mpr hN3)
  have hcb := ladder_cube_bound q qi hq hq1
  rw [← ht2, ← ht3] at hcb
  have hle : ladderDen q qi ^ 3 * t3 ≤ ladderDen q qi ^ 3 * t2 ^ 3 := by
    calc ladderDen q qi ^ 3 * t3 = ladderDen q qi * t3 * ladderDen q qi ^ 2 := by ring
      _ ≤ (ladderDen q qi * t2) ^ 3 := hcb
      _ = ladderDen q qi ^ 3 * t2 ^ 3 := by ring
  have ht : t3 ≤ t2 ^ 3 := le_of_mul_le_mul_left hle (pow_pos hD 3)
  have hl : ℓ t3 ≤ 3 * ℓ t2 := by
    have ht2pos : 0 < t2 := by
      rcases lt_or_ge 0 t2 with hpos | hneg
      · exact hpos
      · have h1 : ladderDen q qi * t2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hD) hneg
        have h2' := ladderNum_two_ge q qi hq hq1
        rw [ht2] at h1
        have : 0 < ladderDen q qi * q ^ 2 := mul_pos hD (by linarith)
        linarith
    have := hmono t3 (t2 ^ 3) ht3pos ht
    rw [hcube t2 ht2pos] at this
    exact this
  rw [h2, h3] at hl
  have hsm : 0 < sm := lt_trans hse hsem
  have hsm2 : 0 < sm ^ 2 := pow_pos hsm 2
  have hk' := (koide_two_rule_sharp_obstruction hse hsem hmt hk).2.2.2
  nlinarith

end QOU.StandardModel.N5LogTraceRule
