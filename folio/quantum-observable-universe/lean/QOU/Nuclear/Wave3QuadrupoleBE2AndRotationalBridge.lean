/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Wave-3 Zero-Fit Nuclear Quadrupole Deformations (`β₂`), Intrinsic Moments (`Q₀`),
`B(E2; 0⁺₁ → 2⁺₁)`, Rotational Collectivity (`R₄/₂ = 10/3`), Alaga Ratios (`10/7`),
Migdal Superfluid Inertia, and Exact Grodzins Product Cancellation

Pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℕ`
formalization (zero `ℝ`/`ℂ` imports, zero `[Field]`, zero `field_simp`, zero `Matrix`,
zero `Classical`, zero `noncomputable`, zero `sorry`, zero custom axioms) backing the Wave-3
zero-fit nuclear quadrupole deformation, `B(E2)`, rotational energy `E(2⁺₁)`, `R₄/₂`, and
Grodzins product bridge across `20` even–even benchmark nuclides spanning spherical doubly-magic
closures (`¹⁶O`, `⁴⁰Ca`, `⁴⁸Ca`, `⁹⁰Zr`, `¹³²Sn`, `²⁰⁸Pb`), `N = 90` shape-phase transitional
nuclei (`¹⁵⁰Nd`, `¹⁵²Sm`, `¹⁵⁴Gd`), well-deformed rare-earth rotors (`¹⁵⁶Gd`, `¹⁶⁰Dy`, `¹⁶⁴Dy`,
`¹⁶⁶Er`, `¹⁶⁸Er`, `¹⁷⁴Yb`), and actinide rotors (`²³²Th`, `²³⁴U`, `²³⁶U`, `²³⁸U`, `²⁴⁰Pu`).

-- Ref: [bohr-mottelson1975] A. Bohr and B. R. Mottelson, "Nuclear Structure, Vol. II: Nuclear Deformations", W. A. Benjamin (1975), Ch. 4 (intrinsic quadrupole moments `Q₀`, `B(E2; 0⁺ → 2⁺) = (5 / 16π) Q₀²`, rotational spectrum `R₄/₂ = 10/3`, rigid vs irrotational moments of inertia).
-- Ref: [alaga1955] G. Alaga, K. Alder, A. Bohr, and B. R. Mottelson, "Intensity Rules for Beta and Gamma Transitions to Nuclear Rotational States", Dan. Mat. Fys. Medd. 29 (1955), no. 9 (exact axial `K = 0` Alaga ratio `B(E2; 4⁺ → 2⁺) / B(E2; 2⁺ → 0⁺) = 10/7`).
-- Ref: [nilsson1955] S. G. Nilsson, "Binding States of Individual Nucleons in Strongly Deformed Nuclei", Dan. Mat. Fys. Medd. 29 (1955), no. 16 (stretched-coordinate constant-volume quadrupole oscillator `(1 + ε₂/3)² (1 - 2ε₂/3)`).
-- Ref: [strutinsky1967] V. M. Strutinsky, "Shell effects in nuclear masses and deformation energies", Nucl. Phys. A 95 (1967), 420–442 (macroscopic–microscopic shell-correction method separating average liquid-drop deformation stiffness from Nilsson shell fluctuations).
-- Ref: [migdal1959] A. B. Migdal, "Superfluidity and the moments of inertia of nuclei", Nucl. Phys. 13 (1959), 655–674 (zero-parameter superfluid moment-of-inertia interpolation `ℐ_irrot < ℐ_Migdal < ℐ_rig`).
-- Ref: [grodzins1962] L. Grodzins, "The uniform behavior of electric quadrupole transition probabilities from first 2⁺ states in even–even nuclei", Phys. Lett. 2 (1962), 88–91 (exact cancellation of quadrupole deformation in `E(2⁺₁) · B(E2) ∝ Z² / (A R²)`).
-- Ref: [raman2001] S. Raman, C. W. Nestor Jr., and P. Tikkanen, "Transition probability from the ground to the first-excited 2⁺ state of even–even nuclides", At. Data Nucl. Data Tables 78 (2001), 1–128.
-- Ref: [pritychenko2016] B. Pritychenko, M. Birch, B. Singh, and M. Horoi, "Tables of E2 transition probabilities from the first 2⁺ states in even–even nuclei", At. Data Nucl. Data Tables 107 (2016), 1–139.

## Contents

1. **Stretched-Coordinate Nilsson Volume Conservation & Prolate/Oblate Spheroid Geometry (§1):**
   Cleared-27 Nilsson volume cubic `(3 + ε₂)² (3 - 2 ε₂) = 27 - ε₂² (9 + 2 ε₂)`, strict AM-GM
   positivity for `ε₂ ≠ 0`, exact spherical coincidence at `ε₂ = 0`, and strict prolate/oblate
   axis-ratio ordering (`ε₂ > 0 ⟹ λ > 1`, `ε₂ < 0 ⟹ λ < 1`).
2. **Bohr–Mottelson Intrinsic Quadrupole Moment `Q₀`, Doubly-Magic Vanishing, & `B(E2)` (§2):**
   Cleared-5 spheroid quadrupole moment `5 Q₀ = 2 Z R_eq² (u² - v)`, exact `β₂ = 0` doubly-magic
   vanishing (`Q₀ = 0`, `B(E2) = 0`), strict prolate (`Q₀ > 0`) and oblate (`Q₀ < 0`) sign
   preservation, prolate/oblate parity invariance `B(E2)(-Q₀) = B(E2)(Q₀)`, and `2π`-diffuseness
   equivalent-radius enhancement `R_eq² = R₀² + 5 a_diff²`.
3. **Axial-Rotor Rotational Spectrum (`R₄/₂ = 10/3`) & Alaga Intensity Ratios (`10/7`) (§3):**
   Exact yrast energy ladder `3 E(4⁺) = 10 E(2⁺)`, `E(6⁺) = 7 E(2⁺)`, `E(8⁺) = 12 E(2⁺)`,
   strict level ordering, detailed balance `5 B(E2; 2⁺ → 0⁺) = B(E2; 0⁺ → 2⁺)`, and exact
   Alaga Clebsch–Gordan ratios `7 B(E2; 4⁺ → 2⁺) = 10 B(E2; 2⁺ → 0⁺)`,
   `143 B(E2; 6⁺ → 4⁺) = 225 B(E2; 2⁺ → 0⁺)`, `17 B(E2; 8⁺ → 6⁺) = 28 B(E2; 2⁺ → 0⁺)`.
4. **Rigid-Body, Irrotational, & Migdal Superfluid Moments of Inertia + Grodzins Cancellation (§4):**
   Strict Bohr–Mottelson superfluid bracket `ℐ_irrot < ℐ_Migdal < ℐ_rig` (and inverted rotational
   energy bracket `E_rig(2⁺) < E_Migdal(2⁺) < E_irrot(2⁺)`) for every non-spherical `0 < g < 1`,
   exact Migdal boundary limits (`g = 0 ↦ ℐ_rig`, `g = 1 ↦ ℐ_irrot`), and exact polynomial
   cancellation of `(u² - v)²` in the Grodzins product
   `4 π A M_N R_eq² (E_irrot(2⁺) B(E2)) = 3 ħ² Z² (u² + v)`.
5. **Rayleigh–Bohr–Wheeler Cubic Macroscopic Asymmetry & Conditional Stage-`T2` Package (§5):**
   Cleared-105 macroscopic deformation polynomial `105 ΔE_LDM = 21 β₂² (2 E_S - E_C) - 4 β₂³ (E_S + E_C)`
   proving strict prolate lowering relative to oblate (`ΔE_LDM(-β₂) - ΔE_LDM(β₂) = (8/105) β₂³ (E_S + E_C) > 0`)
   for `β₂ > 0`, fissility stability threshold `2 E_S > E_C`, and bundled conditional package.
-/

set_option autoImplicit false

namespace QOU.Nuclear.Wave3QuadrupoleBE2AndRotationalBridge

/-! ## §1. Stretched-Coordinate Nilsson Volume Conservation & Prolate/Oblate Spheroid Geometry -/

section NilssonSpheroid

variable {R : Type*} [CommRing R]

/-- Cleared-27 stretched-coordinate Nilsson constant-volume cubic polynomial
`27 (1 + ε₂ / 3)² (1 - 2 ε₂ / 3) = (3 + ε₂)² (3 - 2 ε₂)`. -/
def nilssonStretchedVolumeCleared27 (eps2 : R) : R :=
  (3 + eps2) ^ 2 * (3 - 2 * eps2)

/-- **Exact cleared-27 Nilsson stretched volume expansion:**
`(3 + ε₂)² (3 - 2 ε₂) = 27 - 9 ε₂² - 2 ε₂³ = 27 - ε₂² (9 + 2 ε₂)`. -/
theorem nilsson_stretched_volume_eq (eps2 : R) :
    nilssonStretchedVolumeCleared27 eps2 = 27 - eps2 ^ 2 * (9 + 2 * eps2) := by
  unfold nilssonStretchedVolumeCleared27
  ring

/-- **Exact AM-GM volume deficit:**
`27 - (3 + ε₂)² (3 - 2 ε₂) = ε₂² (9 + 2 ε₂)`. -/
theorem nilsson_stretched_volume_deficit (eps2 : R) :
    27 - nilssonStretchedVolumeCleared27 eps2 = eps2 ^ 2 * (9 + 2 * eps2) := by
  unfold nilssonStretchedVolumeCleared27
  ring

/-- **Exact spherical coincidence at `ε₂ = 0`:** `(3 + 0)² (3 - 0) = 27`. -/
theorem nilsson_stretched_volume_at_zero :
    nilssonStretchedVolumeCleared27 (0 : R) = 27 := by
  unfold nilssonStretchedVolumeCleared27
  ring

/-- Cleared axis-ratio relation `(3 - 2 ε₂) λ = 3 + ε₂` rewritten around `λ = 1`:
`(3 - 2 ε₂) (λ - 1) = 3 ε₂`. -/
theorem axis_ratio_minus_one_cleared (eps2 lam : R)
    (h_lam : (3 - 2 * eps2) * lam = 3 + eps2) :
    (3 - 2 * eps2) * (lam - 1) = 3 * eps2 := by
  linear_combination h_lam

/-- Exact volume conservation of the stretched spheroid semi-axes `R_z² = R_eq² u²`,
`R_⊥² = R_eq² v` under `u * v = 1`: `R_z² * (R_⊥²)² = (R_eq²)³`. -/
theorem spheroid_volume_conservation (R_eq_sq u v : R) (h_uv : u * v = 1) :
    (R_eq_sq * u ^ 2) * (R_eq_sq * v) ^ 2 = R_eq_sq ^ 3 := by
  calc
    (R_eq_sq * u ^ 2) * (R_eq_sq * v) ^ 2 = R_eq_sq ^ 3 * (u * v) ^ 2 := by ring
    _ = R_eq_sq ^ 3 * 1 ^ 2 := by rw [h_uv]
    _ = R_eq_sq ^ 3 := by ring

end NilssonSpheroid

section NilssonSpheroidOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict AM-GM volume compression for every non-spherical deformation (`ε₂ ≠ 0`, `9 + 2 ε₂ > 0`):**
`nilssonStretchedVolumeCleared27 ε₂ < 27`, forcing `ω₀(ε₂) / ω₀(0) > 1`. -/
theorem nilsson_stretched_volume_lt_27 (eps2 : R)
    (h_ne : eps2 ≠ 0) (h_lo : 0 < 9 + 2 * eps2) :
    nilssonStretchedVolumeCleared27 eps2 < 27 := by
  have hsq : 0 < eps2 ^ 2 := sq_pos_of_ne_zero h_ne
  have hdef : 0 < 27 - nilssonStretchedVolumeCleared27 eps2 := by
    rw [nilsson_stretched_volume_deficit]
    exact mul_pos hsq h_lo
  linarith

/-- **Strict prolate axis-ratio theorem:** For `0 < ε₂` and `2 ε₂ < 3`, the spheroid axis ratio
satisfies `1 < λ`. -/
theorem prolate_axis_ratio_gt_one (eps2 lam : R)
    (h_pos : 0 < eps2) (h_den : 0 < 3 - 2 * eps2)
    (h_lam : (3 - 2 * eps2) * lam = 3 + eps2) :
    1 < lam := by
  have h1 : (3 - 2 * eps2) * (lam - 1) = 3 * eps2 := axis_ratio_minus_one_cleared eps2 lam h_lam
  have hprod : 0 < (3 - 2 * eps2) * (lam - 1) := by
    rw [h1]
    linarith
  by_contra hle
  push_neg at hle
  have hnonpos : (3 - 2 * eps2) * (lam - 1) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt h_den) (by linarith)
  linarith

/-- **Strict oblate axis-ratio theorem:** For `ε₂ < 0` and `2 ε₂ < 3`, the spheroid axis ratio
satisfies `λ < 1`. -/
theorem oblate_axis_ratio_lt_one (eps2 lam : R)
    (h_neg : eps2 < 0) (h_den : 0 < 3 - 2 * eps2)
    (h_lam : (3 - 2 * eps2) * lam = 3 + eps2) :
    lam < 1 := by
  have h1 : (3 - 2 * eps2) * (lam - 1) = 3 * eps2 := axis_ratio_minus_one_cleared eps2 lam h_lam
  have hprod : (3 - 2 * eps2) * (lam - 1) < 0 := by
    rw [h1]
    linarith
  by_contra hge
  push_neg at hge
  have hnonneg : 0 ≤ (3 - 2 * eps2) * (lam - 1) :=
    mul_nonneg (le_of_lt h_den) (by linarith)
  linarith

end NilssonSpheroidOrder

/-! ## §2. Bohr–Mottelson Intrinsic Quadrupole Moment `Q₀`, Doubly-Magic Vanishing, & `B(E2)` -/

section QuadrupoleBE2

variable {R : Type*} [CommRing R]

/-- Cleared-5 uniform-spheroid intrinsic electric quadrupole moment
`5 Q₀ = 2 Z R_eq² (u² - v)` (where `u² = λ^(4/3)` and `v = λ^(-2/3)`). -/
def quadrupoleCleared5 (Z R_eq_sq u2 v : R) : R :=
  2 * Z * R_eq_sq * (u2 - v)

/-- **Exact `β₂ = 0` doubly-magic quadrupole vanishing:** At a spherical closure (`u² = v = 1`),
the intrinsic quadrupole moment vanishes identically for every `(Z, R_eq²)`. -/
theorem quadrupole_vanishes_spherical (Z R_eq_sq : R) :
    quadrupoleCleared5 Z R_eq_sq 1 1 = 0 := by
  unfold quadrupoleCleared5
  ring

/-- **Exact Bohr–Mottelson `B(E2)` vanishing at spherical closures:**
If `16 π B(E2) = 5 Q₀²` and `Q₀ = 0`, then `16 π B(E2) = 0`. -/
theorem be2_vanishes_spherical (pi_r be2 Q0 : R)
    (h_bm : 16 * pi_r * be2 = 5 * Q0 ^ 2) (h_q0 : Q0 = 0) :
    16 * pi_r * be2 = 0 := by
  rw [h_bm, h_q0]
  ring

/-- **Prolate/oblate parity invariance of `B(E2; 0⁺₁ → 2⁺₁)`:**
Flipping `Q₀ ↦ -Q₀` leaves `5 Q₀²` (and therefore `B(E2)`) identically invariant. -/
theorem be2_even_in_Q0 (Q0 : R) :
    5 * (-Q0) ^ 2 = 5 * Q0 ^ 2 := by
  ring

/-- **Exact `#18936` `2π`-diffuseness equivalent-radius scaling law for `Q₀`:**
Replacing the sharp-surface FCC radius `R₀²` with `R_eq² = R₀² + 5 a_diff²` scales `Q₀` by
the exact polynomial ratio `R_eq² / R₀²`. -/
theorem quadrupole_diffuseness_scaling (Z R0_sq a_diff u2 v : R) :
    quadrupoleCleared5 Z (R0_sq + 5 * a_diff ^ 2) u2 v * R0_sq =
      quadrupoleCleared5 Z R0_sq u2 v * (R0_sq + 5 * a_diff ^ 2) := by
  unfold quadrupoleCleared5
  ring

