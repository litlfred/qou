import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.Core.QStep

/-!
# QOU.ParticleInteractions.SilverRatioBetaDecayNull — Algebraic Silver-Ratio & Crossing-Energy Core

Algebraic core of the silver-ratio β-decay null point (`q² - 2q - 1 = 0`):

* Over any commutative ring `R` containing a square root `s` of `2` (`s * s = 2`), `1 ± s` are exact
  roots of `X² - 2X - 1 = 0` (`silver_ratio_polynomial_root_of_sq`) and the Hoefsmit squared
  coupling `(q⁴ + q² + 1) / (q² + 1)²` evaluates to `7 / 8` (`hoefsmit_b_squared_of_sq`).
* `beta_decay_null_iff_h_zero_or_two` and `beta_decay_null_iff_crossing_energy_zero_or_one`:
  `Δ(net) = h(h - 2)/2` vanishes iff `h ∈ {0, 2}`, equivalently crossing energy `∈ {0, 1}`.
* `hbarQ_eq_zero_iff`: `ℏ_q = 1 - q⁻¹` vanishes iff `q = 1`.

The `Real.sqrt 2` and `Filter.Tendsto` specializations (`silver_ratio_polynomial_root`,
`hoefsmit_b_squared_at_silver_ratio`, `crossing_energy_eq_one_iff`,
`crossing_energy_one_not_on_unit_circle`, `tendsto_hbarQ_atTop`, `tendsto_volTerm_atTop`) live in
`QOU.Transcendental.Confinement.SilverRatioBetaDecayNullReal` (`epic qou-dk7p`).

-- Ref: [leitner2026] prop:neutron-qvalue-symbolic
-- Ref: [wenzl1988] doi:10.1007/BF01404457 (Hecke Markov trace)
-- Ref: [hoefsmit1974] (Hoefsmit seminormal forms)
-/

set_option autoImplicit false

namespace QOU.ParticleInteractions.SilverRatioBetaDecayNull

section AlgebraicExtension

/-- Over any commutative ring `R`, if `s * s = 2`, then `1 + s` and `1 - s` are roots of
`X² - 2X - 1 = 0`. -/
theorem silver_ratio_polynomial_root_of_sq {R : Type*} [CommRing R] {s : R} (hs : s * s = 2) :
    (1 + s) ^ 2 - 2 * (1 + s) - 1 = 0 ∧ (1 - s) ^ 2 - 2 * (1 - s) - 1 = 0 := by
  constructor
  · calc (1 + s) ^ 2 - 2 * (1 + s) - 1 = s * s - 2 := by ring
      _ = 2 - 2 := by rw [hs]
      _ = 0 := sub_self 2
  · calc (1 - s) ^ 2 - 2 * (1 - s) - 1 = s * s - 2 := by ring
      _ = 2 - 2 := by rw [hs]
      _ = 0 := sub_self 2

/-- Cleared-denominator identity over any `[CommRing R]`: if `s * s = 2` and `q = 1 + s`, then
`8 * (q⁴ + q² + 1) = 7 * (q² + 1)²`. -/
theorem hoefsmit_b_squared_cleared_of_sq {R : Type*} [CommRing R] {s : R} (hs : s * s = 2) :
    8 * ((1 + s) ^ 4 + (1 + s) ^ 2 + 1) = 7 * ((1 + s) ^ 2 + 1) ^ 2 := by
  have hq2 : (1 + s) ^ 2 = 3 + 2 * s := by
    calc (1 + s) ^ 2 = 1 + 2 * s + s * s := by ring
      _ = 1 + 2 * s + 2 := by rw [hs]
      _ = 3 + 2 * s := by ring
  have hq4 : (1 + s) ^ 4 = 17 + 12 * s := by
    calc (1 + s) ^ 4 = ((1 + s) ^ 2) ^ 2 := by ring
      _ = (3 + 2 * s) ^ 2 := by rw [hq2]
      _ = 9 + 12 * s + 4 * (s * s) := by ring
      _ = 9 + 12 * s + 4 * 2 := by rw [hs]
      _ = 17 + 12 * s := by ring
  have hden : ((1 + s) ^ 2 + 1) ^ 2 = 24 + 16 * s := by
    calc ((1 + s) ^ 2 + 1) ^ 2 = (4 + 2 * s) ^ 2 := by rw [hq2]; ring
      _ = 16 + 16 * s + 4 * (s * s) := by ring
      _ = 16 + 16 * s + 4 * 2 := by rw [hs]
      _ = 24 + 16 * s := by ring
  rw [hden, hq4, hq2]
  ring

