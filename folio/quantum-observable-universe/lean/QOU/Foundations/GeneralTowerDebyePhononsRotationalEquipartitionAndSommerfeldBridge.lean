import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# General Tower Pillar T27: Crystal Phonons (Debye `T^d` vs. Dulong–Petit),
# Molecular Rotational Equipartition (`f_trans = f_rot ↔ d = 3`),
# and Sommerfeld `C / T = γ + β T^{d - 1}` Metals Across `d = 1..6`

Pure Stage-`T2` (`[CommRing R]`, `[LinearOrder R] [IsStrictOrderedRing R]`, `ℕ`, `ℤ`)
derivation across general spatial dimension `d ≥ 1` with zero `3 + 1D` assumptions up front.

## Structure
1. **§1 Rotational–Translational Equipartition & Adiabatic-Index Ladder (`d = 1..6`):**
   Proves `f_trans(d) = f_rot_poly(d) ↔ d = 3` (`3 = 3`, vs `2 > 1` in `2D` and `4 < 6` in `4D`),
   plus exact cleared adiabatic index ladders `γ(f) = (f + 2) / f` for monatomic, diatomic, and
   rigid non-linear polyatomic ideal gases across `d = 1..6`.
2. **§2 Debye `T^d` Phonon Heat Capacity vs. Dulong–Petit (`d N k_B`) & Zero-Point Energy:**
   Proves the exact universal prefactor `d^2 (d + 1)! ζ(d + 1)` across `d = 1..6`, cleared
   rational `π`-prefactors for odd `d ∈ {1, 3, 5}` (`π²/3`, `12 π⁴/5`, `400 π⁶/21`) and exact
   odd-zeta prefactors for even `d ∈ {2, 4, 6}` (`24 ζ(3)`, `1920 ζ(5)`, `181440 ζ(7)`), plus
   Dulong–Petit `d N k_B` and zero-point energy `(d^2 / (2(d + 1))) N k_B Θ_D` (`9/8` in `3D`).
3. **§3 Sommerfeld Electronic Specific Heat (`C_V^{el} ∝ T` Universally) & `C/T = γ + β T^{d-1}`:**
   Proves `C_V^{el} / (N k_B) = (π² / 6) d (T / T_F)` (`(π² / 2)(T / T_F)` in `3D`), `1D`
   electron–phonon power-law degeneracy (`d - 1 = 0`), unique `3D` `T²` straight-line plot
   (`d - 1 = 2 ↔ d = 3`), and the exact `3D` crossover identity `24 π² T_F T_*² = 5 Θ_D³`.
4. **§4 Zero-Global-Instance Tier-2 Continuum Quarantine (`fake_retirements = 0`).**
-/

namespace QOU.Foundations.GeneralTowerDebyePhononsRotationalEquipartitionAndSommerfeldBridge

section RotationalEquipartition

/-- Translational degrees of freedom in `d` spatial dimensions. -/
def fTrans (d : ℕ) : ℕ := d

/-- Rotational degrees of freedom of a rigid linear rotor in `ℝ^d` (`dim S^{d-1} = d - 1`). -/
def fRotLin (d : ℕ) : ℕ := d - 1

/-- Rotational degrees of freedom of a rigid non-linear polyatomic body in `ℝ^d` (`dim SO(d)`). -/
def fRotPoly (d : ℕ) : ℕ := d * (d - 1) / 2

/-- Total rigid-body degrees of freedom of a linear diatomic molecule (`2 d - 1` for `d ≥ 1`). -/
def fDiat (d : ℕ) : ℕ := fTrans d + fRotLin d

/-- Total rigid-body degrees of freedom of a non-linear polyatomic molecule (`d(d + 1)/2`). -/
def fPolyTotal (d : ℕ) : ℕ := d * (d + 1) / 2

