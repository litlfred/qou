/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Wave-23 Vacuum Energy & Dispersion Bridge: Precision Casimir Force (`-π²ℏc/(240 d⁴)`), Exact `ζ(-3) = 1/120` / `B_4 = -1/30` Regularization, Finite-`T` Lifshitz Crossover, & Casimir–Polder `1/R⁷` Retarded Potential

Pure Stage-T2 algebraic formalization over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, `0 Matrix`, `0 [Field]`, `0 Classical`, `0 ℝ`/`ℂ`/`ℚ`, `0` custom axioms, `0`
transcendental-boundary tokens) uniting QOU's zero-fit QED vacuum & SI 2019 metrology stack
(`#18950` Form C `1/α`, `#18978` `ℏc, a_0`, `#19045` Euler–Heisenberg QED vacuum) across 4 sections:

1. **Section 1 — Euler–Maclaurin `B_4 = -1/30 ⇒ ζ(-3) = 1/120` & Exact EM `2`-Polarization Casimir Law:**
   * `euler_maclaurin_b4_zeta_neg3_and_casimir_denominators`: proves exact cleared identities
     `30 B_4 = -1 ∧ 4 ζ(-3) = -B_4 → 120 ζ(-3) = 1` and exact denominator factorizations
     `720 = 6 * 120`, `240 = 2 * 120`, `1440 = 2 * 720`, `480 = 2 * 240`.
   * `casimir_em_doubling_and_energy_pressure_relation`: proves `d P_EM = 3 E_EM`, exact EM
     2-polarization doubling `P_EM = 2 P_sc < P_sc < 0`, and exact `16×` inverse-quartic
     suppression under doubling plate separation (`16 P_EM(2 d) = P_EM(d)`).

2. **Section 2 — Boyer (1974) Repulsive `7/8` Mixed-BC Ratio & PFA Sphere–Plate Relation:**
   * `boyer_repulsive_seven_eighths_ratio`: proves `8 P_Boyer = -7 P_Cas` and strict repulsion
     `P_Cas < 0 < P_Boyer < -P_Cas` from the half-integer Hurwitz shift `-(1 - 2⁻³) = -7/8`.
   * `casimir_pfa_sphere_plate_relation`: proves exact Proximity Force Approximation identities
     `F_PFA = 2 π R E_Cas`, `3 F_PFA = 2 π R d P_Cas`, and `3 A F_PFA = 2 π R d F_par`.

3. **Section 3 — Finite-Temperature Thermal Enhancement (`1 + (1/3)(ξ/π)⁴`) & Classical `ζ(3)` Limit:**
   * `casimir_thermal_low_T_enhancement_and_classical_limit`: proves the exact Brown–Maclay (1969)
     low-`T` Stefan–Boltzmann cavity-subtraction identity `3 π⁴ P_lowT = (3 π⁴ + ξ⁴) P_0`
     (with `ξ ℏc = 2 π d k_B T`), certifying strict finite-`T` attraction enhancement `P_lowT < P_0 < 0`,
     and strict attraction of the classical `ζ(3)` high-`T` asymptote `4 π d³ P_cl = -ζ(3) k_B T < 0`.