/-- Field-division form: over any `[Field K]` with `8 ≠ 0`, `s * s = 2`, and `(1 + s)² + 1 ≠ 0`,
`((1 + s)⁴ + (1 + s)² + 1) / ((1 + s)² + 1)² = 7 / 8`. -/
theorem hoefsmit_b_squared_of_sq {K : Type*} [Field K] {s : K} (hs : s * s = 2)
    (h8 : (8 : K) ≠ 0) (hden : (1 + s) ^ 2 + 1 ≠ 0) :
    ((1 + s) ^ 4 + (1 + s) ^ 2 + 1) / ((1 + s) ^ 2 + 1) ^ 2 = 7 / 8 := by
  rw [div_eq_div_iff (pow_ne_zero 2 hden) h8]
  linear_combination hoefsmit_b_squared_cleared_of_sq hs

end AlgebraicExtension

/-- Hecke skein parameter `h = q - q⁻¹`. -/
noncomputable def heckeSkein (q : ℝ) : ℝ := q - 1 / q

/-- Symbolic `Δ(net) = h(h - 2)/2` from `prop:neutron-qvalue-symbolic`. -/
noncomputable def deltaNet (q : ℝ) : ℝ :=
  heckeSkein q * (heckeSkein q - 2) / 2

/-- **β-decay null condition**: `Δ(net)` vanishes iff `h = 0` or `h = 2`. -/
theorem beta_decay_null_iff_h_zero_or_two (q : ℝ) (_ : q > 0) :
    deltaNet q = 0 ↔ heckeSkein q = 0 ∨ heckeSkein q = 2 := by
  unfold deltaNet
  constructor
  · intro h
    have h' : heckeSkein q * (heckeSkein q - 2) = 0 := by linarith
    rcases mul_eq_zero.mp h' with h1 | h2
    · left; exact h1
    · right; linarith
  · intro h
    rcases h with h1 | h2
    · simp [h1]
    · rw [h2]; ring

/-- Per-crossing energy `E_×(q) = ½(q - q⁻¹)`. -/
noncomputable def crossingEnergy (q : ℝ) : ℝ := heckeSkein q / 2

/-- `E_× = h/2`, definitionally. -/
theorem crossingEnergy_eq_half_heckeSkein (q : ℝ) :
    crossingEnergy q = heckeSkein q / 2 := rfl

/-- **The β-decay null is exactly zero-or-unit crossing energy.** -/
theorem beta_decay_null_iff_crossing_energy_zero_or_one (q : ℝ) (hq : q > 0) :
    deltaNet q = 0 ↔ crossingEnergy q = 0 ∨ crossingEnergy q = 1 := by
  rw [beta_decay_null_iff_h_zero_or_two q hq]
  unfold crossingEnergy
  constructor
  · rintro (h | h)
    · left; rw [h]; norm_num
    · right; rw [h]; norm_num
  · rintro (h | h)
    · left; linarith
    · right; linarith

/-- `ℏ_q = 1 - q⁻¹`, the quantity the mass formula divides by (`qou-6bla`). -/
noncomputable def hbarQ (q : ℝ) : ℝ := QOU.Core.QStep.stepBwd q⁻¹

/-- The mass formula's volume term `Vol / ℏ_q²`. -/
noncomputable def volTerm (V q : ℝ) : ℝ := V / (hbarQ q) ^ 2

/-- **`ℏ_q` vanishes exactly at `q = 1`**, the `E_× = 0` null root. -/
theorem hbarQ_eq_zero_iff (q : ℝ) (_hq : q ≠ 0) : hbarQ q = 0 ↔ q = 1 := by
  unfold hbarQ QOU.Core.QStep.stepBwd
  constructor
  · intro h
    have h1 : q⁻¹ = 1 := by linarith
    exact inv_eq_one.mp h1
  · intro h; subst h; norm_num

end QOU.ParticleInteractions.SilverRatioBetaDecayNull