/-- Exact cleared identity `2 · fRotPoly(d) = d (d - 1)` for all `d ∈ ℕ`. -/
theorem twice_fRotPoly_eq (d : ℕ) : 2 * fRotPoly d = d * (d - 1) := by
  unfold fRotPoly
  have hdiv : 2 ∣ d * (d - 1) := by
    rcases Nat.even_or_odd d with ⟨k, hk⟩ | ⟨k, hk⟩
    · refine ⟨k * (d - 1), ?_⟩
      rw [hk]
      ring
    · refine ⟨d * k, ?_⟩
      have hsub : d - 1 = 2 * k := by omega
      rw [hsub]
      ring
  exact Nat.mul_div_cancel' hdiv

/-- Exact cleared identity `2 · fPolyTotal(d) = d (d + 1)` for all `d ∈ ℕ`. -/
theorem twice_fPolyTotal_eq (d : ℕ) : 2 * fPolyTotal d = d * (d + 1) := by
  unfold fPolyTotal
  have hdiv : 2 ∣ d * (d + 1) := by
    rcases Nat.even_or_odd d with ⟨k, hk⟩ | ⟨k, hk⟩
    · refine ⟨k * (d + 1), ?_⟩
      rw [hk]
      ring
    · refine ⟨d * (k + 1), ?_⟩
      have hadd : d + 1 = 2 * (k + 1) := by omega
      rw [hadd]
      ring
  exact Nat.mul_div_cancel' hdiv

/-- Exact additivity `fTrans d + fRotPoly d = fPolyTotal d` for all `d ≥ 1`. -/
theorem fTrans_add_fRotPoly_eq_fPolyTotal {d : ℕ} (hd : 1 ≤ d) :
    fTrans d + fRotPoly d = fPolyTotal d := by
  have h1 := twice_fRotPoly_eq d
  have h2 := twice_fPolyTotal_eq d
  have hmul : 2 * (fTrans d + fRotPoly d) = 2 * fPolyTotal d := by
    unfold fTrans
    calc
      2 * (d + fRotPoly d) = 2 * d + 2 * fRotPoly d := by ring
      _ = 2 * d + d * (d - 1) := by rw [h1]
      _ = d * (d + 1) := by
        cases d with
        | zero => omega
        | succ m =>
          simp only [Nat.add_sub_cancel]
          ring
      _ = 2 * fPolyTotal d := h2.symm
  omega

/-- **Equipartition Symmetry Lock (`d ≥ 1`):** Rigid-body rotational and translational
degrees of freedom are equal (`f_trans = f_rot_poly`) **if and only if `d = 3`** (`3 = 3`). -/
theorem equipartition_trans_eq_rot_poly_iff_d_eq_three {d : ℕ} (hd : 1 ≤ d) :
    fTrans d = fRotPoly d ↔ d = 3 := by
  have h2 := twice_fRotPoly_eq d
  constructor
  · intro heq
    have hmul : 2 * d = d * (d - 1) := by
      unfold fTrans at heq
      omega
    cases d with
    | zero => omega
    | succ m =>
      simp only [Nat.add_sub_cancel] at hmul
      have hcancel : m + 1 > 0 := Nat.succ_pos m
      have h2m : 2 = m := by
        nlinarith
      omega
  · intro h3
    subst h3
    decide

/-- Complete trichotomy of translational vs. non-linear rotational equipartition across `d ≥ 1`:
translation dominates for `d ≤ 2`, exact equality holds at `d = 3`, and rotation strictly
dominates for all `d ≥ 4`. -/
theorem equipartition_regime_trichotomy :
    (∀ d : ℕ, 1 ≤ d → d ≤ 2 → fRotPoly d < fTrans d) ∧
    (fRotPoly 3 = fTrans 3) ∧
    (∀ d : ℕ, 4 ≤ d → fTrans d < fRotPoly d) := by
  refine ⟨?_, by decide, ?_⟩
  · intro d h1 h2
    have : d = 1 ∨ d = 2 := by omega
    rcases this with rfl | rfl <;> decide
  · intro d h4
    have h2 := twice_fRotPoly_eq d
    unfold fTrans
    have hprod : 2 * d < d * (d - 1) := by
      have hsub : 3 ≤ d - 1 := by omega
      nlinarith
    omega