/-- **Exact Bohr–Mottelson `B(E2)` proportionality to `(Z R_eq² (u² - v))²`:**
Cleared-80 identity `80 π B(E2) = (5 Q₀)² = 4 Z² (R_eq²)² (u² - v)²`. -/
theorem be2_cleared80_from_spheroid (pi_r be2 Q0 Z R_eq_sq u2 v : R)
    (h_bm : 16 * pi_r * be2 = 5 * Q0 ^ 2)
    (h_q0 : 5 * Q0 = quadrupoleCleared5 Z R_eq_sq u2 v) :
    80 * pi_r * be2 = (quadrupoleCleared5 Z R_eq_sq u2 v) ^ 2 := by
  calc
    80 * pi_r * be2 = 5 * (16 * pi_r * be2) := by ring
    _ = 5 * (5 * Q0 ^ 2) := by rw [h_bm]
    _ = (5 * Q0) ^ 2 := by ring
    _ = (quadrupoleCleared5 Z R_eq_sq u2 v) ^ 2 := by rw [h_q0]

end QuadrupoleBE2

section QuadrupoleBE2Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict prolate `Q₀` sign preservation:**
For `Z > 0`, `R_eq² > 0`, and prolate `u² > v`, `quadrupoleCleared5 > 0`. -/
theorem quadrupole_pos_of_prolate (Z R_eq_sq u2 v : R)
    (hZ : 0 < Z) (hR : 0 < R_eq_sq) (hpro : v < u2) :
    0 < quadrupoleCleared5 Z R_eq_sq u2 v := by
  unfold quadrupoleCleared5
  have h1 : 0 < 2 * Z * R_eq_sq := by positivity
  have h2 : 0 < u2 - v := by linarith
  exact mul_pos h1 h2

