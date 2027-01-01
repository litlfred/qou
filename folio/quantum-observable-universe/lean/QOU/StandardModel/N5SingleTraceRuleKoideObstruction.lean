/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.N5N26KoideEquipartitionAndMassDirectionBridge
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module

/-!
# One linear braid-trace rule on the lepton ladder against the Koide relation

Preregistered: `computations/probes/n5_single_trace_rule/PREREGISTRATION.md`, class C1.

The charged lepton of generation `g` is the two-strand word `σ ^ (2 g)`. A *linear readout* is one map
`L` to the base ring that respects subtraction and scalars, with `m g = L (σ ^ (2 g))`.

1. `hecke_sq_sq`: from `σ² = h σ + 1` alone, `σ⁴ = (h² + 2) σ² - 1`.
2. `ladder_recurrence`: `σ ^ (2 (g + 2)) = (h² + 2) σ ^ (2 (g + 1)) - σ ^ (2 g)`.
3. `linear_readout_recurrence`: every linear readout satisfies
   `m (g + 2) = (h² + 2) m (g + 1) - m g`.
4. `koide_forces_large_coefficient`: an ordered positive Koide triple with `m₃ = d m₂ - m₁` has
   `1369 < 100 d`.
5. `no_linear_readout_koide`: with `h = q - q⁻¹`, so `d = q² + q⁻²`, no linear readout gives an
   ordered positive Koide triple when `1 ≤ q ≤ 3`.

No value of `q` and no measured mass is used. `0 sorry`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.N5SingleTraceRule

open QOU.StandardModel.N5N26KoideEquipartitionAndMassDirectionBridge

section Algebra

variable {R : Type*} [CommRing R] {H : Type*} [Ring H] [Algebra R H]

/-- From the Hecke quadratic `σ² = h σ + 1`: `σ⁴ = (h² + 2) σ² - 1`. -/
theorem hecke_sq_sq (h : R) (σ : H) (hσ : σ * σ = h • σ + 1) :
    (σ * σ) * (σ * σ) = (h ^ 2 + 2) • (σ * σ) - 1 := by
  have e0 : (σ * σ) * (σ * σ) = (h • σ + 1) * (h • σ + 1) := by rw [hσ]
  have e1 : (h • σ + 1) * (h • σ + 1) = (h * h) • (σ * σ) + (2 * h) • σ + 1 := by
    simp only [add_mul, mul_add, smul_mul_smul_comm, one_mul, mul_one]
    module
  rw [e0, e1, hσ]
  module

/-- The ladder `σ ^ (2 g)` obeys the three-term recurrence with coefficient `h² + 2`. -/
theorem ladder_recurrence (h : R) (σ : H) (hσ : σ * σ = h • σ + 1) (g : ℕ) :
    (σ * σ) ^ (g + 2) = (h ^ 2 + 2) • (σ * σ) ^ (g + 1) - (σ * σ) ^ g := by
  have hs := hecke_sq_sq h σ hσ
  calc (σ * σ) ^ (g + 2) = (σ * σ) ^ g * ((σ * σ) * (σ * σ)) := by
        rw [pow_add, pow_two]
    _ = (σ * σ) ^ g * ((h ^ 2 + 2) • (σ * σ) - 1) := by rw [hs]
    _ = (h ^ 2 + 2) • (σ * σ) ^ (g + 1) - (σ * σ) ^ g := by
        rw [mul_sub, mul_one, mul_smul_comm, ← pow_succ]

/-- Every linear readout of the ladder satisfies the same recurrence. -/
theorem linear_readout_recurrence (h : R) (σ : H) (hσ : σ * σ = h • σ + 1)
    (L : H → R) (hsub : ∀ x y : H, L (x - y) = L x - L y)
    (hsmul : ∀ (r : R) (x : H), L (r • x) = r * L x) (g : ℕ) :
    L ((σ * σ) ^ (g + 2)) = (h ^ 2 + 2) * L ((σ * σ) ^ (g + 1)) - L ((σ * σ) ^ g) := by
  rw [ladder_recurrence h σ hσ g, hsub, hsmul]

end Algebra

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- An ordered positive Koide triple whose masses satisfy `m₃ = d m₂ - m₁` has `1369 < 100 d`. -/
theorem koide_forces_large_coefficient {se sm st d : R}
    (hse : 0 < se) (hsem : se < sm) (hmt : sm < st)
    (hk : koideDefect3 se sm st = 0) (hrec : st ^ 2 = d * sm ^ 2 - se ^ 2) :
    1369 < 100 * d := by
  have hsm : 0 < sm := lt_trans hse hsem
  have hsm2 : 0 < sm ^ 2 := pow_pos hsm 2
  have hse2 : 0 < se ^ 2 := pow_pos hse 2
  have h := (koide_two_rule_sharp_obstruction hse hsem hmt hk).2.2.2
  rw [hrec] at h
  have h2 : 1369 * sm ^ 2 < 100 * d * sm ^ 2 := by nlinarith
  rcases lt_or_ge 1369 (100 * d) with hlt | hle
  · exact hlt
  · have : 100 * d * sm ^ 2 ≤ 1369 * sm ^ 2 := mul_le_mul_of_nonneg_right hle (le_of_lt hsm2)
    exact absurd h2 (not_lt.mpr this)

/-- **No linear readout on the lepton ladder is Koide for `1 ≤ q ≤ 3`.** Let `σ` satisfy the Hecke
quadratic with `h = q - q⁻¹` and let `L` be any linear functional. If the three readouts are the
squares of `0 < se < sm < st`, the Koide defect of `(se, sm, st)` is not zero. -/
theorem no_linear_readout_koide {H : Type*} [Ring H] [Algebra R H]
    (q qi : R) (hq : q * qi = 1) (hq1 : 1 ≤ q) (hq3 : q ≤ 3)
    (σ : H) (hσ : σ * σ = (q - qi) • σ + 1)
    (L : H → R) (hsub : ∀ x y : H, L (x - y) = L x - L y)
    (hsmul : ∀ (r : R) (x : H), L (r • x) = r * L x)
    {se sm st : R} (hse : 0 < se) (hsem : se < sm) (hmt : sm < st)
    (h1 : L ((σ * σ) ^ 1) = se ^ 2) (h2 : L ((σ * σ) ^ 2) = sm ^ 2)
    (h3 : L ((σ * σ) ^ 3) = st ^ 2) :
    koideDefect3 se sm st ≠ 0 := by
  intro hk
  have hrec := linear_readout_recurrence (q - qi) σ hσ L hsub hsmul 1
  rw [h1, h2, h3] at hrec
  have hbig := koide_forces_large_coefficient hse hsem hmt hk hrec
  have hd : (q - qi) ^ 2 + 2 = q ^ 2 + qi ^ 2 := by linear_combination -2 * hq
  rw [hd] at hbig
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
  have hq2 : q ^ 2 ≤ 9 := by nlinarith
  have hqi2 : qi ^ 2 ≤ 1 := by nlinarith
  linarith

end Ordered

end QOU.StandardModel.N5SingleTraceRule