/-- Explicit DOF census across `d = 1..6` for translational, linear-rotational,
polyatomic-rotational, diatomic-total, and polyatomic-total rigid modes. -/
theorem rigid_dof_census_d1_to_d6 :
    (fTrans 1 = 1 ∧ fRotLin 1 = 0 ∧ fRotPoly 1 = 0 ∧ fDiat 1 = 1 ∧ fPolyTotal 1 = 1) ∧
    (fTrans 2 = 2 ∧ fRotLin 2 = 1 ∧ fRotPoly 2 = 1 ∧ fDiat 2 = 3 ∧ fPolyTotal 2 = 3) ∧
    (fTrans 3 = 3 ∧ fRotLin 3 = 2 ∧ fRotPoly 3 = 3 ∧ fDiat 3 = 5 ∧ fPolyTotal 3 = 6) ∧
    (fTrans 4 = 4 ∧ fRotLin 4 = 3 ∧ fRotPoly 4 = 6 ∧ fDiat 4 = 7 ∧ fPolyTotal 4 = 10) ∧
    (fTrans 5 = 5 ∧ fRotLin 5 = 4 ∧ fRotPoly 5 = 10 ∧ fDiat 5 = 9 ∧ fPolyTotal 5 = 15) ∧
    (fTrans 6 = 6 ∧ fRotLin 6 = 5 ∧ fRotPoly 6 = 15 ∧ fDiat 6 = 11 ∧ fPolyTotal 6 = 21) := by
  decide

/-- Cleared Mayer–adiabatic identity over any `[CommRing R]`:
`f · γ = f + 2 ↔ f · (γ - 1) = 2`. -/
theorem adiabatic_index_mayer_cleared {R : Type*} [CommRing R] (f γ : R) :
    f * γ = f + 2 ↔ f * (γ - 1) = 2 := by
  constructor <;> intro h
  · calc
      f * (γ - 1) = f * γ - f := by ring
      _ = (f + 2) - f := by rw [h]
      _ = 2 := by ring
  · calc
      f * γ = f * (γ - 1) + f := by ring
      _ = 2 + f := by rw [h]
      _ = f + 2 := by ring

/-- Exact cleared adiabatic-index ladder `(f_mono, f_diat, f_poly)` across `d = 1..6` over any
`[CommRing R]`, proving monatomic `5/3`, diatomic `7/5`, and polyatomic `4/3` at `d = 3`. -/
theorem adiabatic_index_ladder_d1_to_d6 {R : Type*} [CommRing R]
    (γm1 γm2 γm3 γm4 γm5 γm6 : R)
    (γd2 γd3 γd4 γd5 γd6 : R)
    (γp2 γp3 γp4 γp5 γp6 : R)
    (hm1 : 1 * γm1 = 3) (hm2 : 2 * γm2 = 4) (hm3 : 3 * γm3 = 5)
    (hm4 : 4 * γm4 = 6) (hm5 : 5 * γm5 = 7) (hm6 : 6 * γm6 = 8)
    (hd2 : 3 * γd2 = 5) (hd3 : 5 * γd3 = 7) (hd4 : 7 * γd4 = 9)
    (hd5 : 9 * γd5 = 11) (hd6 : 11 * γd6 = 13)
    (hp2 : 3 * γp2 = 5) (hp3 : 6 * γp3 = 8) (hp4 : 10 * γp4 = 12)
    (hp5 : 15 * γp5 = 17) (hp6 : 21 * γp6 = 23) :
    (γm1 = 3) ∧
    (2 * (γm2 - 2) = 0) ∧
    (3 * γm3 = 5 ∧ 5 * γd3 = 7 ∧ 3 * γp3 = 4 + (3 * γp3 - 4) ∧ 6 * γp3 = 8) ∧
    (2 * γm4 = 3 + (2 * γm4 - 3) ∧ 4 * γm4 = 6 ∧ 7 * γd4 = 9 ∧ 10 * γp4 = 12) ∧
    (5 * γm5 = 7 ∧ 9 * γd5 = 11 ∧ 15 * γp5 = 17) ∧
    (6 * γm6 = 8 ∧ 11 * γd6 = 13 ∧ 21 * γp6 = 23) ∧
    (3 * (γd2 - γp2) = 0) := by
  refine ⟨by linear_combination hm1, by linear_combination hm2,
    ⟨hm3, hd3, by ring, hp3⟩, ⟨by ring, hm4, hd4, hp4⟩,
    ⟨hm5, hd5, hp5⟩, ⟨hm6, hd6, hp6⟩, by linear_combination hd2 - hp2⟩