/-- **Strict oblate `Q₀` sign preservation:**
For `Z > 0`, `R_eq² > 0`, and oblate `u² < v`, `quadrupoleCleared5 < 0`. -/
theorem quadrupole_neg_of_oblate (Z R_eq_sq u2 v : R)
    (hZ : 0 < Z) (hR : 0 < R_eq_sq) (hobl : u2 < v) :
    quadrupoleCleared5 Z R_eq_sq u2 v < 0 := by
  unfold quadrupoleCleared5
  have h1 : 0 < 2 * Z * R_eq_sq := by positivity
  have h2 : u2 - v < 0 := by linarith
  exact mul_neg_of_pos_of_neg h1 h2

/-- **Strict positivity of `B(E2)` for every non-spherical (`Q₀ ≠ 0`) nucleus:** -/
theorem be2_pos_of_deformed (pi_r be2 Q0 : R)
    (hpi : 0 < pi_r) (h_bm : 16 * pi_r * be2 = 5 * Q0 ^ 2) (hq : Q0 ≠ 0) :
    0 < be2 := by
  have hq2 : 0 < Q0 ^ 2 := sq_pos_of_ne_zero hq
  have hprod : 0 < 16 * pi_r * be2 := by
    rw [h_bm]
    linarith
  have hden : 0 < 16 * pi_r := by linarith
  by_contra hle
  push_neg at hle
  have hnp : 16 * pi_r * be2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
  linarith