4. **Section 4 — Casimir–Polder `1/R⁷` Retarded Potential, Feinberg–Sucher `7/(4π)` Repulsive Cross Term & Hydrogen `2 α_H = 9 a_0³`:**
   * `casimir_polder_retarded_and_hydrogen_polarizability`: proves `V_EE < 0 < V_EM` (`-23/(4π)`
     electric-electric vs. `+7/(4π)` magnetic-electric), and exact substitution of the hydrogen
     static dipole polarizability `2 α_H = 9 a_0³` yielding `16 π R⁷ V_HH = -1863 ℏc a_0⁶`
     (`23 * 9² = 1863`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.CasimirForceZetaRegularizationAndPolderBridge

/-- Left cancellation of a strictly positive factor over any strictly ordered commutative ring. -/
private theorem pos_mul_cancel_left {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {a x y : R} (ha : 0 < a) (h : a * x = a * y) : x = y := by
  rcases lt_trichotomy x y with hlt | heq | hgt
  · exfalso; linarith [mul_lt_mul_of_pos_left hlt ha]
  · exact heq
  · exfalso; linarith [mul_lt_mul_of_pos_left hgt ha]

/-! ## Section 1: Euler–Maclaurin `B_4 = -1/30 ⇒ ζ(-3) = 1/120` & Exact EM Casimir Law -/

section Section1_ZetaRegularizationAndEMCasimir

/-- **Exact Euler–Maclaurin `B_4 = -1/30 ⇒ ζ(-3) = 1/120` & Casimir Denominator Identities:**
Over any `[CommRing R]`, `30 B_4 = -1` and `4 ζ(-3) = -B_4` force `120 ζ(-3) = 1`, together with
the exact Casimir energy/pressure denominator factorizations (`720 = 6 * 120`, `240 = 2 * 120`,
`1440 = 2 * 720`, `480 = 2 * 240`, `960 = 8 * 120`). -/
theorem euler_maclaurin_b4_zeta_neg3_and_casimir_denominators {R : Type*} [CommRing R]
    (B4 ζm3 : R) (hB4 : 30 * B4 = -1) (hζ : 4 * ζm3 = -B4) :
    120 * ζm3 = 1 ∧
    ((720 : R) = 6 * 120 ∧ (240 : R) = 2 * 120 ∧ (1440 : R) = 2 * 720 ∧
      (480 : R) = 2 * 240 ∧ (960 : R) = 8 * 120) := by
  refine ⟨by linear_combination 30 * hζ - hB4, by norm_num⟩

/-- Cleared EM (2-polarization) Casimir energy density `720 d³ E_EM = -π² ℏc`. -/
def IsCasimirEnergyEM {R : Type*} [CommRing R] (piVal hbarc d E_EM : R) : Prop :=
  720 * d ^ 3 * E_EM = -(piVal ^ 2 * hbarc)

/-- Cleared EM (2-polarization) Casimir pressure `240 d⁴ P_EM = -π² ℏc`. -/
def IsCasimirPressureEM {R : Type*} [CommRing R] (piVal hbarc d P_EM : R) : Prop :=
  240 * d ^ 4 * P_EM = -(piVal ^ 2 * hbarc)

/-- Cleared scalar (1-polarization) Casimir pressure `480 d⁴ P_sc = -π² ℏc`. -/
def IsCasimirPressureScalar {R : Type*} [CommRing R] (piVal hbarc d P_sc : R) : Prop :=
  480 * d ^ 4 * P_sc = -(piVal ^ 2 * hbarc)

/-- **Exact EM `2`-Polarization Doubling, Thermodynamic Relation `d P = 3 E`, & `16×` Doubling Suppression:**
For positive `π, ℏc, d`:
1. Exact thermodynamic energy–pressure relation: `d P_EM = 3 E_EM`.
2. Exact 2-polarization doubling over scalar: `P_EM = 2 P_sc` and `P_EM < P_sc < 0`.
3. Exact inverse-quartic doubling law: if `P_2d` is the EM Casimir pressure at separation `2 d`,
   then `16 P_2d = P_EM` (doubling separation reduces Casimir pressure by exact factor `16`). -/
theorem casimir_em_doubling_and_energy_pressure_relation {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {piVal hbarc d E_EM P_EM P_sc P_2d : R}
    (hpi : 0 < piVal) (hhc : 0 < hbarc) (hd : 0 < d)
    (hE : IsCasimirEnergyEM piVal hbarc d E_EM)
    (hP : IsCasimirPressureEM piVal hbarc d P_EM)
    (hS : IsCasimirPressureScalar piVal hbarc d P_sc)
    (h2d : IsCasimirPressureEM piVal hbarc (2 * d) P_2d) :
    d * P_EM = 3 * E_EM ∧
    P_EM = 2 * P_sc ∧
    (P_EM < P_sc ∧ P_sc < 0) ∧
    16 * P_2d = P_EM := by
  unfold IsCasimirEnergyEM at hE
  unfold IsCasimirPressureEM at hP h2d
  unfold IsCasimirPressureScalar at hS
  have h240d3 : 0 < 240 * d ^ 3 := by positivity
  have h240d4 : 0 < 240 * d ^ 4 := by positivity
  have h480d4 : 0 < 480 * d ^ 4 := by positivity
  have hEP_cleared : (240 * d ^ 3) * (d * P_EM) = (240 * d ^ 3) * (3 * E_EM) := by
    linear_combination hP - hE
  have hEP : d * P_EM = 3 * E_EM := pos_mul_cancel_left h240d3 hEP_cleared
  have hPS_cleared : (240 * d ^ 4) * P_EM = (240 * d ^ 4) * (2 * P_sc) := by
    linear_combination hP - hS
  have hPS : P_EM = 2 * P_sc := pos_mul_cancel_left h240d4 hPS_cleared
  have hPsc_neg : P_sc < 0 := by
    rcases lt_or_ge P_sc 0 with h | h
    · exact h
    · exfalso
      have h1 : 0 ≤ 480 * d ^ 4 * P_sc := mul_nonneg (le_of_lt h480d4) h
      have h2 : 0 < piVal ^ 2 * hbarc := by positivity
      linarith
  have h16_cleared : (240 * d ^ 4) * (16 * P_2d) = (240 * d ^ 4) * P_EM := by
    linear_combination h2d - hP
  have h16 : 16 * P_2d = P_EM := pos_mul_cancel_left h240d4 h16_cleared
  exact ⟨hEP, hPS, ⟨by linarith, hPsc_neg⟩, h16⟩

end Section1_ZetaRegularizationAndEMCasimir

/-! ## Section 2: Boyer (1974) Repulsive `7/8` Mixed-BC Ratio & PFA Sphere–Plate Relation -/

section Section2_BoyerRepulsionAndPFA

/-- Cleared Boyer (1974) mixed-BC (Dirichlet–Neumann / perfectly conducting–infinitely permeable)
Casimir pressure `1920 d⁴ P_Boyer = 7 π² ℏc` (from `ζ(-3, 1/2) = -(1 - 2⁻³) ζ(-3) = -7/960`). -/
def IsBoyerPressure {R : Type*} [CommRing R] (piVal hbarc d P_Boyer : R) : Prop :=
  1920 * d ^ 4 * P_Boyer = 7 * piVal ^ 2 * hbarc

/-- Cleared Proximity Force Approximation (PFA) sphere-plate Casimir force
`360 d³ F_PFA = -(π³ ℏc R)`. -/
def IsPFASpherePlateForce {R : Type*} [CommRing R] (piVal hbarc R_sph d F_PFA : R) : Prop :=
  360 * d ^ 3 * F_PFA = -(piVal ^ 3 * hbarc * R_sph)

/-- **Exact Boyer (1974) Repulsive `7/8` Ratio:**
Mixed Dirichlet–Neumann plates obey `8 P_Boyer = -7 P_Cas` and strictly repel
(`P_Cas < 0 < P_Boyer < -P_Cas`), with exact `7/8 = 87.5%` of the attractive magnitude. -/
theorem boyer_repulsive_seven_eighths_ratio {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {piVal hbarc d P_Cas P_Boyer : R}
    (hpi : 0 < piVal) (hhc : 0 < hbarc) (hd : 0 < d)
    (hC : IsCasimirPressureEM piVal hbarc d P_Cas)
    (hB : IsBoyerPressure piVal hbarc d P_Boyer) :
    8 * P_Boyer = -(7 * P_Cas) ∧
    (P_Cas < 0 ∧ 0 < P_Boyer ∧ P_Boyer < -P_Cas) := by
  unfold IsCasimirPressureEM at hC
  unfold IsBoyerPressure at hB
  have h240d4 : 0 < 240 * d ^ 4 := by positivity
  have hrat_cleared : (240 * d ^ 4) * (8 * P_Boyer) = (240 * d ^ 4) * (-(7 * P_Cas)) := by
    linear_combination hB + 7 * hC
  have hrat : 8 * P_Boyer = -(7 * P_Cas) := pos_mul_cancel_left h240d4 hrat_cleared
  have hC_neg : P_Cas < 0 := by
    rcases lt_or_ge P_Cas 0 with h | h
    · exact h
    · exfalso
      have h1 : 0 ≤ 240 * d ^ 4 * P_Cas := mul_nonneg (le_of_lt h240d4) h
      have h2 : 0 < piVal ^ 2 * hbarc := by positivity
      linarith
  exact ⟨hrat, ⟨hC_neg, by linarith, by linarith⟩⟩

/-- **Exact Proximity Force Approximation (PFA) Sphere–Plate vs. Parallel-Plate Relation:**
For positive `π, ℏc, R_sph, d`:
1. `F_PFA = 2 π R_sph E_Cas` (Blocki–Derjaguin PFA theorem).
2. `3 F_PFA = 2 π R_sph d P_Cas` (exact sphere-plate to parallel-plate pressure ratio).
3. With parallel-plate force `F_par = A P_Cas`: `3 A F_PFA = 2 π R_sph d F_par`.
4. Strict attraction: `F_PFA < 0`. -/
theorem casimir_pfa_sphere_plate_relation {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {piVal hbarc R_sph d A E_Cas P_Cas F_PFA F_par : R}
    (hpi : 0 < piVal) (hhc : 0 < hbarc) (hR : 0 < R_sph) (hd : 0 < d)
    (hE : IsCasimirEnergyEM piVal hbarc d E_Cas)
    (hP : IsCasimirPressureEM piVal hbarc d P_Cas)
    (hF : IsPFASpherePlateForce piVal hbarc R_sph d F_PFA)
    (hpar : F_par = A * P_Cas) :
    F_PFA = 2 * piVal * R_sph * E_Cas ∧
    3 * F_PFA = 2 * piVal * R_sph * d * P_Cas ∧
    3 * A * F_PFA = 2 * piVal * R_sph * d * F_par ∧
    F_PFA < 0 := by
  unfold IsCasimirEnergyEM at hE
  unfold IsCasimirPressureEM at hP
  unfold IsPFASpherePlateForce at hF
  have h360d3 : 0 < 360 * d ^ 3 := by positivity
  have hFE_cleared : (360 * d ^ 3) * F_PFA = (360 * d ^ 3) * (2 * piVal * R_sph * E_Cas) := by
    linear_combination hF - piVal * R_sph * hE
  have hFE : F_PFA = 2 * piVal * R_sph * E_Cas := pos_mul_cancel_left h360d3 hFE_cleared
  have hFP_cleared : (120 * d ^ 3) * (3 * F_PFA) =
      (120 * d ^ 3) * (2 * piVal * R_sph * d * P_Cas) := by
    linear_combination hF - piVal * R_sph * hP
  have hFP : 3 * F_PFA = 2 * piVal * R_sph * d * P_Cas :=
    pos_mul_cancel_left (by positivity : 0 < 120 * d ^ 3) hFP_cleared
  have hFA : 3 * A * F_PFA = 2 * piVal * R_sph * d * F_par := by
    linear_combination A * hFP - 2 * piVal * R_sph * d * hpar
  have hF_neg : F_PFA < 0 := by
    rcases lt_or_ge F_PFA 0 with h | h
    · exact h
    · exfalso
      have h1 : 0 ≤ 360 * d ^ 3 * F_PFA := mul_nonneg (le_of_lt h360d3) h
      have h2 : 0 < piVal ^ 3 * hbarc * R_sph := by positivity
      linarith
  exact ⟨hFE, hFP, hFA, hF_neg⟩

end Section2_BoyerRepulsionAndPFA

/-! ## Section 3: Finite-Temperature Thermal Enhancement & Classical `ζ(3)` Limit -/

section Section3_FiniteTemperatureLifshitz

/-- **Exact Brown–Maclay (1969) Low-`T` Stefan–Boltzmann Cavity Enhancement & Classical `ζ(3)` Limit:**
1. With `ξ ℏc = 2 π d k_B T`, `240 d⁴ P_0 = -π² ℏc`, and Stefan–Boltzmann pressure
   `45 (ℏc)³ P_SB = π² (k_B T)⁴`, the low-`T` ideal-metal Casimir pressure `P_lowT = P_0 - P_SB`
   obeys the exact dimensionless identity `3 π⁴ P_lowT = (3 π⁴ + ξ⁴) P_0` and strict thermal
   enhancement `P_lowT < P_0 < 0` for `0 < k_B T`.
2. In the high-`T` classical limit `4 π d³ P_cl = -ζ(3) k_B T`, `P_cl < 0` strictly for
   `0 < ζ(3), k_B T, π, d`. -/
theorem casimir_thermal_low_T_enhancement_and_classical_limit {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] {piVal hbarc d kBT xi ζ3 P_0 P_SB P_lowT P_cl : R}
    (hpi : 0 < piVal) (hhc : 0 < hbarc) (hd : 0 < d) (hkT : 0 < kBT) (hζ3 : 0 < ζ3)
    (hxi : xi * hbarc = 2 * piVal * d * kBT)
    (hP0 : IsCasimirPressureEM piVal hbarc d P_0)
    (hSB : 45 * hbarc ^ 3 * P_SB = piVal ^ 2 * kBT ^ 4)
    (hlow : P_lowT = P_0 - P_SB)
    (hcl : 4 * piVal * d ^ 3 * P_cl = -(ζ3 * kBT)) :
    3 * piVal ^ 4 * P_lowT = (3 * piVal ^ 4 + xi ^ 4) * P_0 ∧
    (P_lowT < P_0 ∧ P_0 < 0) ∧
    P_cl < 0 := by
  unfold IsCasimirPressureEM at hP0
  have h240d4 : 0 < 240 * d ^ 4 := by positivity
  have h45hc3 : 0 < 45 * hbarc ^ 3 := by positivity
  have hxi4 : xi ^ 4 * hbarc ^ 4 = 16 * piVal ^ 4 * d ^ 4 * kBT ^ 4 := by
    calc
      xi ^ 4 * hbarc ^ 4 = (xi * hbarc) ^ 4 := by ring
      _ = (2 * piVal * d * kBT) ^ 4 := by rw [hxi]
      _ = 16 * piVal ^ 4 * d ^ 4 * kBT ^ 4 := by ring
  have hSB_vs_P0_cleared : (720 * d ^ 4 * hbarc ^ 4) * (3 * piVal ^ 4 * P_SB) =
      (720 * d ^ 4 * hbarc ^ 4) * (-(xi ^ 4 * P_0)) := by
    calc
      (720 * d ^ 4 * hbarc ^ 4) * (3 * piVal ^ 4 * P_SB)
        = 48 * piVal ^ 4 * d ^ 4 * hbarc * (45 * hbarc ^ 3 * P_SB) := by ring
      _ = 48 * piVal ^ 4 * d ^ 4 * hbarc * (piVal ^ 2 * kBT ^ 4) := by rw [hSB]
      _ = 3 * piVal ^ 2 * hbarc * (16 * piVal ^ 4 * d ^ 4 * kBT ^ 4) := by ring
      _ = 3 * piVal ^ 2 * hbarc * (xi ^ 4 * hbarc ^ 4) := by rw [hxi4]
      _ = -(3 * xi ^ 4 * hbarc ^ 4 * (-(piVal ^ 2 * hbarc))) := by ring
      _ = -(3 * xi ^ 4 * hbarc ^ 4 * (240 * d ^ 4 * P_0)) := by rw [← hP0]
      _ = (720 * d ^ 4 * hbarc ^ 4) * (-(xi ^ 4 * P_0)) := by ring
  have hSB_vs_P0 : 3 * piVal ^ 4 * P_SB = -(xi ^ 4 * P_0) :=
    pos_mul_cancel_left (by positivity : 0 < 720 * d ^ 4 * hbarc ^ 4) hSB_vs_P0_cleared
  have hlow_id : 3 * piVal ^ 4 * P_lowT = (3 * piVal ^ 4 + xi ^ 4) * P_0 := by
    linear_combination 3 * piVal ^ 4 * hlow - hSB_vs_P0
  have hP0_neg : P_0 < 0 := by
    rcases lt_or_ge P_0 0 with h | h
    · exact h
    · exfalso
      have h1 : 0 ≤ 240 * d ^ 4 * P_0 := mul_nonneg (le_of_lt h240d4) h
      have h2 : 0 < piVal ^ 2 * hbarc := by positivity
      linarith
  have hPSB_pos : 0 < P_SB := by
    rcases lt_or_ge 0 P_SB with h | h
    · exact h
    · exfalso
      have h1 : 45 * hbarc ^ 3 * P_SB ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h45hc3) h
      have h2 : 0 < piVal ^ 2 * kBT ^ 4 := by positivity
      linarith
  have hPcl_neg : P_cl < 0 := by
    rcases lt_or_ge P_cl 0 with h | h
    · exact h
    · exfalso
      have h1 : 0 ≤ 4 * piVal * d ^ 3 * P_cl := mul_nonneg (by positivity) h
      have h2 : 0 < ζ3 * kBT := mul_pos hζ3 hkT
      linarith
  exact ⟨hlow_id, ⟨by linarith, hP0_neg⟩, hPcl_neg⟩

end Section3_FiniteTemperatureLifshitz

/-! ## Section 4: Casimir–Polder `1/R⁷` Retarded Potential & Hydrogen Polarizability `2 α_H = 9 a_0³` -/

section Section4_CasimirPolderAndHydrogenPolarizability

/-- **Exact Casimir–Polder (1948) Retarded `1/R⁷` Potential, Feinberg–Sucher (1970) `7/(4π)`
Repulsive Cross Term, & Exact Hydrogen `2 α_H = 9 a_0³` Substitution:**
1. Electric-electric retarded attraction `4 π R⁷ V_EE = -(23 ℏc α_A α_B)` obeys `V_EE < 0`.
2. Magnetic-electric retarded repulsion `4 π R⁷ V_EM = 7 ℏc (α_A β_B + β_A α_B)` obeys `0 < V_EM`
   (and when `α_A = α_B = β_A = β_B`, `23 V_EM = -14 V_EE`).
3. Substituting the exact ground-state hydrogen static dipole polarizability `2 α_H = 9 a_0³`
   into `4 π R⁷ V_HH = -(23 ℏc α_H²)` yields the exact cleared `H–H` Casimir–Polder law
   `16 π R⁷ V_HH = -(1863 ℏc a_0⁶)` (`23 * 9² = 1863`). -/
theorem casimir_polder_retarded_and_hydrogen_polarizability {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {piVal hbarc dist αA αB βA βB αH a0 V_EE V_EM V_HH : R}
    (hpi : 0 < piVal) (hhc : 0 < hbarc) (hR : 0 < dist)
    (hαA : 0 < αA) (hαB : 0 < αB) (hβA : 0 < βA) (hβB : 0 < βB)
    (hEE : 4 * piVal * dist ^ 7 * V_EE = -(23 * hbarc * αA * αB))
    (hEM : 4 * piVal * dist ^ 7 * V_EM = 7 * hbarc * (αA * βB + βA * αB))
    (hαH : 2 * αH = 9 * a0 ^ 3)
    (hHH : 4 * piVal * dist ^ 7 * V_HH = -(23 * hbarc * αH ^ 2)) :
    (V_EE < 0 ∧ 0 < V_EM) ∧
    (αA = βA → αB = βB → 23 * V_EM = -(14 * V_EE)) ∧
    16 * piVal * dist ^ 7 * V_HH = -(1863 * hbarc * a0 ^ 6) := by
  have h4pR7 : 0 < 4 * piVal * dist ^ 7 := by positivity
  have hVEE_neg : V_EE < 0 := by
    rcases lt_or_ge V_EE 0 with h | h
    · exact h
    · exfalso
      have h1 : 0 ≤ 4 * piVal * dist ^ 7 * V_EE := mul_nonneg (le_of_lt h4pR7) h
      have h2 : 0 < 23 * hbarc * αA * αB := by positivity
      linarith
  have hVEM_pos : 0 < V_EM := by
    rcases lt_or_ge 0 V_EM with h | h
    · exact h
    · exfalso
      have h1 : 4 * piVal * dist ^ 7 * V_EM ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h4pR7) h
      have h2 : 0 < 7 * hbarc * (αA * βB + βA * αB) := by positivity
      linarith
  refine ⟨⟨hVEE_neg, hVEM_pos⟩, ?_, ?_⟩
  · intro hA hB
    rw [← hA, ← hB] at hEM
    have hcleared : (4 * piVal * dist ^ 7) * (23 * V_EM) =
        (4 * piVal * dist ^ 7) * (-(14 * V_EE)) := by
      linear_combination 23 * hEM + 14 * hEE
    exact pos_mul_cancel_left h4pR7 hcleared
  · calc
      16 * piVal * dist ^ 7 * V_HH = 4 * (4 * piVal * dist ^ 7 * V_HH) := by ring
      _ = 4 * (-(23 * hbarc * αH ^ 2)) := by rw [hHH]
      _ = -(23 * hbarc * (2 * αH) ^ 2) := by ring
      _ = -(23 * hbarc * (9 * a0 ^ 3) ^ 2) := by rw [hαH]
      _ = -(1863 * hbarc * a0 ^ 6) := by ring

end Section4_CasimirPolderAndHydrogenPolarizability

end QOU.StandardModel.CasimirForceZetaRegularizationAndPolderBridge