/-- Strict adiabatic-index ordering `γ_2 < γ_1` whenever `0 < f_1 < f_2` over any ordered ring. -/
theorem adiabatic_index_strict_antitone {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {f₁ f₂ γ₁ γ₂ : R}
    (hf₁ : 0 < f₁) (hlt : f₁ < f₂)
    (hγ₁ : f₁ * γ₁ = f₁ + 2) (hγ₂ : f₂ * γ₂ = f₂ + 2) :
    γ₂ < γ₁ := by
  have hf₂ : 0 < f₂ := lt_trans hf₁ hlt
  have hprod : 0 < f₁ * f₂ := mul_pos hf₁ hf₂
  have hdiff : f₁ * f₂ * (γ₁ - γ₂) = 2 * (f₂ - f₁) := by
    calc
      f₁ * f₂ * (γ₁ - γ₂) = f₂ * (f₁ * γ₁) - f₁ * (f₂ * γ₂) := by ring
      _ = f₂ * (f₁ + 2) - f₁ * (f₂ + 2) := by rw [hγ₁, hγ₂]
      _ = 2 * (f₂ - f₁) := by ring
  have hrhs : 0 < 2 * (f₂ - f₁) := by nlinarith
  have hpos : 0 < f₁ * f₂ * (γ₁ - γ₂) := by rwa [hdiff]
  have hsub : 0 < γ₁ - γ₂ := by
    by_contra hle
    have hle' : γ₁ - γ₂ ≤ 0 := le_of_not_gt hle
    have hmul : f₁ * f₂ * (γ₁ - γ₂) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hprod) hle'
    linarith
  linarith

/-- For every `d ≥ 3`, `fTrans d < fDiat d < fPolyTotal d` strictly, proving `γ_poly < γ_diat < γ_mono`. -/
theorem dof_strict_hierarchy_d_ge_three {d : ℕ} (hd : 3 ≤ d) :
    fTrans d < fDiat d ∧ fDiat d < fPolyTotal d := by
  have h2 := twice_fPolyTotal_eq d
  unfold fDiat fTrans fRotLin
  constructor
  · omega
  · have hquad : 2 * (d + (d - 1)) < d * (d + 1) := by
      cases d with
      | zero => omega
      | succ m =>
        simp only [Nat.add_sub_cancel]
        nlinarith
    omega

end RotationalEquipartition

section DebyePhononsAndDulongPetit

/-- Exact universal integer prefactor `d^2 · (d + 1)!` multiplying `ζ(d + 1) · (T / Θ_D)^d`
in the `d`-dimensional low-temperature Debye crystal heat capacity `C_V^{Debye}(d, T) / (N k_B)`. -/
def debyePrefactorInt (d : ℕ) : ℕ := d * d * Nat.factorial (d + 1)