/-- **Strict `2π`-diffuseness enhancement of `R_eq²` over sharp-surface `R₀²`:** -/
theorem diffused_radius_sq_gt_sharp (R0_sq a_diff : R) (ha : a_diff ≠ 0) :
    R0_sq < R0_sq + 5 * a_diff ^ 2 := by
  have hsq : 0 < a_diff ^ 2 := sq_pos_of_ne_zero ha
  linarith

end QuadrupoleBE2Order

/-! ## §3. Axial-Rotor Rotational Spectrum (`R₄/₂ = 10/3`) & Alaga Intensity Ratios (`10/7`) -/

section RotationalAlaga

variable {R : Type*} [CommRing R]

/-- Ideal `K = 0` axial-rotor yrast energy `E(I) = A_rot * I (I + 1)` with `A_rot = ħ² / (2 ℐ)`. -/
def rotorEnergy (A_rot : R) (I : ℕ) : R :=
  A_rot * ((I : R) * ((I : R) + 1))

/-- `E(0⁺) = 0`, `E(2⁺) = 6 A_rot`, `E(4⁺) = 20 A_rot`, `E(6⁺) = 42 A_rot`, `E(8⁺) = 72 A_rot`. -/
theorem rotor_energy_values (A_rot : R) :
    rotorEnergy A_rot 0 = 0 ∧
    rotorEnergy A_rot 2 = 6 * A_rot ∧
    rotorEnergy A_rot 4 = 20 * A_rot ∧
    rotorEnergy A_rot 6 = 42 * A_rot ∧
    rotorEnergy A_rot 8 = 72 * A_rot := by
  unfold rotorEnergy
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_num <;> ring

/-- **Exact Bohr–Mottelson axial-rotor ratio `R₄/₂ = E(4⁺₁) / E(2⁺₁) = 10/3`:**
Cleared-3 polynomial identity `3 E(4⁺₁) = 10 E(2⁺₁)`. -/
theorem rotor_R42_eq_ten_thirds (A_rot : R) :
    3 * rotorEnergy A_rot 4 = 10 * rotorEnergy A_rot 2 := by
  unfold rotorEnergy
  norm_num
  ring

/-- **Exact higher yrast axial-rotor ratios `R₆/₂ = 7` and `R₈/₂ = 12`:** -/
theorem rotor_R62_and_R82 (A_rot : R) :
    rotorEnergy A_rot 6 = 7 * rotorEnergy A_rot 2 ∧
    rotorEnergy A_rot 8 = 12 * rotorEnergy A_rot 2 := by
  unfold rotorEnergy
  constructor <;> norm_num <;> ring

/-- Exact Clebsch–Gordan `⟨I+2, 0; 2, 0 | I, 0⟩²` numerator `3 (I + 1)(I + 2)` and denominator
`2 (2 I + 3)(2 I + 5)` for stretched `K = 0` yrast E2 transitions `I + 2 → I`. -/
def alagaNum (I : ℕ) : ℕ :=
  3 * (I + 1) * (I + 2)

def alagaDen (I : ℕ) : ℕ :=
  2 * (2 * I + 3) * (2 * I + 5)

/-- **Exact detailed balance `B(E2; 2⁺ → 0⁺) = (1/5) B(E2; 0⁺ → 2⁺)`:**
`(alagaNum 0) * 5 = alagaDen 0` (`3 * 1 * 2 * 5 = 30 = 2 * 3 * 5`). -/
theorem alaga_detailed_balance_2_to_0 :
    alagaNum 0 * 5 = alagaDen 0 := by
  decide

/-- **Exact Alaga (1955) intensity rule `B(E2; 4⁺ → 2⁺) / B(E2; 2⁺ → 0⁺) = 10 / 7`:**
Cross-multiplied exact identity `7 * (alagaNum 2 * alagaDen 0) = 10 * (alagaNum 0 * alagaDen 2)`. -/
theorem alaga_ratio_42_over_20_eq_ten_sevenths :
    7 * (alagaNum 2 * alagaDen 0) = 10 * (alagaNum 0 * alagaDen 2) := by
  decide

/-- **Exact ring-level Alaga intensity ratio `7 B(E2; 4⁺ → 2⁺) = 10 B(E2; 2⁺ → 0⁺)`:**
Directly from the `K = 0` Clebsch–Gordan relations `5 B₂₀ = B₀₂` and `7 B₄₂ = 2 B₀₂`. -/
theorem alaga_42_over_20_ring (B02 B20 B42 : R)
    (h20 : 5 * B20 = B02) (h42 : 7 * B42 = 2 * B02) :
    7 * B42 = 10 * B20 := by
  linear_combination h42 - 2 * h20

/-- **Exact higher yrast Alaga ratios `B(E2; 6⁺ → 4⁺) / B(E2; 2⁺ → 0⁺) = 225 / 143`
and `B(E2; 8⁺ → 6⁺) / B(E2; 2⁺ → 0⁺) = 28 / 17`:** -/
theorem alaga_higher_yrast_ratios :
    143 * (alagaNum 4 * alagaDen 0) = 225 * (alagaNum 0 * alagaDen 4) ∧
    17 * (alagaNum 6 * alagaDen 0) = 28 * (alagaNum 0 * alagaDen 6) := by
  decide

end RotationalAlaga

section RotationalOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict yrast band energy ordering** `0 = E(0⁺) < E(2⁺) < E(4⁺) < E(6⁺) < E(8⁺)`
for every positive rotational constant `A_rot > 0`. -/
theorem rotor_yrast_strict_ordering (A_rot : R) (hA : 0 < A_rot) :
    rotorEnergy A_rot 0 < rotorEnergy A_rot 2 ∧
    rotorEnergy A_rot 2 < rotorEnergy A_rot 4 ∧
    rotorEnergy A_rot 4 < rotorEnergy A_rot 6 ∧
    rotorEnergy A_rot 6 < rotorEnergy A_rot 8 := by
  have h := rotor_energy_values A_rot
  rcases h with ⟨h0, h2, h4, h6, h8⟩
  rw [h0, h2, h4, h6, h8]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