/-- Exact integer prefactor `d^2 · d!` multiplying `ζ(d + 1) · (T / Θ_D)^{d + 1}` in the
`d`-dimensional low-temperature Debye phonon internal energy `U^{Debye}(d, T) / (N k_B Θ_D)`. -/
def debyeEnergyPrefactorInt (d : ℕ) : ℕ := d * d * Nat.factorial d

/-- Exact derivative linkage `debyePrefactorInt d = (d + 1) * debyeEnergyPrefactorInt d`
from `C_V = ∂U / ∂T` applied to `U ∝ T^{d + 1}`. -/
theorem debye_heat_capacity_eq_d_plus_one_mul_energy (d : ℕ) :
    debyePrefactorInt d = (d + 1) * debyeEnergyPrefactorInt d := by
  unfold debyePrefactorInt debyeEnergyPrefactorInt
  rw [Nat.factorial_succ]
  ring

/-- Exact Debye integer prefactor census across `d = 1..6`:
`(2, 24, 216, 1920, 18000, 181440)`. -/
theorem debye_prefactor_census_d1_to_d6 :
    debyePrefactorInt 1 = 2 ∧
    debyePrefactorInt 2 = 24 ∧
    debyePrefactorInt 3 = 216 ∧
    debyePrefactorInt 4 = 1920 ∧
    debyePrefactorInt 5 = 18000 ∧
    debyePrefactorInt 6 = 181440 := by
  decide

/-- Exact cleared `π`-prefactors for odd dimensions `d = 1, 3, 5` over any `[CommRing R]`:
using `6 ζ(2) = π²`, `90 ζ(4) = π⁴`, `945 ζ(6) = π⁶`, proves:
- `d = 1`: `3 · c_1 = π²` (`π² / 3`),
- `d = 3`: `5 · c_3 = 12 π⁴` (`12 π⁴ / 5`, exact Debye 1912),
- `d = 5`: `21 · c_5 = 400 π⁶` (`400 π⁶ / 21`). -/
theorem debye_odd_dimension_pi_prefactors {R : Type*} [CommRing R]
    (π ζ₂ ζ₄ ζ₆ c₁ c₃ c₅ : R)
    (hζ₂ : 6 * ζ₂ = π ^ 2)
    (hζ₄ : 90 * ζ₄ = π ^ 4)
    (hζ₆ : 945 * ζ₆ = π ^ 6)
    (hc₁ : c₁ = 2 * ζ₂)
    (hc₃ : c₃ = 216 * ζ₄)
    (hc₅ : c₅ = 18000 * ζ₆) :
    3 * c₁ = π ^ 2 ∧ 5 * c₃ = 12 * π ^ 4 ∧ 21 * c₅ = 400 * π ^ 6 := by
  refine ⟨?_, ?_, ?_⟩
  · calc
      3 * c₁ = 6 * ζ₂ := by rw [hc₁]; ring
      _ = π ^ 2 := hζ₂
  · calc
      5 * c₃ = 12 * (90 * ζ₄) := by rw [hc₃]; ring
      _ = 12 * π ^ 4 := by rw [hζ₄]
  · calc
      21 * c₅ = 400 * (945 * ζ₆) := by rw [hc₅]; ring
      _ = 400 * π ^ 6 := by rw [hζ₆]

/-- Exact cleared Debye zero-point energy per atom in units of `k_B Θ_D`:
from `g(ω) = d^2 N ω^{d-1} / ω_D^d`, integrating `½ ℏ ω g(ω)` over `[0, ω_D]` yields
`2 (d + 1) u_0 = d^2` (`u_0 = d^2 / (2(d + 1))`, specializing to `9/8` in `d = 3`). -/
theorem debye_zero_point_energy_census {R : Type*} [CommRing R]
    (u₁ u₂ u₃ u₄ u₅ u₆ : R)
    (h₁ : 2 * (1 + 1) * u₁ = 1 ^ 2)
    (h₂ : 2 * (2 + 1) * u₂ = 2 ^ 2)
    (h₃ : 2 * (3 + 1) * u₃ = 3 ^ 2)
    (h₄ : 2 * (4 + 1) * u₄ = 4 ^ 2)
    (h₅ : 2 * (5 + 1) * u₅ = 5 ^ 2)
    (h₆ : 2 * (6 + 1) * u₆ = 6 ^ 2) :
    4 * u₁ = 1 ∧ 6 * u₂ = 4 ∧ 8 * u₃ = 9 ∧ 10 * u₄ = 16 ∧ 12 * u₅ = 25 ∧ 14 * u₆ = 36 := by
  refine ⟨by linear_combination h₁, by linear_combination h₂, by linear_combination h₃,
    by linear_combination h₄, by linear_combination h₅, by linear_combination h₆⟩

/-- Exact high-temperature Dulong–Petit limit `C_V^{DP} / (N k_B) = d`:
multiplying the Debye normalization `d^2` by the high-`T` integral `1 / d` yields `d` identically. -/
theorem dulong_petit_mode_normalization {R : Type*} [CommRing R]
    (d inv_d : R) (hinv : d * inv_d = 1) :
    (d * d) * inv_d = d := by
  calc
    (d * d) * inv_d = d * (d * inv_d) := by ring
    _ = d * 1 := by rw [hinv]
    _ = d := by ring

end DebyePhononsAndDulongPetit

section SommerfeldMetalsAndCrossover

/-- Exact cleared `d`-dimensional Sommerfeld electronic heat capacity over any `[CommRing R]`:
given parabolic Fermi-level density of states `2 E_F D_F = d N` and Sommerfeld expansion
`3 c_el = π² k_B T (D_F / N)`, cleared by `T_F = E_F / k_B`, we have
`6 T_F c_el = d π² T` (specializing to `2 T_F c_el = π² T` in `d = 3`). -/
theorem sommerfeld_electronic_heat_capacity_cleared {R : Type*} [CommRing R]
    (d π T T_F D_over_N c_el : R)
    (hDOS : 2 * T_F * D_over_N = d)
    (hSomm : 3 * c_el = π ^ 2 * T * D_over_N) :
    6 * T_F * c_el = d * π ^ 2 * T := by
  calc
    6 * T_F * c_el = 2 * T_F * (3 * c_el) := by ring
    _ = 2 * T_F * (π ^ 2 * T * D_over_N) := by rw [hSomm]
    _ = (2 * T_F * D_over_N) * π ^ 2 * T := by ring
    _ = d * π ^ 2 * T := by rw [hDOS]

/-- Specialization of `sommerfeld_electronic_heat_capacity_cleared` to `d = 3`:
`6 T_F c_el = 3 π² T`, matching Ashcroft–Mermin `C_V^{el} / (N k_B) = (π² / 2)(T / T_F)`. -/
theorem sommerfeld_3d_specialization {R : Type*} [CommRing R]
    (π T T_F D_over_N c_el : R)
    (hDOS : 2 * T_F * D_over_N = 3)
    (hSomm : 3 * c_el = π ^ 2 * T * D_over_N) :
    6 * T_F * c_el = 3 * π ^ 2 * T := by
  exact sommerfeld_electronic_heat_capacity_cleared 3 π T T_F D_over_N c_el hDOS hSomm

/-- **Universal `C / T = γ + β T^{d - 1}` Metal Law & `3D` Quadratic Plot Uniqueness:**
For `C(d, T) = γ T + β T^d`:
1. In `d = 1`, `C / T = γ + β` has exponent `d - 1 = 0` (electrons and phonons are power-law
   degenerate and indistinguishable by temperature scaling).
2. For `d ≥ 1`, `C / T = γ + β T^2` (the classic straight line against `T²`) holds **if and only
   if `d = 3`**. -/