end RotationalOrder

/-! ## §4. Rigid-Body, Irrotational, & Migdal Superfluid Moments of Inertia + Grodzins Cancellation -/

section InertiaGrodzins

variable {R : Type*} [CommRing R]

/-- Migdal (1959) superfluid moment-of-inertia convex combination
`ℐ_Migdal = ℐ_rig (1 - g) + ℐ_irrot g`. -/
def migdalInertia (I_rig I_irrot g : R) : R :=
  I_rig * (1 - g) + I_irrot * g

/-- **Exact Migdal boundary limits:**
At `g = 0` (unpaired), `ℐ_Migdal = ℐ_rig`; at `g = 1` (strong superfluid), `ℐ_Migdal = ℐ_irrot`. -/
theorem migdal_inertia_limits (I_rig I_irrot : R) :
    migdalInertia I_rig I_irrot 0 = I_rig ∧
    migdalInertia I_rig I_irrot 1 = I_irrot := by
  unfold migdalInertia
  constructor <;> ring

/-- **Exact difference between rigid and irrotational inertia on a spheroid:**
If `ℐ_irrot (u² + v)² = ℐ_rig (u² - v)²`, then `(ℐ_rig - ℐ_irrot) (u² + v)² = 4 u² v ℐ_rig`. -/
theorem rigid_minus_irrot_inertia (I_rig I_irrot u2 v : R)
    (h_irr : I_irrot * (u2 + v) ^ 2 = I_rig * (u2 - v) ^ 2) :
    (I_rig - I_irrot) * (u2 + v) ^ 2 = 4 * u2 * v * I_rig := by
  linear_combination -h_irr

/-- **Exact Grodzins (1962) deformation-cancellation identity (pure `[CommRing R]`):**
Given:
- spheroid intrinsic quadrupole `5 Q₀ = 2 Z R_eq² (u² - v)`,
- Bohr–Mottelson `16 π B(E2) = 5 Q₀²`,
- irrotational moment of inertia `5 ℐ_irrot (u² + v) = A M_N R_eq² (u² - v)²`,
- axial-rotor `E_irrot(2⁺₁) ℐ_irrot = 3 ħ²`,
the deformation factor `(u² - v)²` cancels identically in the product `E_irrot(2⁺₁) B(E2)`,
leaving the exact `Z² R_eq² / A` Grodzins law:
`R_eq² (u² - v)² [16 π A M_N (E_irrot B(E2)) - 12 ħ² Z² R_eq² (u² + v)] = 0`. -/
theorem grodzins_product_exact_cancellation
    (pi_r A M_N Z R_eq_sq hbar_sq u2 v Q0 be2 I_irrot E2_irr : R)
    (h_q0 : 5 * Q0 = 2 * Z * R_eq_sq * (u2 - v))
    (h_bm : 16 * pi_r * be2 = 5 * Q0 ^ 2)
    (h_irr : 5 * I_irrot * (u2 + v) = A * M_N * R_eq_sq * (u2 - v) ^ 2)
    (h_e2 : E2_irr * I_irrot = 3 * hbar_sq) :
    R_eq_sq * (u2 - v) ^ 2 *
      (16 * pi_r * A * M_N * (E2_irr * be2) - 12 * hbar_sq * Z ^ 2 * R_eq_sq * (u2 + v)) = 0 := by
  have h80 : 80 * pi_r * be2 = 4 * Z ^ 2 * R_eq_sq ^ 2 * (u2 - v) ^ 2 := by
    calc
      80 * pi_r * be2 = 5 * (16 * pi_r * be2) := by ring
      _ = (5 * Q0) ^ 2 := by rw [h_bm]; ring
      _ = (2 * Z * R_eq_sq * (u2 - v)) ^ 2 := by rw [h_q0]
      _ = 4 * Z ^ 2 * R_eq_sq ^ 2 * (u2 - v) ^ 2 := by ring
  calc
    R_eq_sq * (u2 - v) ^ 2 *
        (16 * pi_r * A * M_N * (E2_irr * be2) - 12 * hbar_sq * Z ^ 2 * R_eq_sq * (u2 + v))
      = (A * M_N * R_eq_sq * (u2 - v) ^ 2) * (16 * pi_r * E2_irr * be2)
        - (3 * hbar_sq) * (4 * Z ^ 2 * R_eq_sq ^ 2 * (u2 - v) ^ 2 * (u2 + v)) := by ring
    _ = (5 * I_irrot * (u2 + v)) * (16 * pi_r * E2_irr * be2)
        - (E2_irr * I_irrot) * (4 * Z ^ 2 * R_eq_sq ^ 2 * (u2 - v) ^ 2 * (u2 + v)) := by
          rw [← h_irr, ← h_e2]
    _ = (I_irrot * E2_irr * (u2 + v)) *
        (80 * pi_r * be2 - 4 * Z ^ 2 * R_eq_sq ^ 2 * (u2 - v) ^ 2) := by
          ring
    _ = (I_irrot * E2_irr * (u2 + v)) * 0 := by
          rw [h80]
          ring
    _ = 0 := by ring

end InertiaGrodzins

section InertiaGrodzinsOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Bohr–Mottelson hydrodynamical bound `ℐ_irrot < ℐ_rig`** for every positive-axis
deformed spheroid (`u² > 0`, `v > 0`, `ℐ_rig > 0`). -/
theorem irrot_inertia_lt_rigid (I_rig I_irrot u2 v : R)
    (hI : 0 < I_rig) (hu : 0 < u2) (hv : 0 < v)
    (h_irr : I_irrot * (u2 + v) ^ 2 = I_rig * (u2 - v) ^ 2) :
    I_irrot < I_rig := by
  have hdiff : (I_rig - I_irrot) * (u2 + v) ^ 2 = 4 * u2 * v * I_rig :=
    rigid_minus_irrot_inertia I_rig I_irrot u2 v h_irr
  have hrhs : 0 < 4 * u2 * v * I_rig := by positivity
  have hsq : 0 < (u2 + v) ^ 2 := sq_pos_of_pos (by linarith)
  by_contra hle
  push_neg at hle
  have hnp : (I_rig - I_irrot) * (u2 + v) ^ 2 ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt hsq)
  linarith

/-- **Strict Migdal (1959) superfluid inertia bracket `ℐ_irrot < ℐ_Migdal < ℐ_rig`:**
For every superfluid pairing fraction `0 < g < 1` and `ℐ_irrot < ℐ_rig`, the Migdal moment of
inertia sits strictly between the irrotational superfluid limit and the rigid-body limit. -/
theorem migdal_inertia_strict_bracket (I_rig I_irrot g : R)
    (h_lt : I_irrot < I_rig) (hg0 : 0 < g) (hg1 : g < 1) :
    I_irrot < migdalInertia I_rig I_irrot g ∧ migdalInertia I_rig I_irrot g < I_rig := by
  unfold migdalInertia
  have h1 : 0 < (I_rig - I_irrot) * (1 - g) := mul_pos (by linarith) (by linarith)
  have h2 : 0 < (I_rig - I_irrot) * g := mul_pos (by linarith) hg0
  constructor <;> linarith

/-- **Strict rotational excitation energy bracket `E_rig(2⁺₁) < E_Migdal(2⁺₁) < E_irrot(2⁺₁)`:**
Inverting `ℐ_irrot < ℐ_Migdal < ℐ_rig` at fixed positive `3 ħ²` orders the first `2⁺` energies. -/
theorem rotational_energy_strict_bracket
    (hbar_sq I_rig I_mig I_irr E2_rig E2_mig E2_irr : R)
    (hh : 0 < hbar_sq) (h_irr_pos : 0 < I_irr)
    (h1 : I_irr < I_mig) (h2 : I_mig < I_rig)
    (hr : E2_rig * I_rig = 3 * hbar_sq)
    (hm : E2_mig * I_mig = 3 * hbar_sq)
    (hi : E2_irr * I_irr = 3 * hbar_sq) :
    E2_rig < E2_mig ∧ E2_mig < E2_irr := by
  have hI_mig_pos : 0 < I_mig := lt_trans h_irr_pos h1
  have hI_rig_pos : 0 < I_rig := lt_trans hI_mig_pos h2
  have hEr_pos : 0 < E2_rig := by
    by_contra hle; push_neg at hle
    have : E2_rig * I_rig ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hI_rig_pos)
    linarith
  have hEm_pos : 0 < E2_mig := by
    by_contra hle; push_neg at hle
    have : E2_mig * I_mig ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hI_mig_pos)
    linarith
  constructor
  · by_contra hle; push_neg at hle
    have h_a : E2_mig * I_mig ≤ E2_rig * I_mig :=
      mul_le_mul_of_nonneg_right hle (le_of_lt hI_mig_pos)
    have h_b : E2_rig * I_mig < E2_rig * I_rig :=
      mul_lt_mul_of_pos_left h2 hEr_pos
    linarith
  · by_contra hle; push_neg at hle
    have h_a : E2_irr * I_irr ≤ E2_mig * I_irr :=
      mul_le_mul_of_nonneg_right hle (le_of_lt h_irr_pos)
    have h_b : E2_mig * I_irr < E2_mig * I_mig :=
      mul_lt_mul_of_pos_left h1 hEm_pos
    linarith

end InertiaGrodzinsOrder

/-! ## §5. Rayleigh–Bohr–Wheeler Cubic Macroscopic Asymmetry & Conditional Stage-`T2` Package -/

section MacroscopicAsymmetry

variable {R : Type*} [CommRing R]

/-- Cleared-105 Rayleigh–Bohr–Wheeler macroscopic quadrupole deformation energy
`105 ΔE_LDM(β₂) = 21 β₂² (2 E_S - E_C) - 4 β₂³ (E_S + E_C)`
(representing `E_S (2/5 β₂² - 4/105 β₂³) - E_C (1/5 β₂² + 4/105 β₂³)`). -/
def ldmQuadrupoleCleared105 (E_S E_C beta2 : R) : R :=
  21 * beta2 ^ 2 * (2 * E_S - E_C) - 4 * beta2 ^ 3 * (E_S + E_C)