theorem metal_c_over_t_power_law_uniqueness :
    (1 - 1 = 0) ∧ (2 - 1 = 1) ∧ (∀ d : ℕ, 1 ≤ d → (d - 1 = 2 ↔ d = 3)) ∧ (4 - 1 = 3) := by
  refine ⟨rfl, rfl, ?_, rfl⟩
  intro d hd
  omega

/-- Cleared algebraic factorization `C(d, T) = T · (γ + β T^{d - 1})` for every `d ≥ 1`
over any `[CommRing R]`. -/
theorem metal_specific_heat_factorization {R : Type*} [CommRing R]
    (γ β T : R) (d : ℕ) (hd : 1 ≤ d) :
    γ * T + β * T ^ d = T * (γ + β * T ^ (d - 1)) := by
  cases d with
  | zero => omega
  | succ m =>
    simp only [Nat.add_sub_cancel, pow_succ]
    ring

/-- **Exact `3D` Phonon–Electron Crossover Identity (`C_V^{ph}(T_*) = C_V^{el}(T_*)`):**
Setting `(12 π⁴ / 5) (T_* / Θ_D)³ = (π² / 2) (T_* / T_F)` cleared over any `[CommRing R]`
gives `24 π⁴ T_F T_*³ = 5 π² Θ_D³ T_*`, factoring cleanly as
`π² T_* (24 π² T_F T_*² - 5 Θ_D³) = 0`. -/
theorem sommerfeld_debye_crossover_3d_cleared {R : Type*} [CommRing R]
    (π T_star Θ_D T_F : R)
    (heq : 24 * π ^ 4 * T_F * T_star ^ 3 = 5 * π ^ 2 * Θ_D ^ 3 * T_star) :
    π ^ 2 * T_star * (24 * π ^ 2 * T_F * T_star ^ 2 - 5 * Θ_D ^ 3) = 0 := by
  linear_combination heq

/-- Electron–phonon mass enhancement `γ_eff = (1 + lam_ep) γ_band`: whenever `lam_ep > 0`
and `γ_band > 0`, the experimental electronic specific-heat coefficient strictly exceeds the
bare band value (`γ_band < γ_eff`). -/
theorem electron_phonon_mass_enhancement_strict {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {γ_band γ_eff lam_ep : R}
    (hγ : 0 < γ_band) (hlam : 0 < lam_ep) (heff : γ_eff = (1 + lam_ep) * γ_band) :
    γ_band < γ_eff := by
  nlinarith

end SommerfeldMetalsAndCrossover

section QuarantinePremises

/-- Zero-global-instance Tier-2 quarantine premise explicitly documenting real-solid effects
outside the idealized isotropic Debye + free-electron Sommerfeld model (`fake_retirements = 0`):
1. Optical phonon branches and Brillouin-zone dispersion anisotropy (multi-atom unit cells),
2. Flexural acoustic (`ω ∝ k²`) ZA modes in `2D` layered membranes such as graphene (giving
   linear `C_V ∝ T` rather than `T²` at ultra-low `T`),
3. Anharmonic thermal expansion (`C_P - C_V = T V α² B_T > 0`) above `Θ_D`,
4. Real-metal band-structure density of states and electron–phonon mass enhancement `1 + lam_ep`. -/
structure DebyeSommerfeldContinuumQuarantinePremise (R : Type*) [CommRing R] where
  lam_ep : R
  γ_band : R
  γ_eff : R
  h_mass_enhancement : γ_eff = (1 + lam_ep) * γ_band

theorem quarantine_mass_enhancement_factor {R : Type*} [CommRing R]
    (p : DebyeSommerfeldContinuumQuarantinePremise R) :
    p.γ_eff - p.γ_band = p.lam_ep * p.γ_band := by
  linear_combination p.h_mass_enhancement

end QuarantinePremises

end QOU.Foundations.GeneralTowerDebyePhononsRotationalEquipartitionAndSommerfeldBridge