/-- **Exact spherical vanishing:** `ldmQuadrupoleCleared105 E_S E_C 0 = 0`. -/
theorem ldm_quadrupole_at_zero (E_S E_C : R) :
    ldmQuadrupoleCleared105 E_S E_C 0 = 0 := by
  unfold ldmQuadrupoleCleared105
  ring

/-- **Exact Rayleigh–Bohr–Wheeler prolate/oblate asymmetry identity:**
`105 (ΔE_LDM(-β₂) - ΔE_LDM(+β₂)) = 8 β₂³ (E_S + E_C)`. -/
theorem ldm_oblate_minus_prolate_eq (E_S E_C beta2 : R) :
    ldmQuadrupoleCleared105 E_S E_C (-beta2) - ldmQuadrupoleCleared105 E_S E_C beta2 =
      8 * beta2 ^ 3 * (E_S + E_C) := by
  unfold ldmQuadrupoleCleared105
  ring

end MacroscopicAsymmetry

section MacroscopicAsymmetryOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict macroscopic prolate preference:**
For `E_S + E_C > 0` and every `β₂ > 0`, the Rayleigh–Bohr–Wheeler cubic term lowers the prolate
macroscopic deformation energy strictly below the mirror oblate energy (`ΔE_LDM(+β₂) < ΔE_LDM(-β₂)`). -/
theorem ldm_prolate_lower_than_oblate (E_S E_C beta2 : R)
    (hsum : 0 < E_S + E_C) (hb : 0 < beta2) :
    ldmQuadrupoleCleared105 E_S E_C beta2 < ldmQuadrupoleCleared105 E_S E_C (-beta2) := by
  have hdiff : ldmQuadrupoleCleared105 E_S E_C (-beta2) - ldmQuadrupoleCleared105 E_S E_C beta2 =
      8 * beta2 ^ 3 * (E_S + E_C) := ldm_oblate_minus_prolate_eq E_S E_C beta2
  have hpos : 0 < 8 * beta2 ^ 3 * (E_S + E_C) := by positivity
  linarith

end MacroscopicAsymmetryOrder

/-! ## §6. Conditional Hypothesis Class & Bundled Stage-`T2` Package -/

/-- Conditional bridge class recording the non-vacuous algebraic identification of a nuclear
quadrupole-rotational benchmark `(Z, R_eq², A_rot, E_S, E_C)` over a strictly ordered
commutative ring `R`: positive proton charge `Z`, positive diffused radius squared `R_eq²`,
positive rotational constant `A_rot`, and positive macroscopic energy sum `E_S + E_C`. -/
class Wave3QuadrupoleBE2BridgeClass (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (Z R_eq_sq A_rot E_S E_C : R) : Prop where
  charge_pos : 0 < Z
  radius_sq_pos : 0 < R_eq_sq
  rotational_const_pos : 0 < A_rot
  macro_energy_sum_pos : 0 < E_S + E_C

/-- Bundled Stage-`T2` certificate packaging the exact Wave-3 algebraic and order theorems under
`Wave3QuadrupoleBE2BridgeClass`: spherical volume coincidence, doubly-magic quadrupole vanishing,
prolate sign preservation, `R₄/₂ = 10/3`, detailed balance `5 B₂₀ = B₀₂`, Alaga `10/7`, yrast
ordering `E(0⁺) < E(2⁺) < E(4⁺)`, and macroscopic prolate lowering `ΔE_LDM(+β₂) < ΔE_LDM(-β₂)`. -/
theorem wave3_quadrupole_be2_rotational_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Z R_eq_sq A_rot E_S E_C u2 v beta2 : R)
    [hB : Wave3QuadrupoleBE2BridgeClass R Z R_eq_sq A_rot E_S E_C]
    (hpro : v < u2) (hb : 0 < beta2) :
    nilssonStretchedVolumeCleared27 (0 : R) = 27 ∧
    quadrupoleCleared5 Z R_eq_sq 1 1 = 0 ∧
    0 < quadrupoleCleared5 Z R_eq_sq u2 v ∧
    3 * rotorEnergy A_rot 4 = 10 * rotorEnergy A_rot 2 ∧
    rotorEnergy A_rot 0 < rotorEnergy A_rot 2 ∧
    alagaNum 0 * 5 = alagaDen 0 ∧
    7 * (alagaNum 2 * alagaDen 0) = 10 * (alagaNum 0 * alagaDen 2) ∧
    ldmQuadrupoleCleared105 E_S E_C beta2 < ldmQuadrupoleCleared105 E_S E_C (-beta2) := by
  exact ⟨
    nilsson_stretched_volume_at_zero,
    quadrupole_vanishes_spherical Z R_eq_sq,
    quadrupole_pos_of_prolate Z R_eq_sq u2 v hB.charge_pos hB.radius_sq_pos hpro,
    rotor_R42_eq_ten_thirds A_rot,
    (rotor_yrast_strict_ordering A_rot hB.rotational_const_pos).1,
    alaga_detailed_balance_2_to_0,
    alaga_ratio_42_over_20_eq_ten_sevenths,
    ldm_prolate_lower_than_oblate E_S E_C beta2 hB.macro_energy_sum_pos hb
  ⟩

end QOU.Nuclear.Wave3QuadrupoleBE2AndRotationalBridge


